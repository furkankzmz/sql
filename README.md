# **TechCareer SQL Bitirme Projesi**

## Proje Açıklaması
Bu proje, TechCareer SQL eğitimi kapsamında hazırlanmış bir bitirme projesidir. Basit bir e-ticaret sisteminin veritabanı yapısını içerir ve müşteriler, ürünler, siparişler ve satıcılar arasındaki ilişkileri yönetir.

## Veritabanı Yapısı

### Tablolar

#### 1. Musteri
Müşteri bilgilerini saklar (id, ad, soyad, email, sehir, kayit_tarihi)

#### 2. Kategori  
Ürün kategorilerini saklar (id, ad)

#### 3. Satici
Satıcı bilgilerini saklar (id, ad, adres)

#### 4. Urun
Ürün bilgilerini saklar (id, ad, fiyat, stok, kategori_id, satici_id)

#### 5. Siparis
Sipariş bilgilerini saklar (id, musteri_id, tarih, toplam_tutar, odeme_turu)

#### 6. Siparis_Detay
Sipariş detaylarını saklar (id, siparis_id, urun_id, adet, fiyat)

## İlişkiler

- **Bir müşteri → Birden fazla sipariş** (1:N)
- **Bir sipariş → Birden fazla ürün** (1:N)
- **Bir ürün → Bir kategori** (N:1)
- **Bir ürün → Bir satıcı** (N:1)

## Özellikler

### Otomatik Stok Yönetimi
- Yeni sipariş eklendiğinde stok otomatik azalır
- Sipariş silindiğinde stok geri eklenir
- Stok negatife düşemez

### Veri Güvenliği
- Email adresleri benzersiz
- Kategori adları benzersiz
- Stok miktarı 0'dan küçük olamaz
- Sipariş miktarı 0'dan büyük olmalı

## Örnek Raporlar

### Temel Sorgular
1. **En çok sipariş veren 5 müşteri**
2. **En çok satılan ürünler**
3. **En yüksek cirosu olan satıcılar**

### Aggregate & Group By
4. **Şehirlere göre müşteri sayısı**
5. **Kategori bazlı toplam satışlar**
6. **Aylara göre sipariş sayısı**

### JOIN Sorguları
7. **Siparişlerde müşteri + ürün + satıcı bilgisi**
8. **Hiç satılmamış ürünler**
9. **Hiç sipariş vermemiş müşteriler**

## Kullanım

### Kurulum
1. `Create.sql` dosyasını SQL Server'da çalıştırın
2. Tablolar otomatik oluşturulacak
3. `SqlQuery.sql` dosyasından gerekli delete, update fonksonlarına erişebilirsiniz
 
## ER Diyagramı

![ER Diyagramı](ER.png)


## Notlar

- Tarih alanları boş bırakılırsa bugünün tarihi otomatik atanır
- Trigger sayesinde stok yönetimi otomatiktir
- Aynı siparişte aynı ürün iki kez eklenemez

## Teşekkür

TechCareer ekibi ile gerçekleştirdiğimiz bu eğitim süresince SQL eğitimini aldığım sevgili Ömer Faruk DOĞAN'a ve çeşitli Soft-Skill eğitimlerinde emeği geçen herkese teşekkür ediyorum.
