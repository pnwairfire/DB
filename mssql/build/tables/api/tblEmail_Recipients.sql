USE [Opedia]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tblEmail_Recipients]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tblEmail_Recipients](
	[User_ID] [int] NOT NULL,
	[Email_ID] [int] NOT NULL,
	[Success] [tinyint] NULL,
	[Attempt] [int] NULL,
	[Last_Attempt_Date_Time] [datetime] NULL,
 CONSTRAINT [PK_tblEmail_Recipients] PRIMARY KEY CLUSTERED 
(
	[User_ID] ASC,
	[Email_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
END
GO
