import os
import streamlit as st

try:
    import pandas as pd
    import altair as alt
except ImportError:
    pd = None
    alt = None


def oracle_connection():
    try:
        import oracledb
        dsn = os.environ.get("NETPULSE_DSN")
        user = os.environ.get("NETPULSE_USER")
        password = os.environ.get("NETPULSE_PASSWORD")
        if not all([dsn, user, password]):
            return None
        return oracledb.connect(user=user, password=password, dsn=dsn)
    except Exception:
        return None


st.set_page_config(page_title="NetPulse Rwanda", layout="wide")

if "dark_mode" not in st.session_state:
    st.session_state.dark_mode = False

st.sidebar.title("Display")
dark_mode = st.sidebar.toggle("Dark mode", value=st.session_state.dark_mode)
st.session_state.dark_mode = dark_mode

if dark_mode:
    st.markdown("""
    <style>
    html, body, .stApp { background-color: #0f172a !important; color: #e2e8f0 !important; }
    [data-testid="stSidebar"] { background-color: #111827 !important; }
    [data-testid="stSidebar"] * { color: #e2e8f0 !important; }
    h1, h2, h3, p, span, label, caption, .stMarkdown { color: #e2e8f0 !important; }
    [data-testid="stMetric"] { background: #1e293b !important; border: 1px solid #334155 !important; border-radius: 12px; padding: 14px; }
    [data-testid="stMetricLabel"], [data-testid="stMetricValue"] { color: #f8fafc !important; }
    .stDataFrame, [data-testid="stDataFrame"] { background: #1e293b !important; border: 1px solid #334155; border-radius: 8px; }
    [data-testid="stDataFrame"] *, [data-testid="stTable"] * { color: #e2e8f0 !important; }
    [data-testid="stDataFrame"] [role="columnheader"] { background: #334155 !important; color: #f8fafc !important; }
    [data-testid="stDataFrame"] [role="gridcell"] { background: #1e293b !important; color: #e2e8f0 !important; }
    [data-testid="stDataFrame"] [role="row"]:hover [role="gridcell"] { background: #334155 !important; }
    [data-testid="stDataFrame"] ::-webkit-scrollbar { width: 10px; height: 10px; }
    [data-testid="stDataFrame"] ::-webkit-scrollbar-track { background: #0f172a; }
    [data-testid="stDataFrame"] ::-webkit-scrollbar-thumb { background: #475569; border-radius: 6px; }
    div[data-testid="stVerticalBlock"] { color: #e2e8f0; }
    </style>
    """, unsafe_allow_html=True)
else:
    st.markdown("""
    <style>
    [data-testid="stMetric"] { background: #f8fafc; border: 1px solid #e2e8f0; border-radius: 12px; padding: 14px; }
    </style>
    """, unsafe_allow_html=True)

st.title("NetPulse Rwanda Network Performance")
st.caption("Live Oracle-backed telecommunications monitoring dashboard")

conn = oracle_connection()
if conn is None:
    st.warning("Database connection is not configured. Set NETPULSE_DSN, NETPULSE_USER and NETPULSE_PASSWORD.")
else:
    cur = conn.cursor()
    cur.execute("""
        SELECT report_year, network_name, average_mbps, minimum_mbps,
               maximum_mbps, measurement_count
        FROM vw_year_network_summary
        ORDER BY report_year, network_name
    """)
    rows = cur.fetchall()
    cur.close()
    conn.close()

    if pd is not None and rows:
        df = pd.DataFrame(rows, columns=[
            "Year", "Network", "Average Mbps", "Minimum Mbps",
            "Maximum Mbps", "Measurement Count"
        ])

        years = sorted(df["Year"].unique().tolist())
        networks = sorted(df["Network"].unique().tolist())
        selected_years = st.sidebar.multiselect("Reporting year", years, default=years)
        selected_networks = st.sidebar.multiselect("Network type", networks, default=networks)

        filtered = df[
            df["Year"].isin(selected_years) &
            df["Network"].isin(selected_networks)
        ]

        if filtered.empty:
            st.info("No records match the selected filters.")
        else:
            def style_chart(chart):
                if dark_mode:
                    return chart.configure(
                        background="#0f172a",
                        axis={"labelColor": "#cbd5e1", "titleColor": "#f1f5f9", "gridColor": "#334155", "domainColor": "#64748b"},
                        legend={"labelColor": "#e2e8f0", "titleColor": "#f1f5f9"},
                        view={"stroke": "#334155"}
                    )
                return chart

            c1, c2, c3, c4 = st.columns(4)
            c1.metric("Average speed", f'{filtered["Average Mbps"].mean():.2f} Mbps')
            c2.metric("Maximum speed", f'{filtered["Maximum Mbps"].max():.2f} Mbps')
            c3.metric("Minimum speed", f'{filtered["Minimum Mbps"].min():.2f} Mbps')
            c4.metric("Measurements", f'{filtered["Measurement Count"].sum():,.0f}')

            left, right = st.columns(2)
            with left:
                st.subheader("Average speed trend")
                line = alt.Chart(filtered).mark_line(point=True).encode(
                    x=alt.X("Year:O", title="Reporting year"),
                    y=alt.Y("Average Mbps:Q", title="Average Mbps"),
                    color=alt.Color("Network:N", title="Network"),
                    tooltip=["Year", "Network", "Average Mbps", "Measurement Count"]
                ).properties(height=320)
                st.altair_chart(style_chart(line), use_container_width=True)

            with right:
                st.subheader("Network comparison")
                bars = alt.Chart(filtered).mark_bar().encode(
                    x=alt.X("Network:N", title="Network"),
                    y=alt.Y("Average Mbps:Q", title="Average Mbps"),
                    color="Network:N",
                    column=alt.Column("Year:O", title="Reporting year"),
                    tooltip=["Year", "Network", "Average Mbps", "Minimum Mbps", "Maximum Mbps"]
                ).properties(height=320)
                st.altair_chart(style_chart(bars), use_container_width=True)

            st.subheader("Speed range")
            range_chart = alt.Chart(filtered).mark_errorbar().encode(
                x=alt.X("Year:O", title="Reporting year"),
                y=alt.Y("Minimum Mbps:Q", title="Speed range (Mbps)"),
                y2="Maximum Mbps:Q",
                color="Network:N",
                tooltip=["Year", "Network", "Minimum Mbps", "Maximum Mbps"]
            ).properties(height=280)
            st.altair_chart(style_chart(range_chart), use_container_width=True)

            st.subheader("Summary data")
            st.dataframe(filtered.sort_values(["Year", "Network"]), use_container_width=True)
    else:
        st.info("No performance records are available or chart dependencies are missing.")
