# Akıllı Sistem Log ve Anomali Analiz Motoru

> Sunucu, ağ ve uygulama katmanlarından üretilen ham log kayıtlarını otomatik olarak ayrıştıran (parse), zaman serisi ve istatistiksel eşik değerleri üzerinden olağandışı trafik artışlarını, yetkisiz erişim (brute-force) denemelerini ve kritik sistem hatalarını tespit eden Python tabanlı güvenlik ve izleme aracı.

---

## Temel Yetenekler

| Özellik | Açıklama |
| :--- | :--- |
| **Otomatik Log Ayrıştırma (Parsing)** | Regex tabanlı yapı ile ham log satırlarından IP adresi, zaman damgası, HTTP durum kodu ve endpoint bilgilerini yapılandırılmış veriye dönüştürür. |
| **Anomali ve Tehdit Tespiti** | Kısa zaman aralığında tekrarlanan başarısız giriş denemelerini (`401` / `403`) ve **Z-Score** istatistiksel yöntemiyle ani istek sıçramalarını yakalar. |
| **Otomatik Raporlama** | Tespit edilen kritik olayları, hata dağılımını ve şüpheli IP adreslerini yapılandırılmış **JSON** ve özet rapor formatında dışa aktarır. |

---

## Kullanılan Teknolojiler
- **Dil:** Python 3.10+
- **Kütüphaneler:** Pandas, NumPy, Regular Expressions (`re`), JSON
- **Mimari:** Modüler Veri İşleme Hattı (`Parser -> Analyzer -> Reporter`)

---

## Mimari ve Dosya Düzeni
```text
akilli-log-anomali-analiz-motoru/
├── parser/
│   └── log_parser.py       # Regex ile ham log satırlarını ayrıştıran modül
├── analyzer/
│   └── anomaly_detector.py # Z-Score trafik analizi ve 401/403 brute-force tespiti
├── reporter/
│   └── report_generator.py # Bulguları JSON ve özet rapor olarak dışa aktaran modül
├── logs/
│   └── sample.log          # Test için örnek sunucu/uygulama log dosyası
├── main.py                 # Veri işleme hattını uçtan uca başlatan ana dosya
├── requirements.txt        # Gerekli Python kütüphaneleri
└── README.md               # Proje dokümantasyonu
