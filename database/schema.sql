CREATE TABLE ogrenciler (
    ogrenci_id SERIAL PRIMARY KEY,
    ogrenci_no VARCHAR(20) UNIQUE NOT NULL,
    ad_soyad VARCHAR(100) NOT NULL,
    bolum VARCHAR(100) NOT NULL,
    gano NUMERIC(3,2),
    eposta VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE staj_ilanlari (
    ilan_id SERIAL PRIMARY KEY,
    sirket_adi VARCHAR(150) NOT NULL,
    pozisyon VARCHAR(100) NOT NULL,
    sehir VARCHAR(50) NOT NULL,
    kontenjan INT DEFAULT 1,
    son_basvuru_tarihi DATE NOT NULL,
    aktif_mi BOOLEAN DEFAULT TRUE
);

CREATE TABLE basvurular (
    basvuru_id SERIAL PRIMARY KEY,
    ogrenci_id INT REFERENCES ogrenciler(ogrenci_id) ON DELETE CASCADE,
    ilan_id INT REFERENCES staj_ilanlari(ilan_id) ON DELETE CASCADE,
    basvuru_tarihi TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    durum VARCHAR(30) DEFAULT 'İnceleniyor', -- İnceleniyor, Mülakat, Onaylandı, Reddedildi
    UNIQUE(ogrenci_id, ilan_id)
);

INSERT INTO ogrenciler (ogrenci_no, ad_soyad, bolum, gano, eposta) VALUES
('241101045', 'Elif Polat', 'Bilgisayar Programcılığı', 3.45, 'elif.polat@ogrenci.edu.tr'),
('241101088', 'Mert Demir', 'Bilgisayar Programcılığı', 3.12, 'mert.demir@ogrenci.edu.tr');

INSERT INTO staj_ilanlari (sirket_adi, pozisyon, sehir, kontenjan, son_basvuru_tarihi) VALUES
('Aselsan A.Ş.', 'Yazılım Geliştirme Stajyeri', 'Ankara', 5, '2027-05-15'),
('Havelsan A.Ş.', 'Backend & Veritabanı Stajyeri', 'Ankara', 3, '2027-05-20');
