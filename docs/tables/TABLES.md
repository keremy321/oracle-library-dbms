## Tablo Tasarımı

Bu tasarımda Kütüphane Veritabanı Yönetim Sistemi için 13 tablo bulunmaktadır.

## 1. MEMBERS

| Column            | Type            | Key    | Description                  |
| ----------------- | --------------- | ------ | ---------------------------- |
| `member_id`       | `NUMBER`        | PK     | Üye ID                       |
| `first_name`      | `VARCHAR2(50)`  |        | Üye adı                      |
| `last_name`       | `VARCHAR2(50)`  |        | Üye soyadı                   |
| `email`           | `VARCHAR2(100)` | UNIQUE | E-posta                      |
| `phone`           | `VARCHAR2(20)`  |        | Telefon                      |
| `address`         | `VARCHAR2(255)` |        | Adres                        |
| `membership_date` | `DATE`          |        | Üyelik tarihi                |
| `status`          | `VARCHAR2(20)`  |        | ACTIVE, SUSPENDED, CANCELLED |

## 2. STAFF

| Column       | Type            | Key    | Description      |
| ------------ | --------------- | ------ | ---------------- |
| `staff_id`   | `NUMBER`        | PK     | Personel ID      |
| `first_name` | `VARCHAR2(50)`  |        | Personel adı     |
| `last_name`  | `VARCHAR2(50)`  |        | Personel soyadı  |
| `email`      | `VARCHAR2(100)` | UNIQUE | E-posta          |
| `phone`      | `VARCHAR2(20)`  |        | Telefon          |
| `position`   | `VARCHAR2(50)`  |        | Görev            |
| `hire_date`  | `DATE`          |        | İşe giriş tarihi |

## 3. AUTHORS

| Column        | Type           | Key | Description  |
| ------------- | -------------- | --- | ------------ |
| `author_id`   | `NUMBER`       | PK  | Yazar ID     |
| `first_name`  | `VARCHAR2(50)` |     | Yazar adı    |
| `last_name`   | `VARCHAR2(50)` |     | Yazar soyadı |
| `birth_date`  | `DATE`         |     | Doğum tarihi |
| `nationality` | `VARCHAR2(50)` |     | Uyruk        |

## 4. PUBLISHERS

| Column           | Type            | Key    | Description |
| ---------------- | --------------- | ------ | ----------- |
| `publisher_id`   | `NUMBER`        | PK     | Yayıncı ID  |
| `publisher_name` | `VARCHAR2(100)` | UNIQUE | Yayıncı adı |
| `email`          | `VARCHAR2(100)` |        | E-posta     |
| `phone`          | `VARCHAR2(20)`  |        | Telefon     |
| `address`        | `VARCHAR2(255)` |        | Adres       |


## 5. CATEGORIES

| Column          | Type            | Key    | Description  |
| --------------- | --------------- | ------ | ------------ |
| `category_id`   | `NUMBER`        | PK     | Kategori ID  |
| `category_name` | `VARCHAR2(100)` | UNIQUE | Kategori adı |
| `description`   | `VARCHAR2(255)` |        | Açıklama     |

## 6. BOOKS

| Column             | Type            | Key    | Description  |
| ------------------ | --------------- | ------ | ------------ |
| `book_id`          | `NUMBER`        | PK     | Kitap ID     |
| `isbn`             | `VARCHAR2(20)`  | UNIQUE | ISBN         |
| `title`            | `VARCHAR2(150)` |        | Kitap adı    |
| `publisher_id`     | `NUMBER`        | FK     | Yayıncı      |
| `category_id`      | `NUMBER`        | FK     | Kategori     |
| `publication_year` | `NUMBER(4)`     |        | Yayın yılı   |
| `language`         | `VARCHAR2(30)`  |        | Dil          |
| `page_count`       | `NUMBER`        |        | Sayfa sayısı |

