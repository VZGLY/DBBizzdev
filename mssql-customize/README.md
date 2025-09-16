# Overview

* Build a docker image based on mcr.microsoft.com/mssql/server
* Configure the `init.sql` with the T-SQL you want to run after SQL Server has started.

# How to Run
## Clone this repo
```
git clone https://github.com/VZGLY/DBBizzdev.git
```

## Modify the init.sql file

modify the `mssql-docker/linux/preview/examples/mssql-customize/init.sql` file with the TSQL that you want to customize the SQL Server container with.

## Build the image 
Build with `docker build`:
```
docker build -t testsql2025:latest .
```

## Run the container

docker run -v saveMyDataPlease:/var/opt/mssql -p 31433:1433 --env-file .env -d testsql2025:latest
```

Note: MSSQL passwords must be at least 8 characters long, contain upper case, lower case and digits.  
