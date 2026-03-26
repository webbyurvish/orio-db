-- PKeet User Dashboard - Users table for email and Google authentication
CREATE TABLE [dbo].[Users] (
    [Id] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    [Email] NVARCHAR(255) NOT NULL,
    [PasswordHash] NVARCHAR(MAX) NULL,
    [FirstName] NVARCHAR(100) NOT NULL,
    [LastName] NVARCHAR(100) NOT NULL,
    [GoogleId] NVARCHAR(128) NULL,
    [ProfilePictureUrl] NVARCHAR(MAX) NULL,
    [IsEmailVerified] BIT NOT NULL DEFAULT 0,
    [CreatedAt] DATETIME2 NOT NULL DEFAULT GETUTCDATE(),
    [UpdatedAt] DATETIME2 NOT NULL DEFAULT GETUTCDATE(),
    [IsActive] BIT NOT NULL DEFAULT 1,
    CONSTRAINT [UQ_Users_Email] UNIQUE ([Email]),
    CONSTRAINT [UQ_Users_GoogleId] UNIQUE ([GoogleId])
);

CREATE INDEX [IX_Users_Email] ON [dbo].[Users]([Email]);
CREATE INDEX [IX_Users_GoogleId] ON [dbo].[Users]([GoogleId]);
CREATE INDEX [IX_Users_CreatedAt] ON [dbo].[Users]([CreatedAt]);
