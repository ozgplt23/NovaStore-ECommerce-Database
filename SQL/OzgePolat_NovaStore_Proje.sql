/* =====================================================================
   NOVASTORE E-TİCARET VERİ YÖNETİM SİSTEMİ
   Dosya : OzgePolat_NovaStore_Proje.sql
   Sunucu: localhost\SQLEXPRESS (SQL Server 2025 Express)
   Not   : Dosya baştan sona yeniden çalıştırılabilir.
           BÖLÜM 7 (BACKUP) için C:\Yedek\ klasörü önceden oluşturulmalıdır.
   ===================================================================== */

-- =====================================================================
-- BÖLÜM 1: VERİ TABANI OLUŞTURMA
-- =====================================================================
IF DB_ID('NovaStoreDB') IS NULL
    CREATE DATABASE NovaStoreDB COLLATE Turkish_CI_AS;
GO

-- =====================================================================
-- BÖLÜM 2: VERİ TABANINI SEÇME
-- =====================================================================
USE NovaStoreDB;
GO

-- =====================================================================
-- BÖLÜM 3: TABLOLARIN OLUŞTURULMASI (DDL)  -  Ödev Bölüm 1
-- =====================================================================
-- Yeniden çalıştırma için eski nesneler (bağımlı olandan başlayarak) silinir
DROP VIEW  IF EXISTS vw_SiparisOzet;
DROP TABLE IF EXISTS OrderDetails;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Categories;
GO

-- A. Categories
CREATE TABLE Categories (
    CategoryID   INT IDENTITY(1,1) NOT NULL,
    CategoryName VARCHAR(50) NOT NULL,
    CONSTRAINT PK_Categories PRIMARY KEY (CategoryID)
);

-- B. Products
CREATE TABLE Products (
    ProductID   INT IDENTITY(1,1) NOT NULL,
    ProductName VARCHAR(100) NOT NULL,
    Price       DECIMAL(10,2),
    Stock       INT CONSTRAINT DF_Products_Stock DEFAULT 0,
    CategoryID  INT,
    CONSTRAINT PK_Products PRIMARY KEY (ProductID),
    CONSTRAINT FK_Products_Categories FOREIGN KEY (CategoryID)
        REFERENCES Categories (CategoryID)
);

-- C. Customers
CREATE TABLE Customers (
    CustomerID INT IDENTITY(1,1) NOT NULL,
    FullName   VARCHAR(50),
    City       VARCHAR(20),
    Email      VARCHAR(100),
    CONSTRAINT PK_Customers PRIMARY KEY (CustomerID),
    CONSTRAINT UQ_Customers_Email UNIQUE (Email)
);

-- D. Orders
CREATE TABLE Orders (
    OrderID     INT IDENTITY(1,1) NOT NULL,
    CustomerID  INT,
    OrderDate   DATETIME CONSTRAINT DF_Orders_OrderDate DEFAULT GETDATE(),
    TotalAmount DECIMAL(10,2),
    CONSTRAINT PK_Orders PRIMARY KEY (OrderID),
    CONSTRAINT FK_Orders_Customers FOREIGN KEY (CustomerID)
        REFERENCES Customers (CustomerID)
);

-- E. OrderDetails
CREATE TABLE OrderDetails (
    DetailID  INT IDENTITY(1,1) NOT NULL,
    OrderID   INT,
    ProductID INT,
    Quantity  INT,
    CONSTRAINT PK_OrderDetails PRIMARY KEY (DetailID),
    CONSTRAINT FK_OrderDetails_Orders FOREIGN KEY (OrderID)
        REFERENCES Orders (OrderID),
    CONSTRAINT FK_OrderDetails_Products FOREIGN KEY (ProductID)
        REFERENCES Products (ProductID)
);
GO

-- =====================================================================
-- BÖLÜM 4: ÖRNEK VERİ EKLEME (DML - INSERT)  -  Ödev Bölüm 2
-- =====================================================================

