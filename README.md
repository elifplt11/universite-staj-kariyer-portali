# Üniversite Staj ve Kariyer Portalı

Üniversite öğrencilerinin güncel staj ilanlarını görüntüleyip başvuru yapabildiği, **Java (Servlet / JSP)** ve **DAO (Data Access Object)** tasarım deseni kullanılarak geliştirilmiş web tabanlı kariyer portalı uygulamasıdır[cite: 44].

## Özellikler
- **Staj İlanı Listeleme:** Veritabanında kayıtlı aktif staj ilanlarını `web/ilanlar.jsp` üzerinden dinamik olarak görüntüleme[cite: 44].
- **Başvuru Yönetimi:** Öğrenci başvurularının `BasvuruServlet.java` aracılığıyla alınması ve işlenmesi[cite: 44].
- **Katmanlı Veri Erişimi (MVC & DAO):** Model (`StajIlani`), veri erişim (`StajDao`, `DatabaseConnection`), kontrolcü (`BasvuruServlet`) ve görünüm (`ilanlar.jsp`) katmanlarının ayrılması[cite: 44].
- **Merkezi Veritabanı Bağlantısı:** JDBC bağlantı yönetiminin `DatabaseConnection.java` sınıfında toplanması[cite: 44].

## Kullanılan Teknolojiler
- **Backend:** Java (Servlet, JSP, JDBC)
- **Mimari:** MVC & DAO (Data Access Object)[cite: 44]
- **Sunucu:** Apache Tomcat
- **Veritabanı:** İlişkisel Veritabanı (PostgreSQL / SQL)
- **Arayüz:** JSP, HTML5, CSS3[cite: 44]

## Klasör Yapısı
```text
universite-staj-kariyer-portali/
├── database/                        # Veritabanı şema ve SQL betikleri
├── src/
│   ├── controller/
│   │   └── BasvuruServlet.java      # İstekleri karşılayan ve yönlendiren Servlet
│   ├── dao/
│   │   ├── DatabaseConnection.java  # JDBC veritabanı bağlantı sınıfı
│   │   └── StajDao.java             # İlan ve başvuru CRUD işlemleri
│   └── model/
│       └── StajIlani.java           # Staj ilanı nesne modeli (POJO)
├── web/
│   └── ilanlar.jsp                  # Staj ilanlarının listelendiği arayüz
└── README.md                        # Proje dokümantasyonu
```[cite: 44]

## Uygulama Nasıl Çalışır?
1. **Veri Modeli (`StajIlani.java`):** Her bir staj ilanına ait bilgiler (ilan başlığı, şirket, açıklama, tarih vb.) bu model sınıfı ile nesne haline getirilir[cite: 44].
2. **Veritabanı Bağlantısı (`DatabaseConnection.java`):** Uygulama, `DatabaseConnection` sınıfı üzerinden JDBC ile veritabanına bağlanır[cite: 44].
3. **Veri İşlemleri (`StajDao.java`):** İlanları çekme ve başvuru kayıtlarını veritabanına yazma sorguları bu sınıfta yürütülür[cite: 44].
4. **Kontrolcü (`BasvuruServlet.java`):** Kullanıcı `web/ilanlar.jsp` sayfasından bir başvuru gönderdiğinde veya ilanları talep ettiğinde istek bu Servlet tarafından karşılanır, `StajDao` üzerinden işlem yapılır ve sonuç arayüze döndürülür[cite: 44].

## Kurulum ve Çalıştırma
1. Repoyu bilgisayarınıza indirin:
   ```bash
   git clone [https://github.com/elifplt11/universite-staj-kariyer-portali.git](https://github.com/elifplt11/universite-staj-kariyer-portali.git)
   ```[cite: 44]
2. `database/` klasörü içindeki SQL dosyasını kullandığınız veritabanı aracında (ör. pgAdmin 4) çalıştırarak tabloları oluşturun[cite: 44].
3. `src/dao/DatabaseConnection.java` dosyasındaki veritabanı URL, kullanıcı adı ve şifre bilgilerini kendi ortamınıza göre güncelleyin[cite: 44].
4. Kullanılan veritabanının JDBC sürücüsünü (`.jar`) projenin kütüphanelerine (`WEB-INF/lib`) ekleyin.
5. Projeyi Eclipse (Dynamic Web Project) ile açıp **Apache Tomcat** sunucusu üzerinde çalıştırın ve tarayıcıdan `ilanlar.jsp` sayfasına gidin[cite: 44].
