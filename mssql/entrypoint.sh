#!/bin/bash

# Start the setup script in the background
./setup.sh &

# Start SQL Server
/opt/mssql/bin/sqlservr
