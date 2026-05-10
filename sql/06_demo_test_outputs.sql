-- Kutuphane Veritabani Yonetim Sistemi
-- Demo/test ciktilari icin ornek calistirma dosyasi.
-- Bu dosya ana kurulum dosyasina bagli degildir; SQL Developer'da F5 ile ayri calistirilir.

SET SERVEROUTPUT ON
SET LINESIZE 220
SET PAGESIZE 100
SET WRAP OFF

COLUMN TABLE_NAME FORMAT A18
COLUMN RECORD_COUNT FORMAT 9999
COLUMN OBJECT_NAME FORMAT A24
COLUMN OBJECT_TYPE FORMAT A14
COLUMN STATUS FORMAT A10
COLUMN MEMBER_NAME FORMAT A22
COLUMN TITLE FORMAT A28
COLUMN PUBLISHER_NAME FORMAT A20
COLUMN CATEGORY_NAME FORMAT A16
COLUMN FINE_REASON FORMAT A20
COLUMN DESCRIPTION FORMAT A35

PROMPT
PROMPT 1) Proje tablolarinin olustugunu kontrol et

SELECT table_name
FROM user_tables
WHERE table_name IN (
    'MEMBERS', 'STAFF', 'AUTHORS', 'PUBLISHERS', 'CATEGORIES',
    'BOOKS', 'BOOK_AUTHORS', 'BOOK_COPIES', 'COPY_MOVEMENTS',
    'LOANS', 'RESERVATIONS', 'FINES', 'PAYMENTS'
)
ORDER BY table_name;

PROMPT
PROMPT 2) Package ve trigger VALID durumunu kontrol et

SELECT object_name, object_type, status
FROM user_objects
WHERE object_name IN ('PKG_LIBRARY', 'TRG_BOOK_COPY_ADDED')
ORDER BY object_type, object_name;

PROMPT
PROMPT 3) PL/SQL paket uzerinden ornek veri ekle, guncelle ve trigger calistir

DECLARE
    v_suffix         VARCHAR2(30) := TO_CHAR(SYSTIMESTAMP, 'YYYYMMDDHH24MISSFF3');
    v_member_id      NUMBER;
    v_staff_id       NUMBER;
    v_author_id      NUMBER;
    v_publisher_id   NUMBER;
    v_category_id    NUMBER;
    v_book_id        NUMBER;
    v_copy_id        NUMBER;
    v_loan_id        NUMBER;
    v_reservation_id NUMBER;
    v_fine_id        NUMBER;
    v_payment_id     NUMBER;
BEGIN
    pkg_library.add_member(
        'Elif',
        'Yilmaz',
        'elif.yilmaz.' || v_suffix || '@kutuphane.local',
        '05321234567',
        'Kadikoy, Istanbul',
        v_member_id
    );

    pkg_library.add_staff(
        'Murat',
        'Kaya',
        'murat.kaya.' || v_suffix || '@kutuphane.local',
        'Kutuphane Gorevlisi',
        '05337654321',
        v_staff_id
    );

    pkg_library.add_author(
        'Sabahattin',
        'Ali',
        DATE '1907-02-25',
        'Turk',
        v_author_id
    );

    pkg_library.add_publisher(
        'Istanbul Kultur Yayinlari ' || v_suffix,
        'iletisim.' || v_suffix || '@iky.local',
        '02124567890',
        'Beyoglu, Istanbul',
        v_publisher_id
    );

    pkg_library.add_category(
        'Turk Edebiyati ' || v_suffix,
        'Roman, oyku ve modern Turk edebiyati eserleri',
        v_category_id
    );

    pkg_library.add_book(
        SUBSTR('978975' || v_suffix, 1, 20),
        'Kurk Mantolu Madonna ' || SUBSTR(v_suffix, -4),
        v_publisher_id,
        v_category_id,
        1943,
        'Turkce',
        160,
        v_book_id
    );

    pkg_library.add_book_author(v_book_id, v_author_id);

    pkg_library.add_book_copy(
        v_book_id,
        v_staff_id,
        'IST-KUT-' || SUBSTR(v_suffix, -8),
        'A-03-12',
        v_copy_id
    );

    pkg_library.add_loan(
        v_copy_id,
        v_member_id,
        v_staff_id,
        SYSDATE + 14,
        v_loan_id
    );

    pkg_library.add_reservation(
        v_book_id,
        v_member_id,
        SYSDATE + 7,
        v_reservation_id
    );

    pkg_library.add_fine(
        v_loan_id,
        25,
        'Iade tarihi gecikme cezasi',
        v_fine_id
    );

    pkg_library.add_payment(
        v_fine_id,
        v_staff_id,
        10,
        'CASH',
        v_payment_id
    );

    pkg_library.update_member_status(v_member_id, 'SUSPENDED');
    pkg_library.update_fine_status(v_fine_id, 'PARTIAL');

    pkg_library.delete_reservation(v_reservation_id);

    DBMS_OUTPUT.PUT_LINE('Ornek uye_id        = ' || v_member_id);
    DBMS_OUTPUT.PUT_LINE('Ornek personel_id   = ' || v_staff_id);
    DBMS_OUTPUT.PUT_LINE('Ornek kitap_id      = ' || v_book_id);
    DBMS_OUTPUT.PUT_LINE('Ornek kopya_id      = ' || v_copy_id);
    DBMS_OUTPUT.PUT_LINE('Ornek odunc_id      = ' || v_loan_id);
    DBMS_OUTPUT.PUT_LINE('Ornek ceza_id       = ' || v_fine_id);

    COMMIT;