-- Görev 1: 5 Kategori
INSERT INTO Categories (CategoryName) VALUES
('Elektronik'),
('Giyim'),
('Kitap'),
('Kozmetik'),
('Ev ve Yaşam');

-- Görev 2: 12 Ürün
INSERT INTO Products (ProductName, Price, Stock, CategoryID) VALUES
('Akıllı Telefon',                      18999.00,  15, 1),
('Kablosuz Kulaklık',                    1499.50,  42, 1),
('Dizüstü Bilgisayar',                  32500.00,   8, 1),
('Erkek Kot Pantolon',                    749.90,  60, 2),
('Kadın Spor Ayakkabı',                  1299.00,  18, 2),
('Pamuklu Tişört',                        199.90, 120, 2),
('SQL Server ile Veri Tabanı Yönetimi',   285.00,  35, 3),
('Roman Seti (3 Kitap)',                  360.00,  12, 3),
('Nemlendirici Krem',                     245.50,  75, 4),
('Parfüm 50 ml',                          899.00,  19, 4),
('Kahve Makinesi',                       2150.00,  25, 5),
('Nevresim Takımı',                       640.00,   9, 5);

-- Görev 3: 6 Müşteri
INSERT INTO Customers (FullName, City, Email) VALUES
('Ahmet Yılmaz', 'Ankara',   'ahmet.yilmaz@example.com'),
('Elif Demir',   'İstanbul', 'elif.demir@example.com'),
('Mehmet Kaya',  'İzmir',    'mehmet.kaya@example.com'),
('Zeynep Çelik', 'Bursa',    'zeynep.celik@example.com'),
('Can Aydın',    'Erzurum',  'can.aydin@example.com'),
('Selin Arslan', 'Antalya',  'selin.arslan@example.com');

-- Görev 4a: 10 Sipariş (TotalAmount = detaylardaki fiyat x adet toplamı)
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, '20260115 09:42:15',  2069.50),   -- OrderID 1
(1, '20260310 14:18:33',  1149.70),   -- OrderID 2
(2, '20260205 11:05:47', 18999.00),   -- OrderID 3
(2, '20260520 19:27:08',  1390.00),   -- OrderID 4
(3, '20260412 16:50:21', 32500.00),   -- OrderID 5
(4, '20260618 10:33:56',  1898.70),   -- OrderID 6
(5, '20260825 21:14:02',  3430.00),   -- OrderID 7
(6, '20260930 13:08:39',   890.50),   -- OrderID 8
(3, '20261014 17:45:12',  2999.00),   -- OrderID 9
(5, '20261122 08:21:50',  1539.00);   -- OrderID 10

-- Görev 4b: 18 Sipariş Detayı (OrderID, ProductID, Quantity)
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES
(1, 2, 1), (1, 7, 2),
(2, 4, 1), (2, 6, 2),
(3, 1, 1),
(4, 9, 2), (4, 10, 1),
(5, 3, 1),
(6, 5, 1), (6, 6, 3),
(7, 11, 1), (7, 12, 2),
(8, 8, 1), (8, 7, 1), (8, 9, 1),
(9, 2, 2),
(10, 10, 1), (10, 12, 1);
GO

-- =====================================================================
-- BÖLÜM 5: SORGULAMA VE ANALİZ (DQL)  -  Ödev Bölüm 3
-- =====================================================================

-- ---------------------------------------------------------------------
-- SORGU 1 (Bölüm 3 - Madde 1): Temel Listeleme
-- Stok miktarı 20'den az olan ürünler, stoğa göre azalan sırada
-- ---------------------------------------------------------------------
SELECT ProductName, Stock
FROM Products
WHERE Stock < 20
ORDER BY Stock DESC;
GO

-- ---------------------------------------------------------------------
-- SORGU 2 (Bölüm 3 - Madde 2): Veri Birleştirme (INNER JOIN)
-- Hangi müşteri hangi tarihte sipariş vermiş
-- ---------------------------------------------------------------------
SELECT c.FullName    AS MusteriAdi,
       c.City        AS Sehir,
       o.OrderDate   AS SiparisTarihi,
       o.TotalAmount AS ToplamTutar
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
ORDER BY o.OrderDate;
GO

