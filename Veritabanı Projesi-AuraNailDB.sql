CREATE DATABASE AuraNailDB;
GO
USE AuraNailDB;
GO

-- 1. Müşteriler Tablosu
CREATE TABLE Musteriler (
    MusteriID INT PRIMARY KEY IDENTITY(1,1),
    AdSoyad NVARCHAR(100) NOT NULL,
    Telefon NVARCHAR(20) NOT NULL,
    Email NVARCHAR(100) NULL
);

-- 2. Çalışanlar Tablosu
CREATE TABLE Calisanlar (
    CalisanID INT PRIMARY KEY IDENTITY(1,1),
    AdSoyad NVARCHAR(100) NOT NULL,
    Unvan NVARCHAR(100) NOT NULL,
    UzmanlikAlani NVARCHAR(250) NULL
);

-- 3. Hizmetler Tablosu
CREATE TABLE Hizmetler (
    HizmetID INT PRIMARY KEY IDENTITY(1,1),
    Kategori NVARCHAR(50) NOT NULL,
    HizmetAdi NVARCHAR(100) NOT NULL,
    Ucret DECIMAL(10,2) NOT NULL
);

-- 4. Randevular Tablosu 
CREATE TABLE Randevular (
    RandevuID INT PRIMARY KEY IDENTITY(1,1),
    MusteriID INT NOT NULL FOREIGN KEY REFERENCES Musteriler(MusteriID),
    CalisanID INT NOT NULL FOREIGN KEY REFERENCES Calisanlar(CalisanID),
    HizmetID INT NOT NULL FOREIGN KEY REFERENCES Hizmetler(HizmetID),
    RandevuTarihi DATE NOT NULL,
    RandevuSaati TIME NOT NULL,
    EkNot NVARCHAR(250) NULL,
    Durum NVARCHAR(30) NOT NULL DEFAULT 'Beklemede'
);

-- 5. Yorumlar Tablosu
CREATE TABLE Yorumlar (
    YorumID INT PRIMARY KEY IDENTITY(1,1),
    MusteriID INT NOT NULL FOREIGN KEY REFERENCES Musteriler(MusteriID),
    Puan INT NOT NULL CHECK (Puan BETWEEN 1 AND 5),
    YorumMetni NVARCHAR(500) NOT NULL,
    Tarih DATE NOT NULL DEFAULT GETDATE()
);
GO

-- Musteriler (12 kayıt)
INSERT INTO Musteriler (AdSoyad, Telefon, Email) VALUES
('Selin Kaya', '05000000001', 'selin.kaya@ornek.com'),
('Zeynep Aydın', '05000000002', 'zeynep.aydin@ornek.com'),
('Melis Yılmaz', '05000000003', 'melis.yilmaz@ornek.com'),
('Elif Demir', '05000000004', 'elif.demir@ornek.com'),
('Ceren Şahin', '05000000005', 'ceren.sahin@ornek.com'),
('Defne Arslan', '05000000006', 'defne.arslan@ornek.com'),
('İrem Çelik', '05000000007', 'irem.celik@ornek.com'),
('Derya Koç', '05000000008', 'derya.koc@ornek.com'),
('Berna Yıldız', '05000000009', 'berna.yildiz@ornek.com'),
('Seda Aksoy', '05000000010', 'seda.aksoy@ornek.com'),
('Yağmur Kurt', '05000000011', 'yagmur.kurt@ornek.com'),
('Gizem Özkan', '05000000012', 'gizem.ozkan@ornek.com');

SELECT * FROM Musteriler;

-- Calisanlar (12 kayıt)
INSERT INTO Calisanlar (AdSoyad, Unvan, UzmanlikAlani) VALUES
('Buse Mataraci', 'Protez Tırnak & Nail Art Uzmanı', 'Yaratıcı nail art, trend tasarımlar'),
('Kübra Taşdemir', 'Protez Tırnak & Nail Art Uzmanı', 'Jel protez tırnak, french/ombre'),
('Elanur Aydemir', 'Protez Tırnak & Kalıcı Oje Uzmanı', 'El-ayak kalıcı oje uygulamaları'),
('Ayça Mataraci', 'Rus / Kuru Manikür Uzmanı', 'Tırnak eti temizliği, doğal tırnak bakımı'),
('Eda Nur Badem', 'Medikal Pedikür & Spa Uzmanı', 'Batık, topuk bakımı, hassas ayak sağlığı'),
('Büşra Mataraci', 'Jel Güçlendirme & Bakım Uzmanı', 'Hasarlı tırnak onarımı, jel güçlendirme'),
('Gamze Öztürk', 'Kalıcı Oje Uzmanı', 'Klasik French ve pastel tonlar'),
('Hazal Güneş', 'Manikür & Pedikür Uzmanı', 'Spa el-ayak bakımı'),
('Nilay Erdem', 'Nail Art Tasarımcısı', '3D floral ve krom tasarımlar'),
('Merve Tekin', 'Protez Tırnak Uzmanı', 'Badem ve balerin form uygulamaları'),
('Pelin Acar', 'Medikal Pedikür Uzmanı', 'Diyabetik ve hassas ayak bakımı'),
('Dilan Kara', 'Tırnak Bakım Uzmanı', 'IBX bakım ve doğal tırnak güçlendirme');

