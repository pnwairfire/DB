USE [master]
GO

IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'Opedia')
BEGIN
    CREATE DATABASE [Opedia]
END
GO

IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'Opedia_Sandbox')
BEGIN
    CREATE DATABASE [Opedia_Sandbox]
END
GO

ALTER DATABASE [Opedia] SET COMPATIBILITY_LEVEL = 140
GO

IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [Opedia].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO

ALTER DATABASE [Opedia] SET RECOVERY SIMPLE 
GO

ALTER DATABASE [Opedia] SET  MULTI_USER 
GO

USE [Opedia]
GO
