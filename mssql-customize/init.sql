/*

Enter custom T-SQL here that would run after SQL Server has started up. 

*/
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'Bizzdev')
BEGIN
    CREATE DATABASE Bizzdev;
END
GO
