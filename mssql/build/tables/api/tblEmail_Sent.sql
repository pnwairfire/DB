USE [Opedia]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tblEmail_Sent]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tblEmail_Sent](
	[Email_ID] [int] NOT NULL,
	[News_ID] [int] NULL,
	[Subject] [nvarchar](250) NULL,
	[Body] [nvarchar](max) NULL,
	[Date_Time] [datetime] NULL,
 CONSTRAINT [PK_tblEmail_Sent] PRIMARY KEY CLUSTERED 
(
	[Email_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END
GO