SELECT * FROM Calisanlar;

-- Hizmetler (12 kayıt)
INSERT INTO Hizmetler (Kategori, HizmetAdi, Ucret) VALUES
('Protez Tırnak', 'Jel Protez Tırnak', 1200.00),
('Protez Tırnak', 'Protez Tırnak Bakım', 850.00),
('Protez Tırnak', 'Tırnak Çıkarma', 350.00),
('Protez Tırnak', 'Tek Tırnak Tamiri', 150.00),
('Kalıcı Oje & Nail Art', 'Kalıcı Oje (El)', 600.00),
('Kalıcı Oje & Nail Art', 'Kalıcı Oje (Ayak)', 700.00),
('Kalıcı Oje & Nail Art', 'French / Ombre', 150.00),
('Kalıcı Oje & Nail Art', 'Nail Art (Tırnak Başı)', 75.00),
('Manikür & Pedikür', 'Rus / Kuru Manikür', 450.00),
('Manikür & Pedikür', 'Medikal Pedikür', 750.00),
('Manikür & Pedikür', 'Spa Manikür & Pedikür', 1100.00),
('Manikür & Pedikür', 'Tırnak Güçlendirme', 500.00);

SELECT * FROM Hizmetler;

-- Randevular (12 kayıt)
INSERT INTO Randevular (MusteriID, CalisanID, HizmetID, RandevuTarihi, RandevuSaati, EkNot, Durum) VALUES
(1, 1, 1, '2026-12-22', '10:00', 'Badem form, bordo renk', 'Onaylandı'),
(2, 2, 5, '2026-12-22', '11:30', 'Klasik French', 'Beklemede'),
(3, 3, 6, '2026-12-23', '13:00', 'Süt beyazı', 'Tamamlandı'),
(4, 4, 9, '2026-12-23', '14:30', 'Doğal görünüm', 'Onaylandı'),
(5, 5, 10, '2026-12-24', '15:00', 'Hassas topuk bakımı', 'Beklemede'),
(6, 6, 2, '2026-12-24', '16:30', '3 haftalık bakım', 'Onaylandı'),
(7, 1, 8, '2026-12-25', '11:00', '3D çiçek detayı', 'Beklemede'),
(8, 7, 5, '2026-12-26', '12:30', 'Nude pembe jel', 'Tamamlandı'),
(9, 8, 9, '2026-12-27', '15:30', 'Özel not yok', 'Onaylandı'),
(10, 9, 1, '2026-12-28', '17:00', 'Krom & Y2K tasarım', 'İptal'),
(11, 10, 11, '2026-12-29', '10:30', 'El ve ayak kombine bakım', 'Onaylandı'),
(12, 12, 12, '2026-12-30', '14:00', 'İnce tırnaklar için güçlendirme', 'Beklemede');

SELECT * FROM Randevular;

-- Yorumlar (12 kayıt)
INSERT INTO Yorumlar (MusteriID, Puan, YorumMetni, Tarih) VALUES
(1, 5, 'Hem ortam çok hijyenik hem de protez tırnak tam hayal ettiğim gibi oldu.', '2026-12-01'),
(2, 5, 'Nail art konusunda gerçekten çok yetenekliler.', '2026-12-03'),
(3, 5, 'Çalışanlar çok güler yüzlü, kesinlikle düzenli geleceğim.', '2026-12-05'),
(4, 4, 'Manikür çok özenliydi, sadece biraz bekledim.', '2026-12-07'),
(5, 5, 'Medikal pedikür sonrası ayaklarım çok rahatladı.', '2026-12-09'),
(6, 5, 'Bakım işlemi hızlı ve kalıcı oldu, teşekkürler.', '2026-12-11'),
(7, 4, 'Tasarım harikaydı, renk seçenekleri çok fazla.', '2026-12-13'),
(8, 5, 'Kalıcı ojem haftalarca bozulmadan kaldı.', '2026-12-15'),
(9, 5, 'Hijyen kurallarına gerçekten dikkat ediyorlar.', '2026-12-17'),
(10, 4, 'Randevu almak çok kolaydı, ortam çok ferah.', '2026-12-19'),
(11, 5, 'Spa manikür ve pedikür tam bir terapi gibiydi.', '2026-12-20'),
(12, 5, 'Tırnaklarım artık hiç kırılmıyor, çok memnunum.', '2026-12-21');
GO

