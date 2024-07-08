import sqlite3

serial_number = "V818650700"

# Connect to the database
conn = sqlite3.connect(database="/home/abhicodenow/Documents/Coding/first/lib/Database/motor_database.db")

# Get a cursor object
cur = conn.cursor()

# Execute the query
cur.execute("SELECT * FROM test_results WHERE serial_number=?", (serial_number,))

# Fetch one result
row = cur.fetchone()

# Fetch column names
column_names = [description[0] for description in cur.description]

# Close the connection
conn.close()

# Print the column names and the row
print("Column names:", column_names)
print("Row data:", row)