BOOKS.publisher_id -> PUBLISHERS.publisher_id
BOOKS.category_id  -> CATEGORIES.category_id

## 7. BOOK_AUTHORS

| Column      | Type     | Key    | Description |
| ----------- | -------- | ------ | ----------- |
| `book_id`   | `NUMBER` | PK, FK | Kitap ID    |
| `author_id` | `NUMBER` | PK, FK | Yazar ID    |

Composite Primary Key: (book_id, author_id)

BOOK_AUTHORS.book_id   -> BOOKS.book_id
BOOK_AUTHORS.author_id -> AUTHORS.author_id

## 8. BOOK_COPIES

| Column              | Type           | Key    | Description                      |
| ------------------- | -------------- | ------ | -------------------------------- |
| `copy_id`           | `NUMBER`       | PK     | Kopya ID                         |
| `book_id`           | `NUMBER`       | FK     | Kitap ID                         |
| `added_by_staff_id` | `NUMBER`       | FK     | Kopyayı sisteme ekleyen personel |
| `barcode`           | `VARCHAR2(50)` | UNIQUE | Barkod                           |
| `shelf_location`    | `VARCHAR2(50)` |        | Raf konumu                       |
| `status`            | `VARCHAR2(20)` |        | AVAILABLE, LOANED, LOST, DAMAGED |
| `added_date`        | `DATE`         |        | Eklenme tarihi                   |

BOOK_COPIES.book_id           -> BOOKS.book_id
BOOK_COPIES.added_by_staff_id -> STAFF.staff_id

## 9. COPY_MOVEMENTS

| Column        | Type            | Key | Description                                      |
| ------------- | --------------- | --- | ------------------------------------------------ |
| `movement_id` | `NUMBER`        | PK  | Hareket ID                                       |
| `copy_id`     | `NUMBER`        | FK  | İşlem yapılan kitap kopyası                      |
| `staff_id`    | `NUMBER`        | FK  | İşlemi yapan personel                            |
| `movement_type` | `VARCHAR2(30)` |     | ADDED, STATUS_CHANGED, LOST, DAMAGED, REMOVED    |
| `old_status`  | `VARCHAR2(20)`  |     | Önceki kopya durumu                              |
| `new_status`  | `VARCHAR2(20)`  |     | Yeni kopya durumu                                |
| `movement_date` | `DATE`        |     | Hareket tarihi                                   |
| `description` | `VARCHAR2(255)` |     | Hareket açıklaması                               |

COPY_MOVEMENTS.copy_id  -> BOOK_COPIES.copy_id
COPY_MOVEMENTS.staff_id -> STAFF.staff_id

## 10. LOANS

| Column        | Type           | Key | Description                 |
| ------------- | -------------- | --- | --------------------------- |
| `loan_id`     | `NUMBER`       | PK  | Ödünç işlem ID              |
| `copy_id`     | `NUMBER`       | FK  | Ödünç verilen kitap kopyası |
| `member_id`   | `NUMBER`       | FK  | Üye                         |
| `staff_id`    | `NUMBER`       | FK  | İşlemi yapan personel       |
| `loan_date`   | `DATE`         |     | Ödünç alma tarihi           |
| `due_date`    | `DATE`         |     | Son teslim tarihi           |
| `return_date` | `DATE`         |     | Teslim tarihi               |
| `status`      | `VARCHAR2(20)` |     | BORROWED, RETURNED, OVERDUE |

LOANS.copy_id   -> BOOK_COPIES.copy_id
LOANS.member_id -> MEMBERS.member_id
LOANS.staff_id  -> STAFF.staff_id

## 11. RESERVATIONS

