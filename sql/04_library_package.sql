-- Kutuphane Veritabani Yonetim Sistemi
-- Veri ekleme, guncelleme, silme, raporlama ve tekrar eden kayit temizleme paketi

CREATE OR REPLACE PACKAGE pkg_library AS
    PROCEDURE add_member(
        p_first_name IN members.first_name%TYPE,
        p_last_name  IN members.last_name%TYPE,
        p_email      IN members.email%TYPE,
        p_phone      IN members.phone%TYPE,
        p_address    IN members.address%TYPE,
        p_member_id  OUT members.member_id%TYPE
    );

    PROCEDURE add_staff(
        p_first_name IN staff.first_name%TYPE,
        p_last_name  IN staff.last_name%TYPE,
        p_email      IN staff.email%TYPE,
        p_position   IN staff.position%TYPE,
        p_phone      IN staff.phone%TYPE,
        p_staff_id   OUT staff.staff_id%TYPE
    );

    PROCEDURE add_author(
        p_first_name   IN authors.first_name%TYPE,
        p_last_name    IN authors.last_name%TYPE,
        p_birth_date   IN authors.birth_date%TYPE,
        p_nationality  IN authors.nationality%TYPE,
        p_author_id    OUT authors.author_id%TYPE
    );

    PROCEDURE add_publisher(
        p_publisher_name IN publishers.publisher_name%TYPE,
        p_email          IN publishers.email%TYPE,
        p_phone          IN publishers.phone%TYPE,
        p_address        IN publishers.address%TYPE,
        p_publisher_id   OUT publishers.publisher_id%TYPE
    );

    PROCEDURE add_category(
        p_category_name IN categories.category_name%TYPE,
        p_description   IN categories.description%TYPE,
        p_category_id   OUT categories.category_id%TYPE
    );

    PROCEDURE add_book(
        p_isbn             IN books.isbn%TYPE,
        p_title            IN books.title%TYPE,
        p_publisher_id     IN books.publisher_id%TYPE,
        p_category_id      IN books.category_id%TYPE,
        p_publication_year IN books.publication_year%TYPE,
        p_language         IN books.language%TYPE,
        p_page_count       IN books.page_count%TYPE,
        p_book_id          OUT books.book_id%TYPE
    );

    PROCEDURE add_book_author(
        p_book_id   IN book_authors.book_id%TYPE,
        p_author_id IN book_authors.author_id%TYPE
    );

    PROCEDURE add_book_copy(
        p_book_id           IN book_copies.book_id%TYPE,
        p_added_by_staff_id IN book_copies.added_by_staff_id%TYPE,
        p_barcode           IN book_copies.barcode%TYPE,
        p_shelf_location    IN book_copies.shelf_location%TYPE,
        p_copy_id           OUT book_copies.copy_id%TYPE
    );

    PROCEDURE add_loan(
        p_copy_id   IN loans.copy_id%TYPE,
        p_member_id IN loans.member_id%TYPE,
        p_staff_id  IN loans.staff_id%TYPE,
        p_due_date  IN loans.due_date%TYPE,
        p_loan_id   OUT loans.loan_id%TYPE
    );

    PROCEDURE add_reservation(
        p_book_id        IN reservations.book_id%TYPE,
        p_member_id      IN reservations.member_id%TYPE,
        p_expiry_date    IN reservations.expiry_date%TYPE,
        p_reservation_id OUT reservations.reservation_id%TYPE
    );

    PROCEDURE add_fine(
        p_loan_id     IN fines.loan_id%TYPE,
        p_fine_amount IN fines.fine_amount%TYPE,
        p_fine_reason IN fines.fine_reason%TYPE,
        p_fine_id     OUT fines.fine_id%TYPE
    );

    PROCEDURE add_payment(
        p_fine_id        IN payments.fine_id%TYPE,
        p_staff_id       IN payments.staff_id%TYPE,
        p_payment_amount IN payments.payment_amount%TYPE,
        p_payment_method IN payments.payment_method%TYPE,
        p_payment_id     OUT payments.payment_id%TYPE
    );

    PROCEDURE update_member_status(
        p_member_id IN members.member_id%TYPE,
        p_status    IN members.status%TYPE
    );

    PROCEDURE update_book(
        p_book_id          IN books.book_id%TYPE,
        p_title            IN books.title%TYPE,
        p_publisher_id     IN books.publisher_id%TYPE,
        p_category_id      IN books.category_id%TYPE,
        p_publication_year IN books.publication_year%TYPE,
        p_language         IN books.language%TYPE,
        p_page_count       IN books.page_count%TYPE
    );

    PROCEDURE update_book_copy_status(
        p_copy_id     IN book_copies.copy_id%TYPE,
        p_staff_id    IN staff.staff_id%TYPE,
        p_new_status  IN book_copies.status%TYPE,
        p_description IN copy_movements.description%TYPE
    );

    PROCEDURE return_loan(
        p_loan_id  IN loans.loan_id%TYPE,
        p_staff_id IN staff.staff_id%TYPE
    );

    PROCEDURE update_fine_status(
        p_fine_id IN fines.fine_id%TYPE,
        p_status  IN fines.status%TYPE
    );

    PROCEDURE delete_member(
        p_member_id IN members.member_id%TYPE
    );

    PROCEDURE delete_author(
        p_author_id IN authors.author_id%TYPE
    );

    PROCEDURE delete_reservation(
        p_reservation_id IN reservations.reservation_id%TYPE
    );

    PROCEDURE delete_book_author(
        p_book_id   IN book_authors.book_id%TYPE,
        p_author_id IN book_authors.author_id%TYPE
    );

    PROCEDURE delete_duplicate_records(
        p_table_name    IN VARCHAR2,
        p_group_columns IN VARCHAR2
    );

    PROCEDURE delete_common_duplicates;

    PROCEDURE delete_duplicate_authors;

    FUNCTION get_member_active_loan_count(
        p_member_id IN members.member_id%TYPE
    ) RETURN NUMBER;

    FUNCTION get_total_unpaid_fine(
        p_member_id IN members.member_id%TYPE
    ) RETURN NUMBER;

    PROCEDURE report_books(
        p_category_id IN books.category_id%TYPE,
        p_title       IN books.title%TYPE,
        p_result      OUT SYS_REFCURSOR
    );

    PROCEDURE report_loans(
        p_status    IN loans.status%TYPE,
        p_member_id IN loans.member_id%TYPE,
        p_result    OUT SYS_REFCURSOR
    );

    PROCEDURE report_fines(
        p_status IN fines.status%TYPE,
        p_result OUT SYS_REFCURSOR
    );
