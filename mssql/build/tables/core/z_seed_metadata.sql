USE [Opedia]
GO

-- Seed tblMakes
IF NOT EXISTS (SELECT 1 FROM tblMakes WHERE ID = 1)
BEGIN
    INSERT INTO tblMakes (ID, Make) VALUES (1, 'Observation');
END
GO

-- Seed tblSensors
IF NOT EXISTS (SELECT 1 FROM tblSensors WHERE ID = 1)
BEGIN
    INSERT INTO tblSensors (ID, Sensor) VALUES (1, 'Unknown');
END
IF NOT EXISTS (SELECT 1 FROM tblSensors WHERE ID = 2)
BEGIN
    INSERT INTO tblSensors (ID, Sensor) VALUES (2, 'In-Situ');
END
GO

-- Seed tblTemporal_Resolutions
IF NOT EXISTS (SELECT 1 FROM tblTemporal_Resolutions WHERE ID = 1)
BEGIN
    INSERT INTO tblTemporal_Resolutions (ID, Temporal_Resolution) VALUES (1, 'Hourly');
END
GO

-- Seed tblSpatial_Resolutions
IF NOT EXISTS (SELECT 1 FROM tblSpatial_Resolutions WHERE ID = 1)
BEGIN
    INSERT INTO tblSpatial_Resolutions (ID, Spatial_Resolution) VALUES (1, 'Irregular');
END
GO

-- Seed tblProcess_Stages
IF NOT EXISTS (SELECT 1 FROM tblProcess_Stages WHERE ID = 1)
BEGIN
    INSERT INTO tblProcess_Stages (ID, Process_Stage, Process_Stage_Long) VALUES (1, 'Raw', 'Raw data');
END
IF NOT EXISTS (SELECT 1 FROM tblProcess_Stages WHERE ID = 2)
BEGIN
    INSERT INTO tblProcess_Stages (ID, Process_Stage, Process_Stage_Long) VALUES (2, 'Reprocessed', 'Reprocessed data');
END
GO

-- Seed tblStudy_Domains
IF NOT EXISTS (SELECT 1 FROM tblStudy_Domains WHERE ID = 1)
BEGIN
    INSERT INTO tblStudy_Domains (ID, Study_Domain) VALUES (1, 'Unknown');
END
IF NOT EXISTS (SELECT 1 FROM tblStudy_Domains WHERE ID = 2)
BEGIN
    INSERT INTO tblStudy_Domains (ID, Study_Domain) VALUES (2, 'Physics');
END
IF NOT EXISTS (SELECT 1 FROM tblStudy_Domains WHERE ID = 3)
BEGIN
    INSERT INTO tblStudy_Domains (ID, Study_Domain) VALUES (3, 'Atmosphere');
END
GO

-- Seed tblRegions
IF NOT EXISTS (SELECT 1 FROM tblRegions WHERE Region_ID = 1)
BEGIN
    INSERT INTO tblRegions (Region_ID, Region_Name) VALUES (1, 'North America');
END
IF NOT EXISTS (SELECT 1 FROM tblRegions WHERE Region_ID = 2)
BEGIN
    INSERT INTO tblRegions (Region_ID, Region_Name) VALUES (2, 'Global');
END
GO