SELECT * FROM Yorumlar;

-- A) Basit ve Koşullu Sorgular
SELECT * FROM Hizmetler WHERE Ucret >= 600 ORDER BY Ucret DESC;
SELECT * FROM Randevular WHERE Durum = 'Onaylandı';

-- B) Birden Fazla Tabloya Dayalı Sorgu (INNER JOIN)
SELECT
    r.RandevuID,
    m.AdSoyad AS MusteriAdi,
    c.AdSoyad AS UzmanAdi,
    h.HizmetAdi,
    h.Ucret,
    r.RandevuTarihi,
    r.RandevuSaati,
    r.Durum
FROM Randevular r
INNER JOIN Musteriler m ON r.MusteriID = m.MusteriID
INNER JOIN Calisanlar c ON r.CalisanID = c.CalisanID
INNER JOIN Hizmetler h ON r.HizmetID = h.HizmetID
ORDER BY r.RandevuTarihi ASC;

-- C) Gruplama ve Toplama Fonksiyonları (GROUP BY, COUNT, SUM)
SELECT
    h.Kategori,
    COUNT(r.RandevuID) AS RandevuSayisi,
    SUM(h.Ucret) AS ToplamGelir
FROM Randevular r
INNER JOIN Hizmetler h ON r.HizmetID = h.HizmetID
GROUP BY h.Kategori;

-- D) Alt Sorgu - Ortalama fiyattan pahalı hizmetler
SELECT HizmetAdi, Kategori, Ucret
FROM Hizmetler
WHERE Ucret > (SELECT AVG(Ucret) FROM Hizmetler);

-- E) Veri Güncelleme ve Silme (UPDATE ve DELETE)
UPDATE Randevular
SET Durum = 'Onaylandı'
WHERE RandevuID = 2;

DELETE FROM Randevular
WHERE Durum = 'İptal';
GO

-- String Fonksiyonları: CONCAT, LEFT, UPPER
SELECT
    UPPER(m.AdSoyad) AS BuyukAdSoyad,
    LEFT(m.Telefon, 4) AS AlanKodu,
    CONCAT(m.AdSoyad, ' (', m.Email, ')') AS MusteriIletisim
FROM Musteriler m;

-- Tarih Fonksiyonları: GETDATE(), DATEDIFF
SELECT
    RandevuID,
    RandevuTarihi,
    GETDATE() AS BugunTarihi,
    DATEDIFF(DAY, GETDATE(), RandevuTarihi) AS KalanGun
FROM Randevular;

-- Matematik Fonksiyonları: AVG, SUM, COUNT
SELECT
    COUNT(*) AS ToplamHizmetSayisi,
    AVG(Ucret) AS OrtalamaHizmetUcreti,
    SUM(Ucret) AS TumHizmetlerToplamUcreti
FROM Hizmetler;
GO

-- A) Stored Procedure: Yeni Hizmet Ekleme
CREATE PROCEDURE sp_YeniHizmetEkle
    @Kategori NVARCHAR(50),
    @HizmetAdi NVARCHAR(100),
    @Ucret DECIMAL(10,2)
AS
BEGIN
    INSERT INTO Hizmetler (Kategori, HizmetAdi, Ucret)
    VALUES (@Kategori, @HizmetAdi, @Ucret);
END;
GO

-- Stored Procedure Testi
EXEC sp_YeniHizmetEkle 'Kalıcı Oje & Nail Art', 'Krom Tozu Uygulaması', 250.00;
SELECT * FROM Hizmetler WHERE HizmetAdi = 'Krom Tozu Uygulaması';
GO

-- B) Trigger:
CREATE TRIGGER trg_MusteriSilininceTemizle
ON Musteriler
INSTEAD OF DELETE
AS
BEGIN
    DELETE FROM Randevular WHERE MusteriID IN (SELECT MusteriID FROM deleted);
    DELETE FROM Yorumlar WHERE MusteriID IN (SELECT MusteriID FROM deleted);
    DELETE FROM Musteriler WHERE MusteriID IN (SELECT MusteriID FROM deleted);
END;
GO

-- C) Nonclustered Index: Randevu tarihine göre hızlı sorgulama
CREATE NONCLUSTERED INDEX IX_Randevular_Tarih
ON Randevular(RandevuTarihi);
GO

-- Index Kontrol Sorgusu
SELECT name AS IndexAdi, type_desc AS IndexTipi
FROM sys.indexes
WHERE object_id = OBJECT_ID('Randevular') AND name IS NOT NULL;
GO