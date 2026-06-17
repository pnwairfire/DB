USE [Opedia]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[tblDataset_Servers](
	[Dataset_ID] [int] NOT NULL,
	[Server_Alias] [nvarchar](50) NOT NULL
) ON [PRIMARY]
GO

CREATE NONCLUSTERED INDEX [IX_tblDataset_Servers_Dataset_ID] ON [dbo].[tblDataset_Servers]
(
	[Dataset_ID] ASC
) ON [PRIMARY]
GO
