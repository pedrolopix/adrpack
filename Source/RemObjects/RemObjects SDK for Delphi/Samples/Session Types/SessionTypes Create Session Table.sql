CREATE TABLE [dbo].[Sessions] (
	[SessionID] [char] (38) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL ,
	[Created] [datetime] NULL ,
	[LastAccessed] [datetime] NULL ,
    [Data] [IMAGE] NULL 
) 
GO

ALTER TABLE [dbo].[Sessions] WITH NOCHECK ADD 
	CONSTRAINT [PK_Sessions] PRIMARY KEY  CLUSTERED 
	(
		[SessionID]
	)  ON [PRIMARY] 
GO

