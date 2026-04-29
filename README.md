## Hocanın Yönergesi

Kütüphane Veritabanı Yönetim Sistemi

Bütün kodların Oracle veritabanında çalıştırılması şarttır.

1. Projenizin bir E-R diyagramını çiziniz (en az 12 tablo bulunmalıdır). Microsoft Visio veya benzeri bir yazılım aracı kullanınız.
2. Projenizin tablo oluşturma kodlarını veriniz.
3. Projenizin indekslerini(birincil, yabancı veya bileşik anahtarlar) oluşturan kodları geliştiriniz.
4. Projenizin veri girişini bir PL/SQL paketten çağrılabilen bir kod aracılığı(prosedür veya fonksiyon) ile gerçekleştiriniz.
5. Projenizin veri güncellemesini bir PL/SQL paketten çağrılabilen bir kod aracılığı(prosedür veya fonksiyon) ile gerçekleştiriniz.
6. Projenizin veri silme işlemini bir PL/SQL paketten çağrılabilen bir kod aracılığı(prosedür veya fonksiyon) ile gerçekleştiriniz.
7. PL/SQL tetik(trigger) yardımı ile bir tanım tablosuna veri girişi yapılırken, hareket tablosuna da veri girişini sağlayınız.
8. Rapor alabilmek için PL/SQL yardımı ile bir çok sorgu kod parçacığı yazınız. Select deyimlerinin Where kriterine dinamik olarak kısıt yollayınız.
9. Projenizin E-R diyagramındaki veri tabanınızın 3. normal formda olduğunuz gösteriniz.
10. PL/SQL paketten çağrılabilen prosedür veya fonksiyon aracılığı ile tablolarda tekrar eden kayıtları siliniz.

Sunumlarınızı grup olarak son dört hafta içerisinde yapabileceksiniz.
Tüm kodları, çizimleri ve kodların Oracle'da çalıştırılma ekran çıktılarını tek bir PDF dosya içerisinde düzenleyip, 4 Mayıs 2025 23:59'a yükleyiniz. Sunumlar online olarak 4 Mayıs ve 11 Mayıs 2026'da ders saatinde gerçekleştirilecektir.

## Görev Dağılımı

| Kişi | Sorumluluk |
| --- | --- |
| Kerem | Veritabanı tasarımı, tablo ilişkilerinin belirlenmesi, E-R diyagramlarının hazırlanması ve 3. normal form açıklamaları |
| Ahmed | Oracle tablo oluşturma kodları, primary key, foreign key, unique key, check constraint ve indeks kodları |
| Salih | PL/SQL paketleri, prosedür/fonksiyonlar, veri ekleme, güncelleme, silme, tekrar eden kayıtları temizleme ve trigger işlemleri |
| Ahmet | Proje raporu, Oracle çalışma ekran çıktılarının düzenlenmesi, rapor sorgularının belgelenmesi ve final PDF dosyasının hazırlanması |

## Klasör Yapısı

| Klasör | İşlevi |
| --- | --- |
| `docs/` | E-R diyagramı, 3NF açıklaması, tablo/ilişki notları ve final rapor taslağı burada tutulur. Kerem'in tasarım çıktıları ve Ahmet'in rapor dokümanları bu klasörde toplanır. |
| `sql/` | Oracle üzerinde çalıştırılacak SQL ve PL/SQL dosyaları burada tutulur. Tablo oluşturma, constraint/index kodları, package, procedure, function, trigger ve rapor sorguları bu klasörde yer alır. |
| `screenshots/` | Kodların Oracle'da çalıştığını gösteren ekran görüntüleri burada saklanır. Bu görseller final PDF raporuna eklenecektir. |

## Çalışma Sırası

1. Kerem, en az 12 tablo içeren veritabanı tasarımını ve E-R diyagramını hazırlar.
2. Ahmed, tasarıma göre tablo oluşturma ve anahtar/indeks SQL kodlarını yazar.
3. Salih, veri ekleme, güncelleme, silme, trigger ve tekrar eden kayıt temizleme işlemleri için PL/SQL paketlerini geliştirir.
4. Ahmet, SQL/PLSQL çıktılarının ekran görüntülerini ve açıklamalarını rapora ekler.
5. Grup birlikte Oracle üzerinde tüm kodları çalıştırıp sonuçları kontrol eder.
6. Son aşamada tüm kodlar, diyagramlar, açıklamalar ve ekran görüntüleri tek PDF dosyasında birleştirilir.
