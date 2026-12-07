# NetPulse Innovation — Streamlit Dashboard

The dashboard reads the Oracle views `vw_performance_report` and `vw_year_network_summary` and shows live aggregate network-performance trends.

## Run

```powershell
python -m pip install streamlit python-oracledb
set NETPULSE_DSN=localhost:1521/i_298uhiriwe_netpulse_db
set NETPULSE_USER=netpulse_admin
set NETPULSE_PASSWORD=<your_password>
streamlit run innovation/app.py
```

Never commit the password or connection secrets. The dashboard cannot bypass PL/SQL triggers or audit logging. All write operations must use bind variables and package procedures.