-- ---------------------------------------------------------------------
-- SORGU 3 (Bölüm 3 - Madde 3): Çoklu Birleştirme (5 tablo)
-- Ahmet Yılmaz'ın satın aldığı ürünler, fiyatları ve kategorileri
-- ---------------------------------------------------------------------
SELECT p.ProductName    AS UrunAdi,
       p.Price          AS UrunFiyati,
       cat.CategoryName AS KategoriAdi
FROM Customers c
INNER JOIN Orders o        ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails od ON o.OrderID    = od.OrderID
INNER JOIN Products p      ON od.ProductID = p.ProductID
INNER JOIN Categories cat  ON p.CategoryID = cat.CategoryID
WHERE c.FullName = N'Ahmet Yılmaz';
GO

-- ---------------------------------------------------------------------
-- SORGU 4 (Bölüm 3 - Madde 4): Gruplama ve Aggregate (LEFT JOIN)
-- Her kategoride kaç ürün var (ürünü olmayan kategoriler de görünür)
-- ---------------------------------------------------------------------
SELECT cat.CategoryName   AS KategoriAdi,
       COUNT(p.ProductID) AS UrunSayisi
FROM Categories cat
LEFT JOIN Products p ON cat.CategoryID = p.CategoryID
GROUP BY cat.CategoryName
ORDER BY cat.CategoryName;
GO

-- ---------------------------------------------------------------------
-- SORGU 5 (Bölüm 3 - Madde 5): Ciro Analizi (SUM, GROUP BY, ORDER BY)
-- Müşteri bazında toplam ciro, çoktan aza
-- ---------------------------------------------------------------------
SELECT c.FullName         AS MusteriAdi,
       SUM(o.TotalAmount) AS ToplamCiro
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.FullName
ORDER BY ToplamCiro DESC;
GO

-- ---------------------------------------------------------------------
-- SORGU 6 (Bölüm 3 - Madde 6): Zaman Analizi (DATEDIFF, GETDATE)
-- Siparişlerin üzerinden kaç gün geçti
-- ---------------------------------------------------------------------
SELECT OrderID,
       OrderDate,
       DATEDIFF(DAY, OrderDate, GETDATE()) AS GecenGunSayisi
FROM Orders
ORDER BY OrderDate;
GO

-- =====================================================================
-- BÖLÜM 6: VIEW OLUŞTURMA  -  Ödev Bölüm 4 - Madde 1
-- Müşteri adı, sipariş tarihi, ürün adı ve adet bilgisi tek görünümde
-- =====================================================================
CREATE OR ALTER VIEW vw_SiparisOzet
AS
SELECT c.FullName    AS MusteriAdi,
       o.OrderDate   AS SiparisTarihi,
       p.ProductName AS UrunAdi,
       od.Quantity   AS Adet
FROM Customers c
INNER JOIN Orders o        ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails od ON o.OrderID    = od.OrderID
INNER JOIN Products p      ON od.ProductID = p.ProductID;
GO

-- View'ı test etme
SELECT * FROM vw_SiparisOzet ORDER BY SiparisTarihi;
GO

-- =====================================================================
-- BÖLÜM 7: YEDEKLEME (BACKUP)  -  Ödev Bölüm 4 - Madde 2
-- ÖNEMLİ: C:\Yedek\ klasörü önceden oluşturulmalı ve SQL Server servis
-- hesabı (NT Service\MSSQL$SQLEXPRESS) bu klasöre yazma iznine sahip olmalıdır.
-- =====================================================================
BACKUP DATABASE NovaStoreDB
TO DISK = N'C:\Yedek\NovaStoreDB.bak'
WITH INIT,
     NAME  = N'NovaStoreDB Tam Yedek',
     STATS = 10;
GO
