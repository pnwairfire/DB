-- Migration: Add Has_Depth and Visualize columns to tblVariables
-- These columns are required by the CMAP visualization system.
-- Run this against any existing DB that was created before this migration.

USE [Opedia]
GO

-- Add Visualize column if it doesn't exist
IF NOT EXISTS (
    SELECT * FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_NAME = 'tblVariables' AND COLUMN_NAME = 'Visualize'
)
BEGIN
    ALTER TABLE [dbo].[tblVariables] ADD [Visualize] INT NULL;
    PRINT 'Added Visualize column to tblVariables';
END
ELSE
BEGIN
    PRINT 'Visualize column already exists in tblVariables';
END
GO

-- Add Has_Depth column if it doesn't exist
IF NOT EXISTS (
    SELECT * FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_NAME = 'tblVariables' AND COLUMN_NAME = 'Has_Depth'
)
BEGIN
    ALTER TABLE [dbo].[tblVariables] ADD [Has_Depth] BIT NULL;
    PRINT 'Added Has_Depth column to tblVariables';
END
ELSE
BEGIN
    PRINT 'Has_Depth column already exists in tblVariables';
END
GO