END pkg_library;
/

CREATE OR REPLACE PACKAGE BODY pkg_library AS
    PROCEDURE add_member(
        p_first_name IN members.first_name%TYPE,
        p_last_name  IN members.last_name%TYPE,
        p_email      IN members.email%TYPE,
        p_phone      IN members.phone%TYPE,
        p_address    IN members.address%TYPE,
        p_member_id  OUT members.member_id%TYPE
    ) AS
    BEGIN
        p_member_id := seq_members.NEXTVAL;

        INSERT INTO members (
            member_id, first_name, last_name, email, phone, address
        ) VALUES (
            p_member_id, p_first_name, p_last_name, p_email, p_phone, p_address
        );
    END add_member;

    PROCEDURE add_staff(
        p_first_name IN staff.first_name%TYPE,
        p_last_name  IN staff.last_name%TYPE,
        p_email      IN staff.email%TYPE,
        p_position   IN staff.position%TYPE,
        p_phone      IN staff.phone%TYPE,
        p_staff_id   OUT staff.staff_id%TYPE
    ) AS
    BEGIN
        p_staff_id := seq_staff.NEXTVAL;

        INSERT INTO staff (
            staff_id, first_name, last_name, email, phone, position
        ) VALUES (
            p_staff_id, p_first_name, p_last_name, p_email, p_phone, p_position
        );
    END add_staff;

    PROCEDURE add_author(
        p_first_name   IN authors.first_name%TYPE,
        p_last_name    IN authors.last_name%TYPE,
        p_birth_date   IN authors.birth_date%TYPE,
        p_nationality  IN authors.nationality%TYPE,
        p_author_id    OUT authors.author_id%TYPE
    ) AS
    BEGIN
        p_author_id := seq_authors.NEXTVAL;

        INSERT INTO authors (
            author_id, first_name, last_name, birth_date, nationality
        ) VALUES (
            p_author_id, p_first_name, p_last_name, p_birth_date, p_nationality
        );
    END add_author;

    PROCEDURE add_publisher(
        p_publisher_name IN publishers.publisher_name%TYPE,
        p_email          IN publishers.email%TYPE,
        p_phone          IN publishers.phone%TYPE,
        p_address        IN publishers.address%TYPE,
        p_publisher_id   OUT publishers.publisher_id%TYPE
    ) AS
    BEGIN
        p_publisher_id := seq_publishers.NEXTVAL;

        INSERT INTO publishers (
            publisher_id, publisher_name, email, phone, address
        ) VALUES (
            p_publisher_id, p_publisher_name, p_email, p_phone, p_address
        );
    END add_publisher;

    PROCEDURE add_category(
        p_category_name IN categories.category_name%TYPE,
        p_description   IN categories.description%TYPE,
        p_category_id   OUT categories.category_id%TYPE
    ) AS
    BEGIN
        p_category_id := seq_categories.NEXTVAL;

        INSERT INTO categories (
            category_id, category_name, description
        ) VALUES (
            p_category_id, p_category_name, p_description
        );
    END add_category;

    PROCEDURE add_book(
        p_isbn             IN books.isbn%TYPE,
        p_title            IN books.title%TYPE,
        p_publisher_id     IN books.publisher_id%TYPE,
        p_category_id      IN books.category_id%TYPE,
        p_publication_year IN books.publication_year%TYPE,
        p_language         IN books.language%TYPE,
        p_page_count       IN books.page_count%TYPE,
        p_book_id          OUT books.book_id%TYPE
    ) AS
    BEGIN
        p_book_id := seq_books.NEXTVAL;

        INSERT INTO books (
            book_id, isbn, title, publisher_id, category_id,
            publication_year, language, page_count
        ) VALUES (
            p_book_id, p_isbn, p_title, p_publisher_id, p_category_id,
            p_publication_year, p_language, p_page_count
        );
    END add_book;

    PROCEDURE add_book_author(
        p_book_id   IN book_authors.book_id%TYPE,
        p_author_id IN book_authors.author_id%TYPE
    ) AS
    BEGIN
        INSERT INTO book_authors (book_id, author_id)
        VALUES (p_book_id, p_author_id);
    END add_book_author;

    PROCEDURE add_book_copy(
        p_book_id           IN book_copies.book_id%TYPE,
        p_added_by_staff_id IN book_copies.added_by_staff_id%TYPE,
        p_barcode           IN book_copies.barcode%TYPE,
        p_shelf_location    IN book_copies.shelf_location%TYPE,
        p_copy_id           OUT book_copies.copy_id%TYPE
    ) AS
    BEGIN
        p_copy_id := seq_book_copies.NEXTVAL;

        INSERT INTO book_copies (
            copy_id, book_id, added_by_staff_id, barcode, shelf_location
        ) VALUES (
            p_copy_id, p_book_id, p_added_by_staff_id, p_barcode, p_shelf_location
        );
    END add_book_copy;

    PROCEDURE add_loan(
        p_copy_id   IN loans.copy_id%TYPE,
        p_member_id IN loans.member_id%TYPE,
        p_staff_id  IN loans.staff_id%TYPE,
        p_due_date  IN loans.due_date%TYPE,
        p_loan_id   OUT loans.loan_id%TYPE
    ) AS
    BEGIN
        p_loan_id := seq_loans.NEXTVAL;

        INSERT INTO loans (
            loan_id, copy_id, member_id, staff_id, due_date
        ) VALUES (
            p_loan_id, p_copy_id, p_member_id, p_staff_id, p_due_date
        );

        update_book_copy_status(
            p_copy_id,
            p_staff_id,
            'LOANED',
            'Kitap kopyasi odunc verildi'
        );
    END add_loan;

    PROCEDURE add_reservation(
        p_book_id        IN reservations.book_id%TYPE,
        p_member_id      IN reservations.member_id%TYPE,
        p_expiry_date    IN reservations.expiry_date%TYPE,
        p_reservation_id OUT reservations.reservation_id%TYPE
    ) AS
    BEGIN
        p_reservation_id := seq_reservations.NEXTVAL;

        INSERT INTO reservations (
            reservation_id, book_id, member_id, expiry_date
        ) VALUES (
            p_reservation_id, p_book_id, p_member_id, p_expiry_date
        );
    END add_reservation;

    PROCEDURE add_fine(
        p_loan_id     IN fines.loan_id%TYPE,
        p_fine_amount IN fines.fine_amount%TYPE,
        p_fine_reason IN fines.fine_reason%TYPE,
        p_fine_id     OUT fines.fine_id%TYPE
    ) AS
    BEGIN
        p_fine_id := seq_fines.NEXTVAL;

        INSERT INTO fines (
            fine_id, loan_id, fine_amount, fine_reason
        ) VALUES (
            p_fine_id, p_loan_id, p_fine_amount, p_fine_reason
        );
    END add_fine;

    PROCEDURE add_payment(
        p_fine_id        IN payments.fine_id%TYPE,
        p_staff_id       IN payments.staff_id%TYPE,
        p_payment_amount IN payments.payment_amount%TYPE,
        p_payment_method IN payments.payment_method%TYPE,
        p_payment_id     OUT payments.payment_id%TYPE
    ) AS
    BEGIN
        p_payment_id := seq_payments.NEXTVAL;

        INSERT INTO payments (
            payment_id, fine_id, staff_id, payment_amount, payment_method
        ) VALUES (
            p_payment_id, p_fine_id, p_staff_id, p_payment_amount, p_payment_method
        );
    END add_payment;

    PROCEDURE update_member_status(
        p_member_id IN members.member_id%TYPE,
        p_status    IN members.status%TYPE
    ) AS
    BEGIN
        UPDATE members
        SET status = p_status
        WHERE member_id = p_member_id;
    END update_member_status;

    PROCEDURE update_book(
        p_book_id          IN books.book_id%TYPE,
        p_title            IN books.title%TYPE,
        p_publisher_id     IN books.publisher_id%TYPE,
        p_category_id      IN books.category_id%TYPE,
        p_publication_year IN books.publication_year%TYPE,
        p_language         IN books.language%TYPE,
        p_page_count       IN books.page_count%TYPE
    ) AS
    BEGIN
        UPDATE books
        SET title = p_title,
            publisher_id = p_publisher_id,
            category_id = p_category_id,
            publication_year = p_publication_year,
            language = p_language,
            page_count = p_page_count
        WHERE book_id = p_book_id;
    END update_book;

    PROCEDURE update_book_copy_status(
        p_copy_id     IN book_copies.copy_id%TYPE,
        p_staff_id    IN staff.staff_id%TYPE,
        p_new_status  IN book_copies.status%TYPE,
        p_description IN copy_movements.description%TYPE
    ) AS
        v_old_status book_copies.status%TYPE;
    BEGIN
        SELECT status
        INTO v_old_status
        FROM book_copies
        WHERE copy_id = p_copy_id;

        UPDATE book_copies
        SET status = p_new_status
        WHERE copy_id = p_copy_id;

        INSERT INTO copy_movements (
            movement_id, copy_id, staff_id, movement_type,
            old_status, new_status, movement_date, description
        ) VALUES (
            seq_copy_movements.NEXTVAL, p_copy_id, p_staff_id, 'STATUS_CHANGED',
            v_old_status, p_new_status, SYSDATE, p_description
        );
    END update_book_copy_status;

    PROCEDURE return_loan(
        p_loan_id  IN loans.loan_id%TYPE,
        p_staff_id IN staff.staff_id%TYPE
    ) AS
        v_copy_id loans.copy_id%TYPE;
    BEGIN
        SELECT copy_id
        INTO v_copy_id
        FROM loans
        WHERE loan_id = p_loan_id;

        UPDATE loans
        SET return_date = SYSDATE,
            status = 'RETURNED'
        WHERE loan_id = p_loan_id;

        update_book_copy_status(
            v_copy_id,
            p_staff_id,
            'AVAILABLE',
            'Kitap kopyasi teslim alindi'
        );
    END return_loan;

    PROCEDURE update_fine_status(
        p_fine_id IN fines.fine_id%TYPE,
        p_status  IN fines.status%TYPE
    ) AS
    BEGIN
        UPDATE fines
        SET status = p_status
        WHERE fine_id = p_fine_id;
    END update_fine_status;

    PROCEDURE delete_member(
        p_member_id IN members.member_id%TYPE
    ) AS
    BEGIN
        DELETE FROM members
        WHERE member_id = p_member_id;
    END delete_member;

    PROCEDURE delete_author(
        p_author_id IN authors.author_id%TYPE
    ) AS
    BEGIN
        DELETE FROM authors
        WHERE author_id = p_author_id;
    END delete_author;

    PROCEDURE delete_reservation(
        p_reservation_id IN reservations.reservation_id%TYPE
    ) AS
    BEGIN
        DELETE FROM reservations
        WHERE reservation_id = p_reservation_id;
    END delete_reservation;

    PROCEDURE delete_book_author(
        p_book_id   IN book_authors.book_id%TYPE,
        p_author_id IN book_authors.author_id%TYPE
    ) AS
    BEGIN
        DELETE FROM book_authors
        WHERE book_id = p_book_id
          AND author_id = p_author_id;
    END delete_book_author;

    PROCEDURE delete_duplicate_records(
        p_table_name    IN VARCHAR2,
        p_group_columns IN VARCHAR2
    ) AS
        v_table_name    VARCHAR2(128);
        v_group_columns VARCHAR2(1000);
        v_sql           VARCHAR2(4000);
    BEGIN
        v_table_name := DBMS_ASSERT.SQL_OBJECT_NAME(p_table_name);
        v_group_columns := UPPER(TRIM(p_group_columns));

        IF NOT REGEXP_LIKE(v_group_columns, '^[A-Z][A-Z0-9_]*(,[ ]*[A-Z][A-Z0-9_]*)*$') THEN
            RAISE_APPLICATION_ERROR(-20001, 'Gecersiz kolon listesi');
        END IF;

        v_sql := 'DELETE FROM ' || v_table_name ||
                 ' WHERE ROWID NOT IN (' ||
                 'SELECT MIN(ROWID) FROM ' || v_table_name ||
                 ' GROUP BY ' || v_group_columns || ')';

        EXECUTE IMMEDIATE v_sql;
    END delete_duplicate_records;

    PROCEDURE delete_common_duplicates AS
    BEGIN
        delete_duplicate_records(
            'authors',
            'first_name, last_name, birth_date, nationality'
        );

        delete_duplicate_records(
            'publishers',
            'publisher_name, email, phone, address'
        );

        delete_duplicate_records(
            'categories',
            'category_name, description'
        );

        delete_duplicate_records(
            'members',
            'first_name, last_name, email, phone, address'
        );

        delete_duplicate_records(
            'staff',
            'first_name, last_name, email, phone, position'
        );
    END delete_common_duplicates;

    PROCEDURE delete_duplicate_authors AS
    BEGIN
        delete_duplicate_records(
            'authors',
            'first_name, last_name, birth_date, nationality'
        );
    END delete_duplicate_authors;

    FUNCTION get_member_active_loan_count(
        p_member_id IN members.member_id%TYPE
    ) RETURN NUMBER AS
        v_count NUMBER;
    BEGIN
        SELECT COUNT(*)
        INTO v_count
        FROM loans
        WHERE member_id = p_member_id
          AND status = 'BORROWED';

        RETURN v_count;
    END get_member_active_loan_count;

    FUNCTION get_total_unpaid_fine(
        p_member_id IN members.member_id%TYPE
    ) RETURN NUMBER AS
        v_total NUMBER;
    BEGIN
        SELECT NVL(SUM(f.fine_amount), 0)
        INTO v_total
        FROM fines f
        JOIN loans l ON l.loan_id = f.loan_id
        WHERE l.member_id = p_member_id
          AND f.status IN ('UNPAID', 'PARTIAL');

        RETURN v_total;
    END get_total_unpaid_fine;

    PROCEDURE report_books(
        p_category_id IN books.category_id%TYPE,
        p_title       IN books.title%TYPE,
        p_result      OUT SYS_REFCURSOR
    ) AS
    BEGIN
        OPEN p_result FOR
            SELECT b.book_id,
                   b.isbn,
                   b.title,
                   p.publisher_name,
                   c.category_name,
                   b.publication_year,
                   b.language,
                   b.page_count
            FROM books b
            JOIN publishers p ON p.publisher_id = b.publisher_id
            JOIN categories c ON c.category_id = b.category_id
            WHERE (p_category_id IS NULL OR b.category_id = p_category_id)
              AND (p_title IS NULL OR LOWER(b.title) LIKE '%' || LOWER(p_title) || '%')
            ORDER BY b.title;
    END report_books;

    PROCEDURE report_loans(
        p_status    IN loans.status%TYPE,
        p_member_id IN loans.member_id%TYPE,
        p_result    OUT SYS_REFCURSOR
    ) AS
    BEGIN
        OPEN p_result FOR
            SELECT l.loan_id,
                   m.first_name || ' ' || m.last_name AS member_name,
                   b.title,
                   bc.barcode,
                   l.loan_date,
                   l.due_date,
                   l.return_date,
                   l.status
            FROM loans l
            JOIN members m ON m.member_id = l.member_id
            JOIN book_copies bc ON bc.copy_id = l.copy_id
            JOIN books b ON b.book_id = bc.book_id
            WHERE (p_status IS NULL OR l.status = p_status)
              AND (p_member_id IS NULL OR l.member_id = p_member_id)
            ORDER BY l.loan_date DESC;
    END report_loans;

    PROCEDURE report_fines(
        p_status IN fines.status%TYPE,
        p_result OUT SYS_REFCURSOR
    ) AS
    BEGIN
        OPEN p_result FOR
            SELECT f.fine_id,
                   f.loan_id,
                   m.first_name || ' ' || m.last_name AS member_name,
                   f.fine_amount,
                   f.fine_reason,
                   f.fine_date,
                   f.status
            FROM fines f
            JOIN loans l ON l.loan_id = f.loan_id
            JOIN members m ON m.member_id = l.member_id
            WHERE p_status IS NULL OR f.status = p_status
            ORDER BY f.fine_date DESC;
    END report_fines;
END pkg_library;
/
