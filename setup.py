import duckdb

con = duckdb.connect("database/survey.db")
con.execute("INSTALL excel;")
con.execute("LOAD excel;")
con.close()