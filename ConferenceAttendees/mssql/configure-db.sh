#!/bin/bash

SA_PASSWORD=P@ssword1
DBSTATUS=1
ERRCODE=1

while [[ $ERRCODE -ne 0 ]] || [[ $DBSTATUS -ne 0 ]]; do
	DBSTATUS=$(/opt/mssql-tools18/bin/sqlcmd -h -1 -t 1 -U sa -P $SA_PASSWORD -C -Q "SET NOCOUNT ON; Select SUM(state) from sys.databases")
	ERRCODE=$?
	sleep 1
done

# Run the setup script to create the DB and the schema in the DB
/opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P $SA_PASSWORD -C -i setup.sql
