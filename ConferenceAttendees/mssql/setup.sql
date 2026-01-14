/*

Enter custom T-SQL here that would run after SQL Server has started up. 

*/

/*

Nota: Este script ha sido modificado a partir del script generado automáticamente por el comando:
dotnet ef migrations script --idempotent -o setup.sql

Dicho comando genera un script sql a partir de los archivos de migraciones.
La opción "--idempotent" agrega al script sql verificaciones de existencia de recursos antes de crearlos en la base de datos.

Dicho comando se ha ejecutado sobre la raíz del proyecto "ConferenceAttendees.API", ya que es el proyecto que contiene
el directorio de migraciones y, por lo tanto, es el proyecto que se conecta con la base de datos.

*/

IF DB_ID('ConferenceAttendeeDb') IS NULL
BEGIN
    CREATE DATABASE [ConferenceAttendeeDb];
END;
GO

USE [ConferenceAttendeeDb];
GO

IF OBJECT_ID('dbo.Genders') IS NULL
BEGIN
    CREATE TABLE [Genders] (
        [Id] uniqueidentifier NOT NULL,
        [Name] nvarchar(50) NOT NULL,
        CONSTRAINT [PK_Genders] PRIMARY KEY ([Id])
    );

    INSERT INTO [Genders] ([Id], [Name]) VALUES
        ('0c90c113-23d2-4dae-ab4d-e1c61295b174', 'Female'),
        ('c9b917e0-43ae-472f-8609-29c71a8b05f5', 'Male');
END;
GO

IF OBJECT_ID('dbo.JobRoles') IS NULL
BEGIN
    CREATE TABLE [JobRoles] (
        [Id] uniqueidentifier NOT NULL,
        [Name] nvarchar(50) NOT NULL,
        CONSTRAINT [PK_JobRoles] PRIMARY KEY ([Id])
    );

    INSERT INTO [JobRoles] ([Id], [Name]) VALUES
        ('a542b320-85cb-4def-83ec-71e8801f2bf2', 'Manager'),
        ('da2ffcc1-d3d5-4cfa-b170-8420d9a5f383', 'Operations'),
        ('e96a72fd-bf91-42aa-a377-b4b19d76524c', 'Sales'),
        ('f1136f60-d074-4170-98d5-f4e919869e0b', 'Supervisor')
END;
GO

IF OBJECT_ID('dbo.ReferralSources') IS NULL
BEGIN
    CREATE TABLE [ReferralSources] (
        [Id] uniqueidentifier NOT NULL,
        [Name] nvarchar(50) NOT NULL,
        CONSTRAINT [PK_ReferralSources] PRIMARY KEY ([Id])
    );

    INSERT INTO [ReferralSources] ([Id], [Name]) VALUES
        ('36d15511-7d5e-41d2-a95a-be44864014d5', 'Other'),
        ('4bcd2070-3cb9-44b2-834e-5557b8574b65', 'Newspaper Article'),
        ('ae5ecdc5-eedc-4542-b2a5-b8df4d8fba94', 'Internet Advertisement'),
        ('b9c25b55-863b-45ca-9c1f-610d451e8c7a', 'Television')
END;
GO

IF OBJECT_ID('dbo.Attendees') IS NULL
BEGIN
    CREATE TABLE [Attendees] (
        [Id] uniqueidentifier NOT NULL,
        [FirstName] nvarchar(50) NOT NULL,
        [LastName] nvarchar(50) NOT NULL,
        [EmailAddress] nvarchar(150) NOT NULL,
        [PhoneNumber] nvarchar(14) NOT NULL,
        [CompanyName] nvarchar(150) NOT NULL,
        [ReferralSourceId] uniqueidentifier NOT NULL,
        [JobRoleId] uniqueidentifier NOT NULL,
        [GenderId] uniqueidentifier NOT NULL,
        CONSTRAINT [PK_Attendees] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_Attendees_Genders_GenderId] FOREIGN KEY ([GenderId]) REFERENCES [Genders] ([Id]) ON DELETE CASCADE,
        CONSTRAINT [FK_Attendees_JobRoles_JobRoleId] FOREIGN KEY ([JobRoleId]) REFERENCES [JobRoles] ([Id]) ON DELETE CASCADE,
        CONSTRAINT [FK_Attendees_ReferralSources_ReferralSourceId] FOREIGN KEY ([ReferralSourceId]) REFERENCES [ReferralSources] ([Id]) ON DELETE CASCADE
    );
END;
GO

IF INDEXPROPERTY(OBJECT_ID('dbo.Attendees'), 'IX_Attendees_GenderId', 'IndexId') IS NULL
BEGIN
    CREATE INDEX [IX_Attendees_GenderId] ON [Attendees] ([GenderId]);
END;
GO

IF INDEXPROPERTY(OBJECT_ID('dbo.Attendees'), 'IX_Attendees_JobRoleId', 'IndexId') IS NULL
BEGIN
    CREATE INDEX [IX_Attendees_JobRoleId] ON [Attendees] ([JobRoleId]);
END;
GO

IF INDEXPROPERTY(OBJECT_ID('dbo.Attendees'), 'IX_Attendees_ReferralSourceId', 'IndexId') IS NULL
BEGIN
    CREATE INDEX [IX_Attendees_ReferralSourceId] ON [Attendees] ([ReferralSourceId]);
END;
