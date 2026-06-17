#!/bin/bash

# Wait for SQL Server to be ready
echo "Waiting for SQL Server to start..."
export STATUS=1
export I=0

while [[ $STATUS -ne 0 ]] && [[ $I -lt 60 ]]; do
	I=$((I+1))
	/opt/mssql-tools/bin/sqlcmd -S localhost -U sa -P "$MSSQL_SA_PASSWORD" -Q "SELECT 1" > /dev/null 2>&1
	STATUS=$?
	sleep 1
done

if [ $STATUS -ne 0 ]; then
	echo "SQL Server took too long to start."
	exit 1
fi

echo "SQL Server is up, starting database initialization..."

# Run db_init.sql
echo "Initializing database..."
/opt/mssql-tools/bin/sqlcmd -S localhost -U sa -P "$MSSQL_SA_PASSWORD" -i /usr/src/app/db_init.sql

# Function to run scripts in a directory
run_scripts() {
    local dir=$1
    echo "Running scripts in $dir..."
    find "$dir" -maxdepth 2 -name "*.sql" | sort | while read -r file; do
        echo "Running $file..."
        /opt/mssql-tools/bin/sqlcmd -S localhost -U sa -P "$MSSQL_SA_PASSWORD" -i "$file"
    done
}

# Run scripts in order
# Tables (core first)
run_scripts "/usr/src/app/build/tables/core"
run_scripts "/usr/src/app/build/tables/api"
run_scripts "/usr/src/app/build/tables/model"
run_scripts "/usr/src/app/build/tables/observation"
run_scripts "/usr/src/app/build/tables/satellite"

# UDFs
run_scripts "/usr/src/app/build/udf"

# USPs
run_scripts "/usr/src/app/build/usp"

echo "Database initialization completed."
