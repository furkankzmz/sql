-- Veritabanı Tablo Oluşturma
CREATE TABLE Kategori (
    id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    ad NVARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Satici (
    id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    ad NVARCHAR(100) NOT NULL,
    adres NVARCHAR(200) NOT NULL
);

CREATE TABLE Musteri (
    id INT PRIMARY KEY IDENTITY(1,1),
    ad NVARCHAR(50) NOT NULL,
    soyad NVARCHAR(50) NOT NULL,
    email NVARCHAR(100) NOT NULL UNIQUE,
    sehir NVARCHAR(50) NOT NULL,
    kayit_tarihi DATE DEFAULT GETDATE()
);

CREATE TABLE Urun (
    id INT PRIMARY KEY IDENTITY(1,1),
    ad NVARCHAR(100) NOT NULL,
    fiyat DECIMAL(10, 2) NOT NULL,
    stok INT NOT NULL CHECK (stok >= 0),
    kategori_id INT FOREIGN KEY REFERENCES Kategori(id) NOT NULL,
    satici_id INT FOREIGN KEY REFERENCES Satici(id) NOT NULL
);

CREATE TABLE Siparis (
    id INT PRIMARY KEY IDENTITY(1,1),
    musteri_id INT FOREIGN KEY REFERENCES Musteri(id) NOT NULL,
    tarih DATE DEFAULT GETDATE(),
    toplam_tutar DECIMAL(10,2) NOT NULL,
    odeme_turu NVARCHAR(20) NOT NULL
);

CREATE TABLE Siparis_Detay (
    id INT PRIMARY KEY IDENTITY(1,1),
    siparis_id INT NOT NULL FOREIGN KEY REFERENCES Siparis(id) ON DELETE CASCADE,
    urun_id INT NOT NULL FOREIGN KEY REFERENCES Urun(id),
    adet INT NOT NULL CHECK (adet > 0),
    fiyat DECIMAL(10,2) NOT NULL CHECK (fiyat >= 0),
    UNIQUE (siparis_id, urun_id)
);

-- Örnek Veriler
INSERT INTO Musteri (ad, soyad, email, sehir, kayit_tarihi) VALUES
('Furkan','Kızmaz','furkankzmz@gmail.com','İstanbul', DEFAULT),
('Furkan', 'Kızmaz', 'furkankzmz@outlook.com', 'İstanbul', DEFAULT),
('Eren', 'Erdem', 'erenrdm@egmail.com', 'İstanbul', DEFAULT),
('Mehmet', 'Çelik', 'mehmet.celik@gmail.com', 'İstanbul', DEFAULT);

INSERT INTO Kategori (ad) VALUES
('Elektronik'),
('Ev Eşyaları'),
('Kitap');

INSERT INTO Satici (ad, adres) VALUES
('Furkan', 'İstanbul, Türkiye'),
('Eren', 'İstanbul, Türkiye'),
('Mustafa', 'İzmir, Türkiye');

INSERT INTO Urun (ad, fiyat, stok, kategori_id, satici_id) VALUES
('Laptop', 15000.00, 10, 1, 1),
('Süpürge', 2000.00, 25, 2, 2),
('Roman Kitabı', 50.00, 100, 3, 3);

INSERT INTO Siparis (musteri_id, toplam_tutar, odeme_turu) VALUES
(1, 15050.00, 'Kredi Kartı'),
(2, 2050.00, 'Nakit');

INSERT INTO Siparis_Detay (siparis_id, urun_id, adet, fiyat) VALUES
(1, 1, 1, 15000.00),
(1, 3, 1, 50.00),
(1, 2, 1, 2000.00);