| Column             | Type           | Key | Description                           |
| ------------------ | -------------- | --- | ------------------------------------- |
| `reservation_id`   | `NUMBER`       | PK  | Rezervasyon ID                        |
| `book_id`          | `NUMBER`       | FK  | Rezerve edilen kitap                  |
| `member_id`        | `NUMBER`       | FK  | Rezervasyon yapan üye                 |
| `reservation_date` | `DATE`         |     | Rezervasyon tarihi                    |
| `expiry_date`      | `DATE`         |     | Rezervasyon bitiş tarihi              |
| `status`           | `VARCHAR2(20)` |     | ACTIVE, COMPLETED, CANCELLED, EXPIRED |

RESERVATIONS.book_id   -> BOOKS.book_id
RESERVATIONS.member_id -> MEMBERS.member_id

## 12. FINES

| Column        | Type            | Key | Description              |
| ------------- | --------------- | --- | ------------------------ |
| `fine_id`     | `NUMBER`        | PK  | Ceza ID                  |
| `loan_id`     | `NUMBER`        | FK  | İlgili ödünç alma işlemi |
| `fine_amount` | `NUMBER(8,2)`   |     | Ceza tutarı              |
| `fine_reason` | `VARCHAR2(100)` |     | Gecikme, hasar, kayıp    |
| `fine_date`   | `DATE`          |     | Ceza tarihi              |
| `status`      | `VARCHAR2(20)`  |     | UNPAID, PARTIAL, PAID    |

FINES.loan_id -> LOANS.loan_id

## 13. PAYMENTS

| Column           | Type           | Key | Description           |
| ---------------- | -------------- | --- | --------------------- |
| `payment_id`     | `NUMBER`       | PK  | Ödeme ID              |
| `fine_id`        | `NUMBER`       | FK  | Ödenen ceza           |
| `staff_id`       | `NUMBER`       | FK  | Ödemeyi alan personel |
| `payment_amount` | `NUMBER(8,2)`  |     | Ödeme tutarı          |
| `payment_date`   | `DATE`         |     | Ödeme tarihi          |
| `payment_method` | `VARCHAR2(30)` |     | CASH, CARD, ONLINE    |

PAYMENTS.fine_id  -> FINES.fine_id
PAYMENTS.staff_id -> STAFF.staff_id

## Relationship Summary

PUBLISHERS 1 --- N BOOKS
CATEGORIES 1 --- N BOOKS

BOOKS N --- N AUTHORS
BOOKS 1 --- N BOOK_COPIES
STAFF 1 --- N BOOK_COPIES

BOOK_COPIES 1 --- N COPY_MOVEMENTS
STAFF 1 --- N COPY_MOVEMENTS

MEMBERS 1 --- N LOANS
STAFF 1 --- N LOANS
BOOK_COPIES 1 --- N LOANS

MEMBERS 1 --- N RESERVATIONS
BOOKS 1 --- N RESERVATIONS

LOANS 1 --- N FINES

FINES 1 --- N PAYMENTS
STAFF 1 --- N PAYMENTS

## 3NF

Bu tasarım 3. Normal Form için uygundur çünkü:
1. Her tabloda tekil bir primary key vardır.
2. Tekrarlı veriler ayrı tablolara ayrılmıştır.
3. Yazarlar kitap tablosunda tekrar tekrar tutulmaz, AUTHORS tablosunda tutulur.
4. Kitap-yazar çoktan çoğa ilişkisi BOOK_AUTHORS ara tablosu ile çözülür.
5. Yayıncı ve kategori bilgileri BOOKS içinde metin olarak tekrar etmez, ayrı tablolarda tutulur.
6. Fiziksel kitap kopyaları BOOK_COPIES tablosunda tutulur.
7. Kopya hareketleri COPY_MOVEMENTS tablosunda tutulur ve trigger senaryosu için kullanılabilir.
8. Ödünç işlemleri, cezalar ve ödemeler ayrı hareket tabloları olarak modellenmiştir.
9. FINES ve PAYMENTS tablolarında üye bilgisi tekrar tutulmaz; ilgili üye LOANS üzerinden bulunur.
10. Anahtar olmayan alanlar başka anahtar olmayan alanlara bağımlı değildir.
