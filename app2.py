import streamlit as st
import pandas as pd
import numpy as np

st.markdown(
    """
    <h1 style="font-size: 3.2rem; line-height: 1.25; font-weight: 800; margin: 0;">
        <span style="color:#F9ADB7">Hello world</span>
        <span style="color:#EC4899">: This is my first Streamlit app</span>
        <span style="color:#FBFFB4">: Miss Patomporn ID: 683020581-6</span>
    </h1>
    """,
    unsafe_allow_html=True
)

from duckdb import connect

con = connect("northwind.duckdb", read_only=True)
tables = con.query("""
    SELECT
        table_schema AS schema,
        table_name AS name,
        table_type AS type
    FROM information_schema.tables
    WHERE table_schema IN ('raw', 'main_staging', 'main_warehouse')
""").fetchdf()

row_counts = []
for row in tables.itertuples(index=False):
    row_counts.append(
        con.execute(
            f'SELECT count(*) FROM "{row.schema}"."{row.name}"'
        ).fetchone()[0]
    )

con.close()
tables["rows"] = row_counts

st.dataframe(tables, hide_index=True)

