# Üniversite Kariyer ve Staj Portalı

Üniversite öğrencilerinin staj ve iş ilanlarını takip edebildiği, ilanlara başvurabildiği ve şirketlerin/yönetimin aday başvurularını görüntüleyip yönetebildiği web tabanlı kariyer portalı uygulamasıdır.

## Özellikler
- **İlan Listeleme ve Filtreleme:** Aktif staj ve iş ilanlarını departman, konum, çalışma türü (uzaktan / hibrit / ofisten) ve son başvuru tarihine göre filtreleme.
- **Öğrenci Başvuru Modülü:** Öğrencilerin profil bilgilerini girerek seçili ilanlara hızlıca başvuru yapması ve başvuru durumlarını (`Alındı`, `İnceleniyor`, `Mülakat`, `Sonuçlandı`) takip etmesi.
- **Yönetim / Firma Paneli:** Yeni ilan oluşturma, mevcut ilanları düzenleme veya pasife alma ve gelen başvuruları listeleme.
- **Veritabanı Destekli Yapı:** İlanlar, öğrenciler ve başvurular arasındaki ilişkisel veri yönetimi.

## Kullanılan Teknolojiler
- **Backend / Sunucu:** Java (JSP / JDBC) *(veya kullandığın sürüme göre PHP / C#)*
- **Veritabanı:** PostgreSQL (pgAdmin 4) / MSSQL / MySQL
- **Arayüz:** HTML5, CSS3, JavaScript (ES6)

## Klasör Yapısı
```text
uni-kariyer-portali/
├── sql/
│   └── schema.sql        # Veritabanı tabloları (ilanlar, öğrenciler, başvurular)
├── css/
│   └── style.css         # Sayfa düzeni ve arayüz stilleri
├── js/
│   └── app.js            # Filtreleme, form doğrulama ve etkileşimler
├── index.jsp / .html     # Ana sayfa ve aktif ilan listesi
└── README.md             # Proje dokümantasyonu
