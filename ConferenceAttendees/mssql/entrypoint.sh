#!/bin/bash

# Start the script to create the DB
/usr/config/configure-db.sh &

# Start SQL Server
/opt/mssql/bin/sqlservr
