-- 0. VERÝTABANINI SIFIRLAMA (Kopya verileri engellemek için eski DB'yi siler)
USE master;
GO
IF DB_ID('TelefonBayiDB') IS NOT NULL
BEGIN
    ALTER DATABASE TelefonBayiDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE TelefonBayiDB;
END
GO

-- 1. YENÝ VERÝTABANI OLUÞTURMA
CREATE DATABASE TelefonBayiDB;
GO

USE TelefonBayiDB;
GO

-- 1. Kategoriler Tablosu
CREATE TABLE Kategoriler (
    KategoriID INT IDENTITY(1,1) PRIMARY KEY,
    KategoriAdi NVARCHAR(50) UNIQUE NOT NULL,
    Aciklama NVARCHAR(255)
);
GO

-- 2. Urunler Tablosu (Kategoriler ile iliþkili)
CREATE TABLE Urunler (
    UrunID INT IDENTITY(1,1) PRIMARY KEY,
    KategoriID INT FOREIGN KEY REFERENCES Kategoriler(KategoriID),
    ModelAdi NVARCHAR(100) NOT NULL,
    Fiyat DECIMAL(18,2) CHECK (Fiyat > 0),
    StokMiktari INT DEFAULT 0 CHECK (StokMiktari >= 0)
);
GO

-- 3. Musteriler Tablosu
CREATE TABLE Musteriler (
    MusteriID INT IDENTITY(1,1) PRIMARY KEY,
    AdSoyad NVARCHAR(100) NOT NULL,
    TelefonNo NVARCHAR(15) UNIQUE NOT NULL,
    Email NVARCHAR(100)
);
GO

-- 4. Personeller Tablosu
CREATE TABLE Personeller (
    PersonelID INT IDENTITY(1,1) PRIMARY KEY,
    AdSoyad NVARCHAR(100) NOT NULL,
    Gorev NVARCHAR(50) DEFAULT 'Satýþ Temsilcisi',
    Maas DECIMAL(18,2) CHECK (Maas > 0)
);
GO

-- 5. Satislar Tablosu (Urunler, Musteriler ve Personeller ile iliþkili)
CREATE TABLE Satislar (
    SatisID INT IDENTITY(1,1) PRIMARY KEY,
    UrunID INT FOREIGN KEY REFERENCES Urunler(UrunID),
    MusteriID INT FOREIGN KEY REFERENCES Musteriler(MusteriID),
    PersonelID INT FOREIGN KEY REFERENCES Personeller(PersonelID),
    SatisTarihi DATETIME DEFAULT GETDATE(),
    Adet INT CHECK (Adet > 0),
    ToplamTutar DECIMAL(18,2)
);
GO

-- ==========================================
-- TEST VERÝLERÝNÝN EKLENMESÝ (INSERT ÝÞLEMLERÝ)
-- ==========================================

-- Kategoriler Tablosuna Veri Ekleme
INSERT INTO Kategoriler (KategoriAdi, Aciklama) VALUES 
('Akýllý Telefon', 'Dokunmatik ekranlý IOS ve Android cihazlar'),
('Tuþlu Telefon', 'Klasik tip, tuþ takýmlý cihazlar'),
('Bluetooth Kulaklýk', 'Kablosuz kulak içi ve kulak üstü kulaklýklar'),
('Akýllý Saat', 'Giyilebilir teknoloji ürünleri'),
('Þarj Adaptörü', 'Hýzlý þarj destekli güç adaptörleri'),
('Þarj Kablosu', 'Type-C, Lightning ve Micro USB baðlantý kablolarý'),
('Telefon Kýlýfý', 'Silikon, deri ve þeffaf koruyucu kýlýflar'),
('Ekran Koruyucu', 'Kýrýlmaz cam ve nano ekran koruyucu filmler'),
('Powerbank', 'Taþýnabilir harici þarj cihazlarý'),
('Tablet', 'Büyük ekranlý mobil cihazlar');
GO

-- Urunler Tablosuna 15 Adet Yeni ve Zenginleþtirilmiþ Veri Ekleme
INSERT INTO Urunler (KategoriID, ModelAdi, Fiyat, StokMiktari) VALUES 
(1, 'iPhone 15 Pro Max 256GB', 85000.00, 20),
(1, 'Samsung Galaxy S24 Ultra 512GB', 75000.00, 15),
(1, 'Xiaomi 14 Pro 256GB', 48000.00, 25),
(1, 'POCO X6 Pro 5G (Oyuncu Telefonu)', 22000.00, 35),
(2, 'Nokia 3310 (Yeni Nesil)', 2500.00, 50),
(3, 'Apple AirPods Pro 2. Nesil', 9500.00, 40),
(3, 'Samsung Galaxy Buds 2 Pro', 5500.00, 30),
(4, 'Apple Watch Ultra 2', 42000.00, 10),
(4, 'Samsung Galaxy Watch 6 Classic', 9500.00, 20),
(5, 'Spigen 45W Hýzlý Þarj Adaptörü', 850.00, 100),
(6, 'Anker PowerLine III Type-C Kablo', 450.00, 120),
(7, 'iPhone 15 Pro Max Magsafe Þeffaf Kýlýf', 1200.00, 60),
(8, 'Spigen Galaxy S24 Ultra Ekran Koruyucu Cam', 800.00, 75),
(9, 'Anker PowerCore 20000mAh Powerbank', 1800.00, 45),
(10, 'iPad Air 5. Nesil 64GB', 26000.00, 12);
GO

-- Musteriler Tablosuna 10 Adet Veri Ekleme
INSERT INTO Musteriler (AdSoyad, TelefonNo, Email) VALUES 
('Ahmet Yýlmaz', '05551112233', 'ahmet.yilmaz@email.com'),
('Ayþe Kaya', '05322223344', 'ayse.kaya@email.com'),
('Mustafa Kaan Ok', '05443334455', 'mustafa.kaan@email.com'),
('Fatma Çelik', '05334445566', 'fatma.celik@email.com'),
('Mehmet Demir', '05555556677', 'mehmet.demir@email.com'),
('Zeynep Þahin', '05426667788', 'zeynep.sahin@email.com'),
('Ayþe Yýlmaz', '05327778899', 'ayse.yilmaz@email.com'),
('Ali Yýldýz', '05448889900', 'ali.yildiz@email.com'),
('Elif Öztürk', '05559990011', 'elif.ozturk@email.com'),
('Burak Doðan', '05330001122', 'burak.dogan@email.com');
GO

-- Personeller Tablosuna 10 Adet Veri Ekleme
INSERT INTO Personeller (AdSoyad, Gorev, Maas) VALUES 
('Hamza Tandoðan', 'Maðaza Müdürü', 55000.00),
('Engin Kerem Akyüz', 'Müdür Yardýmcýsý', 45000.00),
('Hasan Yýlmaz', 'Satýþ Temsilcisi', 30000.00),
('Sevgi Aydýn', 'Satýþ Temsilcisi', 30000.00),
('Murat Tekin', 'Teknik Servis Uzmaný', 35000.00),
('Aslý Can', 'Kasiyer', 25000.00),
('Kaan Erdem', 'Depo Sorumlusu', 28000.00),
('Büþra Yücel', 'Müþteri Ýliþkileri', 27000.00),
('Deniz Arslan', 'Satýþ Temsilcisi', 30000.00),
('Ozan Koç', 'Satýþ Temsilcisi', 30000.00);
GO

-- Satislar Tablosuna 10 Adet Geçmiþ Ýþlem Ekleme
INSERT INTO Satislar (UrunID, MusteriID, PersonelID, SatisTarihi, Adet, ToplamTutar) VALUES 
(1, 1, 3, '2026-05-10 10:30:00', 1, 85000.00),
(6, 2, 4, '2026-05-10 11:15:00', 1, 9500.00),
(2, 3, 1, '2026-05-11 14:20:00', 1, 75000.00),
(12, 4, 3, '2026-05-11 15:45:00', 2, 2400.00),
(15, 5, 2, '2026-05-12 09:10:00', 1, 26000.00),
(3, 6, 9, '2026-05-12 13:00:00', 1, 48000.00),
(5, 7, 10, '2026-05-13 16:30:00', 5, 12500.00),
(9, 8, 4, '2026-05-13 17:45:00', 1, 9500.00),
(11, 9, 3, '2026-05-14 10:05:00', 3, 1350.00),
(14, 10, 8, '2026-05-14 11:55:00', 1, 1800.00);
GO


-- ==========================================
-- GÖRÜNÜMLER, TETÝKLEYÝCÝLER VE PROSEDÜRLER
-- ==========================================

-- View 1: Satýþlarý detaylý listeleyen yapý
CREATE VIEW vw_SatisDetaylari AS
SELECT 
    s.SatisID,
    u.ModelAdi AS [Satýlan Telefon/Ürün],
    m.AdSoyad AS [Müþteri],
    p.AdSoyad AS [Satýþý Yapan Personel],
    s.Adet,
    s.ToplamTutar,
    s.SatisTarihi
FROM Satislar s
INNER JOIN Urunler u ON s.UrunID = u.UrunID
INNER JOIN Musteriler m ON s.MusteriID = m.MusteriID
INNER JOIN Personeller p ON s.PersonelID = p.PersonelID;
GO

-- View 2: Ürünlerin anlýk stok durumunu gösteren yapý
CREATE VIEW vw_StokRaporu AS
SELECT 
    k.KategoriAdi,
    u.ModelAdi,
    u.Fiyat,
    u.StokMiktari
FROM Urunler u
INNER JOIN Kategoriler k ON k.KategoriID = u.KategoriID;
GO

-- Trigger 1: Satýþ yapýldýðýnda stok düþüren tetikleyici
CREATE TRIGGER trg_StokDus 
ON Satislar
AFTER INSERT
AS
BEGIN
    DECLARE @SatilanUrunID INT, @SatilanAdet INT;
    SELECT @SatilanUrunID = UrunID, @SatilanAdet = Adet FROM inserted;

    UPDATE Urunler
    SET StokMiktari = StokMiktari - @SatilanAdet
    WHERE UrunID = @SatilanUrunID;
END;
GO

-- Trigger 2: Satýþ iptalinde stoklarý geri yükleyen tetikleyici
CREATE TRIGGER trg_SatisIptalStokGeriYukle
ON Satislar
AFTER DELETE
AS
BEGIN
    DECLARE @IptalUrunID INT, @IptalAdet INT;
    SELECT @IptalUrunID = UrunID, @IptalAdet = Adet FROM deleted;

    UPDATE Urunler
    SET StokMiktari = StokMiktari + @IptalAdet
    WHERE UrunID = @IptalUrunID;
END;
GO

-- Procedure 1: Yeni müþteri ekleyen iþlem
CREATE PROCEDURE sp_YeniMusteriEkle
    @AdSoyad NVARCHAR(100),
    @TelefonNo NVARCHAR(15),
    @Email NVARCHAR(100)
AS
BEGIN
    INSERT INTO Musteriler (AdSoyad, TelefonNo, Email)
    VALUES (@AdSoyad, @TelefonNo, @Email);
END;
GO

-- Procedure 2: Satýþ iþlemi yapan ve otomatik tutar hesaplayan iþlem
CREATE PROCEDURE sp_SatisYap
    @p_UrunID INT,
    @p_MusteriID INT,
    @p_PersonelID INT,
    @p_Adet INT
AS
BEGIN
    DECLARE @BirimFiyat DECIMAL(18,2);
    DECLARE @Toplam DECIMAL(18,2);

    SELECT @BirimFiyat = Fiyat FROM Urunler WHERE UrunID = @p_UrunID;
    SET @Toplam = @BirimFiyat * @p_Adet;

    INSERT INTO Satislar (UrunID, MusteriID, PersonelID, Adet, ToplamTutar)
    VALUES (@p_UrunID, @p_MusteriID, @p_PersonelID, @p_Adet, @Toplam);
END;
GO

-- Index 1: Telefon numarasýna göre hýzlý arama
CREATE NONCLUSTERED INDEX idx_MusteriTelefon
ON Musteriler(TelefonNo);
GO

-- Index 2: Model adýna göre hýzlý arama
CREATE NONCLUSTERED INDEX idx_UrunModelAdi
ON Urunler(ModelAdi);
GO