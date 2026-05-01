-- Kutuphane Veritabani Yonetim Sistemi
-- Tanitim tablosuna veri eklenirken hareket tablosuna otomatik kayit atan trigger

CREATE OR REPLACE TRIGGER trg_book_copy_added
AFTER INSERT ON book_copies
FOR EACH ROW
BEGIN
    INSERT INTO copy_movements (
        movement_id,
        copy_id,
        staff_id,
        movement_type,
        old_status,
        new_status,
        movement_date,
        description
    ) VALUES (
        seq_copy_movements.NEXTVAL,
        :NEW.copy_id,
        :NEW.added_by_staff_id,
        'ADDED',
        NULL,
        :NEW.status,
        SYSDATE,
        'Yeni kitap kopyasi sisteme eklendi'
    );
END;
/

