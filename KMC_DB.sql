-- =========================================================================
-- Kandy Municipal Council (KMC) Event Management System Database Script
-- Target Server: WIN-DGKFLE3ETG9\SQLEXPRESS
-- Database: KMC_DB
-- Roles Supported: Admin, Organizer, RegisteredUser, Guest (Public)
-- Features: Event Approvals ('Pending', 'Active', 'Rejected'), User Management
-- =========================================================================

IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'KMC_DB')
BEGIN
    CREATE DATABASE KMC_DB;
END
GO

USE KMC_DB;
GO

-- Drop tables in correct dependency order
IF OBJECT_ID('dbo.Registrations', 'U') IS NOT NULL DROP TABLE dbo.Registrations;
IF OBJECT_ID('dbo.Events', 'U') IS NOT NULL DROP TABLE dbo.Events;
IF OBJECT_ID('dbo.Users', 'U') IS NOT NULL DROP TABLE dbo.Users;
GO

-- 1. Users Table (Admin, Event Organizers, Registered Users)
CREATE TABLE dbo.Users (
    UserId INT IDENTITY(1,1) PRIMARY KEY,
    Username NVARCHAR(50) NOT NULL UNIQUE,
    Password NVARCHAR(100) NOT NULL,
    FullName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    Role NVARCHAR(20) NOT NULL DEFAULT 'RegisteredUser', -- 'Admin', 'Organizer', 'RegisteredUser'
    CreatedAt DATETIME NOT NULL DEFAULT GETDATE()
);
GO

-- 2. Events Table (City Events managed by KMC & Organizers)
CREATE TABLE dbo.Events (
    EventId INT IDENTITY(1,1) PRIMARY KEY,
    Title NVARCHAR(150) NOT NULL,
    Description NVARCHAR(MAX) NOT NULL,
    EventDate DATETIME NOT NULL,
    Location NVARCHAR(150) NOT NULL,
    EventType NVARCHAR(50) NOT NULL, -- 'Cultural', 'Festival', 'Sports', 'Exhibition', 'Community'
    Capacity INT NOT NULL DEFAULT 100,
    OrganizerId INT NOT NULL,
    Status NVARCHAR(20) NOT NULL DEFAULT 'Pending', -- 'Pending', 'Active', 'Rejected', 'Cancelled'
    CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_Events_Users FOREIGN KEY (OrganizerId) REFERENCES dbo.Users(UserId) ON DELETE CASCADE
);
GO

-- 3. Registrations Table (Participant Registrations for Events)
CREATE TABLE dbo.Registrations (
    RegistrationId INT IDENTITY(1,1) PRIMARY KEY,
    EventId INT NOT NULL,
    UserId INT NULL, -- NULL for Guest Registrations, populated for Registered Users
    ParticipantName NVARCHAR(100) NOT NULL,
    ParticipantEmail NVARCHAR(100) NOT NULL,
    ContactNumber NVARCHAR(20) NOT NULL,
    RegistrationDate DATETIME NOT NULL DEFAULT GETDATE(),
    Status NVARCHAR(20) NOT NULL DEFAULT 'Confirmed', -- 'Confirmed', 'Cancelled'
    CONSTRAINT FK_Registrations_Events FOREIGN KEY (EventId) REFERENCES dbo.Events(EventId) ON DELETE CASCADE,
    CONSTRAINT FK_Registrations_Users FOREIGN KEY (UserId) REFERENCES dbo.Users(UserId) ON DELETE NO ACTION
);
GO

-- Create Indexes for fast querying
CREATE INDEX IX_Events_EventType ON dbo.Events(EventType);
CREATE INDEX IX_Events_EventDate ON dbo.Events(EventDate);
CREATE INDEX IX_Events_OrganizerId ON dbo.Events(OrganizerId);
CREATE INDEX IX_Events_Status ON dbo.Events(Status);
CREATE INDEX IX_Registrations_EventId ON dbo.Registrations(EventId);
CREATE INDEX IX_Registrations_UserId ON dbo.Registrations(UserId);
GO

-- Seed Initial Data
INSERT INTO dbo.Users (Username, Password, FullName, Email, Role) VALUES
('admin', 'admin123', 'KMC Administrator', 'admin@kandy.gov.lk', 'Admin'),
('organizer1', 'pass123', 'Kandy Cultural Board', 'cultural@kandy.gov.lk', 'Organizer'),
('organizer2', 'pass123', 'Kandy Sports Club', 'sports@kandy.gov.lk', 'Organizer'),
('resident1', 'user123', 'Kasun Perera', 'kasun.perera@gmail.com', 'RegisteredUser'),
('resident2', 'user123', 'Dilani Fernando', 'dilani.f@yahoo.com', 'RegisteredUser');

INSERT INTO dbo.Events (Title, Description, EventDate, Location, EventType, Capacity, OrganizerId, Status) VALUES
('Esala Perahera Cultural Procession', 'Grand annual cultural festival featuring traditional dancers, drummers and decorated elephants.', DATEADD(day, 14, GETDATE()), 'Kandy Lake Round & Temple of the Tooth', 'Cultural', 5000, 2, 'Active'),
('Kandy City Marathon 2026', 'Annual city marathon promoting health, fitness and tourism in Kandy.', DATEADD(day, 30, GETDATE()), 'Bogambara Stadium', 'Sports', 1000, 3, 'Active'),
('Kandy Heritage Art & Crafts Fair', 'Exhibition showcasing traditional handicrafts, paintings and local artisans.', DATEADD(day, 45, GETDATE()), 'Kandy City Center Plaza', 'Exhibition', 300, 2, 'Pending'),
('Kandy Youth Tech & Robotics Summit', 'Innovations summit for high school and university students in Central Province.', DATEADD(day, 60, GETDATE()), 'KMC Town Hall Auditorium', 'Community', 250, 3, 'Pending');

INSERT INTO dbo.Registrations (EventId, UserId, ParticipantName, ParticipantEmail, ContactNumber) VALUES
(1, 4, 'Kasun Perera', 'kasun.perera@gmail.com', '0771234567'),
(1, 5, 'Dilani Fernando', 'dilani.f@yahoo.com', '0719876543'),
(2, NULL, 'Guest Participant (Nimal)', 'nimal.guest@gmail.com', '0755554433');
GO
