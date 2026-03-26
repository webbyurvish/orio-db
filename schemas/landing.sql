-- Landing page tables (optional manual run; API uses EF migrations to create these)
-- Run after users.sql if creating DB manually

CREATE TABLE [dbo].[PromoBanners] (
    [Id] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    [Text] NVARCHAR(500) NOT NULL,
    [CtaText] NVARCHAR(MAX) NULL,
    [CtaUrl] NVARCHAR(MAX) NULL,
    [IsActive] BIT NOT NULL DEFAULT 1,
    [SortOrder] INT NOT NULL DEFAULT 0
);

CREATE TABLE [dbo].[SiteStats] (
    [Id] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    [Key] NVARCHAR(100) NOT NULL UNIQUE,
    [Value] NVARCHAR(MAX) NOT NULL,
    [SortOrder] INT NOT NULL DEFAULT 0
);

CREATE TABLE [dbo].[FeaturedCompanies] (
    [Id] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    [Name] NVARCHAR(200) NOT NULL,
    [LogoUrl] NVARCHAR(MAX) NULL,
    [SortOrder] INT NOT NULL DEFAULT 0
);

CREATE TABLE [dbo].[FeatureCards] (
    [Id] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    [SectionKey] NVARCHAR(50) NOT NULL,
    [Title] NVARCHAR(200) NOT NULL,
    [Description] NVARCHAR(MAX) NOT NULL,
    [ButtonText] NVARCHAR(MAX) NULL,
    [ButtonUrl] NVARCHAR(MAX) NULL,
    [IconName] NVARCHAR(MAX) NULL,
    [ImageUrl] NVARCHAR(MAX) NULL,
    [ExtraData] NVARCHAR(MAX) NULL,
    [SortOrder] INT NOT NULL DEFAULT 0
);

CREATE TABLE [dbo].[Testimonials] (
    [Id] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    [Name] NVARCHAR(200) NOT NULL,
    [Title] NVARCHAR(MAX) NOT NULL,
    [Company] NVARCHAR(MAX) NOT NULL,
    [Quote] NVARCHAR(MAX) NOT NULL,
    [ProfileImageUrl] NVARCHAR(MAX) NULL,
    [VideoUrl] NVARCHAR(MAX) NULL,
    [TwitterUrl] NVARCHAR(MAX) NULL,
    [LinkedInUrl] NVARCHAR(MAX) NULL,
    [SortOrder] INT NOT NULL DEFAULT 0
);

CREATE TABLE [dbo].[Topics] (
    [Id] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    [Name] NVARCHAR(100) NOT NULL,
    [IconUrl] NVARCHAR(MAX) NULL,
    [SortOrder] INT NOT NULL DEFAULT 0
);

CREATE TABLE [dbo].[PricingPlans] (
    [Id] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    [Name] NVARCHAR(100) NOT NULL,
    [MonthlyPrice] DECIMAL(10,2) NOT NULL,
    [YearlyPrice] DECIMAL(10,2) NULL,
    [YearlyDiscountPercent] INT NULL,
    [IsHighlighted] BIT NOT NULL DEFAULT 0,
    [ButtonText] NVARCHAR(MAX) NULL,
    [ButtonUrl] NVARCHAR(MAX) NULL,
    [SortOrder] INT NOT NULL DEFAULT 0
);

CREATE TABLE [dbo].[PlanFeatures] (
    [Id] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    [PlanId] UNIQUEIDENTIFIER NOT NULL,
    [Text] NVARCHAR(MAX) NOT NULL,
    [SortOrder] INT NOT NULL DEFAULT 0,
    CONSTRAINT [FK_PlanFeatures_PricingPlans] FOREIGN KEY ([PlanId]) REFERENCES [dbo].[PricingPlans]([Id]) ON DELETE CASCADE
);

CREATE TABLE [dbo].[Roles] (
    [Id] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    [Name] NVARCHAR(100) NOT NULL,
    [Slug] NVARCHAR(MAX) NOT NULL,
    [Url] NVARCHAR(MAX) NULL,
    [SortOrder] INT NOT NULL DEFAULT 0
);

CREATE TABLE [dbo].[FooterLinks] (
    [Id] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    [Category] NVARCHAR(50) NOT NULL,
    [Label] NVARCHAR(200) NOT NULL,
    [Url] NVARCHAR(MAX) NOT NULL DEFAULT '#',
    [SortOrder] INT NOT NULL DEFAULT 0
);

CREATE TABLE [dbo].[SocialLinks] (
    [Id] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    [Platform] NVARCHAR(50) NOT NULL,
    [Url] NVARCHAR(MAX) NOT NULL,
    [SortOrder] INT NOT NULL DEFAULT 0
);

CREATE TABLE [dbo].[NewsletterSubscriptions] (
    [Id] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    [Email] NVARCHAR(255) NOT NULL,
    [SubscribedAt] DATETIME2 NOT NULL DEFAULT GETUTCDATE()
);
CREATE INDEX [IX_NewsletterSubscriptions_Email] ON [dbo].[NewsletterSubscriptions]([Email]);

CREATE TABLE [dbo].[LandingContents] (
    [Id] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    [Key] NVARCHAR(100) NOT NULL UNIQUE,
    [Value] NVARCHAR(MAX) NOT NULL,
    [SortOrder] INT NOT NULL DEFAULT 0
);
