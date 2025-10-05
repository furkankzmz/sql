-- Basit stok güncelleme: Yeni sipariş eklenince stok azalır, sipariş silinince stok artar
CREATE TRIGGER SiparisDetay_Stock ON Siparis_Detay
AFTER INSERT, DELETE
AS
BEGIN
    -- Yeni sipariş eklendiyse stok azalt
    IF EXISTS (SELECT * FROM inserted)
    BEGIN
        UPDATE Urun
        SET stok = stok - inserted.adet
        FROM Urun
        JOIN inserted ON Urun.id = inserted.urun_id;
    END

    -- Sipariş silindiyse stok geri ekle
    IF EXISTS (SELECT * FROM deleted)
    BEGIN
        UPDATE Urun
        SET stok = stok + deleted.adet
        FROM Urun
        JOIN deleted ON Urun.id = deleted.urun_id;
    END
END
GO

-- DML Örnekleri: INSERT, UPDATE, DELETE
-- INSERT: yeni müşteri ekle
INSERT INTO Musteri (ad, soyad, email, sehir) VALUES ('Alperen', 'Soyturk', 'alperenb.soyturk@gmail.com', 'Antalya');

-- ürün fiyatını güncelle
UPDATE Urun SET fiyat = 16000.00 WHERE ad = 'Laptop';

-- bir siparişi sil (detaylar cascade ile silinir ve stok geri eklenir)
DELETE FROM Siparis WHERE id = 2;



-- ============================================
-- C. VERİ SORGULAMA VE RAPORLAMA
-- ============================================

-- TEMEL SORGULAR
-- 1) En çok sipariş veren 5 müşteri
SELECT TOP 5 m.ad, m.soyad, COUNT(s.id) AS siparis_sayisi
FROM Musteri m
LEFT JOIN Siparis s ON s.musteri_id = m.id
GROUP BY m.ad, m.soyad
ORDER BY siparis_sayisi DESC;

-- 2) En çok satılan ürünler
SELECT u.ad, SUM(sd.adet) AS toplam_adet
FROM Urun u
LEFT JOIN Siparis_Detay sd ON sd.urun_id = u.id
GROUP BY u.ad
ORDER BY toplam_adet DESC;

-- 3) En yüksek cirosu olan satıcılar
SELECT sa.ad, SUM(sd.adet * sd.fiyat) AS toplam_ciro
FROM Satici sa
LEFT JOIN Urun u ON u.satici_id = sa.id
LEFT JOIN Siparis_Detay sd ON sd.urun_id = u.id
GROUP BY sa.ad
ORDER BY toplam_ciro DESC;

-- AGGREGATE & GROUP BY SORGULARI
-- 4) Şehirlere göre müşteri sayısı
SELECT sehir, COUNT(*) AS musteri_sayisi
FROM Musteri
GROUP BY sehir
ORDER BY musteri_sayisi DESC;

-- 5) Kategori bazlı toplam satışlar
SELECT k.ad AS kategori, 
       SUM(sd.adet) AS toplam_adet,
       SUM(sd.adet * sd.fiyat) AS toplam_tutar
FROM Kategori k
LEFT JOIN Urun u ON u.kategori_id = k.id
LEFT JOIN Siparis_Detay sd ON sd.urun_id = u.id
GROUP BY k.ad
ORDER BY toplam_tutar DESC;

-- 6) Aylara göre sipariş sayısı
SELECT YEAR(tarih) AS yil, 
       MONTH(tarih) AS ay, 
       COUNT(*) AS siparis_sayisi
FROM Siparis
GROUP BY YEAR(tarih), MONTH(tarih)
ORDER BY yil, ay;

-- JOIN SORGULARI
-- 7) Siparişlerde müşteri + ürün + satıcı bilgisi
SELECT s.id AS siparis_no, 
       s.tarih,
       m.ad AS musteri_adi, 
       m.soyad AS musteri_soyadi,
       u.ad AS urun_adi, 
       sd.adet, 
       sd.fiyat,
       sa.ad AS satici_adi
FROM Siparis s
JOIN Musteri m ON m.id = s.musteri_id
JOIN Siparis_Detay sd ON sd.siparis_id = s.id
JOIN Urun u ON u.id = sd.urun_id
JOIN Satici sa ON sa.id = u.satici_id;

-- 8) Hiç satılmamış ürünler
SELECT u.ad AS urun_adi
FROM Urun u
LEFT JOIN Siparis_Detay sd ON sd.urun_id = u.id
WHERE sd.id IS NULL;

-- 9) Hiç sipariş vermemiş müşteriler
SELECT m.ad, m.soyad
FROM Musteri m
LEFT JOIN Siparis s ON s.musteri_id = m.id
WHERE s.id IS NULL;