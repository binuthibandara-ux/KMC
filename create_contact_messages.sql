USE [KMC_DB];
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ContactMessages')
BEGIN
    CREATE TABLE dbo.ContactMessages (
        MessageId INT IDENTITY(1,1) PRIMARY KEY,
        SenderName NVARCHAR(100) NOT NULL,
        SenderEmail NVARCHAR(100) NOT NULL,
        Subject NVARCHAR(200) NOT NULL,
        MessageBody NVARCHAR(MAX) NOT NULL,
        SubmittedAt DATETIME NOT NULL DEFAULT GETDATE(),
        Status NVARCHAR(50) NOT NULL DEFAULT 'Unread'
    );
END
GO
