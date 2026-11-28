-- Reconstructed empty development schema from Model1.edmx. Not an original database backup.

-- Run only against a new local development database.

CREATE DATABASE [DBKUTUPHANE];

GO

USE [DBKUTUPHANE];

GO

CREATE TABLE dbo.[sysdiagrams] (
    [name] nvarchar(128) NOT NULL,
    [principal_id] int NOT NULL,
    [diagram_id] int IDENTITY(1,1) NOT NULL,
    [version] int NULL,
    [definition] varbinary(max) NULL,
    PRIMARY KEY ([diagram_id])
);
GO

CREATE TABLE dbo.[TBLCEZALAR] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [UYE] int NULL,
    [BASLANGIC] smalldatetime NULL,
    [BITIS] smalldatetime NULL,
    [PARA] decimal(18,2) NULL,
    [HAREKET] int NULL,
    PRIMARY KEY ([ID])
);
GO

CREATE TABLE dbo.[TBLHAREKET] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [KITAP] int NULL,
    [UYE] int NULL,
    [PERSONEL] int NULL,
    [ALISTARIH] smalldatetime NULL,
    [IADETARIH] smalldatetime NULL,
    PRIMARY KEY ([ID])
);
GO

CREATE TABLE dbo.[TBLKASA] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [AY] varchar(20) NULL,
    [TUTAR] decimal(18,2) NULL,
    PRIMARY KEY ([ID])
);
GO

CREATE TABLE dbo.[TBLKATEGORİ] (
    [ID] tinyint IDENTITY(1,1) NOT NULL,
    [AD] varchar(20) NULL,
    PRIMARY KEY ([ID])
);
GO

CREATE TABLE dbo.[TBLKITAP] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [AD] varchar(50) NULL,
    [KATEGORI] tinyint NULL,
    [YAZAR] int NULL,
    [BASIMYIL] char(4) NULL,
    [YAYINEVI] varchar(50) NULL,
    [SAYFA] varchar(4) NULL,
    [DURUM] bit NULL,
    PRIMARY KEY ([ID])
);
GO

CREATE TABLE dbo.[TBLPERSONEL] (
    [ID] tinyint IDENTITY(1,1) NOT NULL,
    [PERSONEL] varchar(50) NULL,
    PRIMARY KEY ([ID])
);
GO

CREATE TABLE dbo.[TBLUYELER] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [AD] varchar(20) NULL,
    [SOYAD] varchar(20) NULL,
    [MAIL] varchar(50) NULL,
    [KULLANICIADI] varchar(20) NULL,
    [SIFRE] varchar(20) NULL,
    [FOTOGRAF] varchar(250) NULL,
    [TELEFON] varchar(20) NULL,
    [OKUL] varchar(100) NULL,
    PRIMARY KEY ([ID])
);
GO

CREATE TABLE dbo.[TBLYAZAR] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [AD] varchar(30) NULL,
    [SOYAD] varchar(30) NULL,
    [DETAY] varchar(1000) NULL,
    PRIMARY KEY ([ID])
);
GO

ALTER TABLE dbo.[TBLCEZALAR] ADD CONSTRAINT [FK_TBLCEZALAR_TBLHAREKET1] FOREIGN KEY ([HAREKET]) REFERENCES dbo.[TBLHAREKET] ([ID]);
GO

ALTER TABLE dbo.[TBLCEZALAR] ADD CONSTRAINT [FK_TBLCEZALAR_TBLUYELER1] FOREIGN KEY ([UYE]) REFERENCES dbo.[TBLUYELER] ([ID]);
GO

ALTER TABLE dbo.[TBLHAREKET] ADD CONSTRAINT [FK_TBLHAREKET_TBLKITAP3] FOREIGN KEY ([KITAP]) REFERENCES dbo.[TBLKITAP] ([ID]);
GO

ALTER TABLE dbo.[TBLHAREKET] ADD CONSTRAINT [FK_TBLHAREKET_TBLUYELER2] FOREIGN KEY ([UYE]) REFERENCES dbo.[TBLUYELER] ([ID]);
GO

ALTER TABLE dbo.[TBLKITAP] ADD CONSTRAINT [FK_TBLKITAP_TBLKATEGORİ1] FOREIGN KEY ([KATEGORI]) REFERENCES dbo.[TBLKATEGORİ] ([ID]);
GO

ALTER TABLE dbo.[TBLKITAP] ADD CONSTRAINT [FK_TBLKITAP_TBLYAZAR2] FOREIGN KEY ([YAZAR]) REFERENCES dbo.[TBLYAZAR] ([ID]);
GO