END;
/

PROMPT
PROMPT 4) Ornek kayit sayilarini kontrol et

SELECT 'MEMBERS' AS table_name, COUNT(*) AS record_count FROM members
UNION ALL
SELECT 'STAFF', COUNT(*) FROM staff
UNION ALL
SELECT 'BOOKS', COUNT(*) FROM books
UNION ALL
SELECT 'BOOK_COPIES', COUNT(*) FROM book_copies
UNION ALL
SELECT 'LOANS', COUNT(*) FROM loans
UNION ALL
SELECT 'FINES', COUNT(*) FROM fines;

PROMPT
PROMPT 5) Trigger sonucu: book_copies eklenince copy_movements tablosuna kayit dusmeli

SELECT movement_id, copy_id, staff_id, movement_type, old_status, new_status, description
FROM copy_movements
ORDER BY movement_id DESC
FETCH FIRST 10 ROWS ONLY;

PROMPT
PROMPT 6) Fonksiyon ciktilari

SELECT m.member_id,
       m.first_name || ' ' || m.last_name AS member_name,
       pkg_library.get_member_active_loan_count(m.member_id) AS active_loan_count,
       pkg_library.get_total_unpaid_fine(m.member_id) AS unpaid_fine_total
FROM members m
WHERE m.email LIKE 'elif.yilmaz.%@kutuphane.local'
ORDER BY m.member_id DESC
FETCH FIRST 5 ROWS ONLY;

PROMPT
PROMPT 7) Dinamik filtreli rapor: kitap raporu

VARIABLE rc REFCURSOR;

BEGIN
    pkg_library.report_books(NULL, 'Kurk Mantolu Madonna', :rc);
END;
/

PRINT rc;

PROMPT
PROMPT 8) Dinamik filtreli rapor: odunc raporu

VARIABLE rc REFCURSOR;

BEGIN
    pkg_library.report_loans('BORROWED', NULL, :rc);
END;
/

PRINT rc;

PROMPT
PROMPT 9) Dinamik filtreli rapor: ceza raporu

VARIABLE rc REFCURSOR;

BEGIN
    pkg_library.report_fines('PARTIAL', :rc);
END;
/

PRINT rc;

PROMPT
PROMPT 10) Genel tekrar eden kayit temizleme testi

DECLARE
    v_author_id NUMBER;
BEGIN
    pkg_library.add_author('Yasar', 'Kemal', DATE '1923-10-06', 'Turk', v_author_id);
    pkg_library.add_author('Yasar', 'Kemal', DATE '1923-10-06', 'Turk', v_author_id);
    pkg_library.add_author('Yasar', 'Kemal', DATE '1923-10-06', 'Turk', v_author_id);
    COMMIT;
END;
/

PROMPT Tekrar eden kayitlar temizlenmeden once:

SELECT first_name, last_name, birth_date, nationality, COUNT(*) AS duplicate_count
FROM authors
GROUP BY first_name, last_name, birth_date, nationality
HAVING COUNT(*) > 1;

BEGIN
    pkg_library.delete_duplicate_records(
        'authors',
        'first_name, last_name, birth_date, nationality'
    );
    COMMIT;
END;
/

PROMPT Tekrar eden kayitlar temizlendikten sonra:

SELECT first_name, last_name, birth_date, nationality, COUNT(*) AS duplicate_count
FROM authors
GROUP BY first_name, last_name, birth_date, nationality
HAVING COUNT(*) > 1;
