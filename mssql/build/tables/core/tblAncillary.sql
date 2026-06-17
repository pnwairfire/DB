USE [Opedia]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tblAncillary]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[tblAncillary](
        [time] [datetime] NOT NULL,
        [lat] [float] NOT NULL,
        [lon] [float] NOT NULL,
        [depth] [float] NOT NULL,
        [link] [nvarchar](100) NOT NULL,
        [CMAP_sst_tblSST_AVHRR_OI_NRT] [float] NULL
    ) ON [PRIMARY]
END
GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tblAncillary_CIP]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[tblAncillary_CIP](
        [time] [datetime] NOT NULL,
        [lat] [float] NOT NULL,
        [lon] [float] NOT NULL,
        [depth] [float] NOT NULL,
        [link] [nvarchar](100) NOT NULL,
        [CMAP_sst_tblSST_AVHRR_OI_NRT] [float] NULL
    ) ON [PRIMARY]
END
GO
