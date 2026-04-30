-- Kutuphane Veritabani Yonetim Sistemi
-- Primary key, foreign key, unique key, check constraint ve indeks kodlari

ALTER TABLE members ADD CONSTRAINT pk_members PRIMARY KEY (member_id);
ALTER TABLE staff ADD CONSTRAINT pk_staff PRIMARY KEY (staff_id);
ALTER TABLE authors ADD CONSTRAINT pk_authors PRIMARY KEY (author_id);
ALTER TABLE publishers ADD CONSTRAINT pk_publishers PRIMARY KEY (publisher_id);
ALTER TABLE categories ADD CONSTRAINT pk_categories PRIMARY KEY (category_id);
ALTER TABLE books ADD CONSTRAINT pk_books PRIMARY KEY (book_id);
ALTER TABLE book_authors ADD CONSTRAINT pk_book_authors PRIMARY KEY (book_id, author_id);
ALTER TABLE book_copies ADD CONSTRAINT pk_book_copies PRIMARY KEY (copy_id);
ALTER TABLE copy_movements ADD CONSTRAINT pk_copy_movements PRIMARY KEY (movement_id);
ALTER TABLE loans ADD CONSTRAINT pk_loans PRIMARY KEY (loan_id);
ALTER TABLE reservations ADD CONSTRAINT pk_reservations PRIMARY KEY (reservation_id);
ALTER TABLE fines ADD CONSTRAINT pk_fines PRIMARY KEY (fine_id);
ALTER TABLE payments ADD CONSTRAINT pk_payments PRIMARY KEY (payment_id);

ALTER TABLE members ADD CONSTRAINT uk_members_email UNIQUE (email);
ALTER TABLE staff ADD CONSTRAINT uk_staff_email UNIQUE (email);
ALTER TABLE publishers ADD CONSTRAINT uk_publishers_name UNIQUE (publisher_name);
ALTER TABLE categories ADD CONSTRAINT uk_categories_name UNIQUE (category_name);
ALTER TABLE books ADD CONSTRAINT uk_books_isbn UNIQUE (isbn);
ALTER TABLE book_copies ADD CONSTRAINT uk_book_copies_barcode UNIQUE (barcode);

ALTER TABLE members ADD CONSTRAINT ck_members_status
    CHECK (status IN ('ACTIVE', 'SUSPENDED', 'CANCELLED'));

ALTER TABLE staff ADD CONSTRAINT ck_staff_email_format
    CHECK (email LIKE '%@%');

ALTER TABLE books ADD CONSTRAINT ck_books_publication_year
    CHECK (publication_year IS NULL OR publication_year BETWEEN 1000 AND 9999);

ALTER TABLE books ADD CONSTRAINT ck_books_page_count
    CHECK (page_count IS NULL OR page_count > 0);

ALTER TABLE book_copies ADD CONSTRAINT ck_book_copies_status
    CHECK (status IN ('AVAILABLE', 'LOANED', 'LOST', 'DAMAGED'));

ALTER TABLE copy_movements ADD CONSTRAINT ck_copy_movements_type
    CHECK (movement_type IN ('ADDED', 'STATUS_CHANGED', 'LOST', 'DAMAGED', 'REMOVED'));

ALTER TABLE copy_movements ADD CONSTRAINT ck_copy_movements_old_status
    CHECK (old_status IS NULL OR old_status IN ('AVAILABLE', 'LOANED', 'LOST', 'DAMAGED'));

ALTER TABLE copy_movements ADD CONSTRAINT ck_copy_movements_new_status
    CHECK (new_status IS NULL OR new_status IN ('AVAILABLE', 'LOANED', 'LOST', 'DAMAGED'));

ALTER TABLE loans ADD CONSTRAINT ck_loans_status
    CHECK (status IN ('BORROWED', 'RETURNED', 'OVERDUE'));

ALTER TABLE loans ADD CONSTRAINT ck_loans_due_date
    CHECK (due_date >= loan_date);

ALTER TABLE loans ADD CONSTRAINT ck_loans_return_date
    CHECK (return_date IS NULL OR return_date >= loan_date);

ALTER TABLE reservations ADD CONSTRAINT ck_reservations_status
    CHECK (status IN ('ACTIVE', 'COMPLETED', 'CANCELLED', 'EXPIRED'));

ALTER TABLE reservations ADD CONSTRAINT ck_reservations_expiry_date
    CHECK (expiry_date >= reservation_date);

ALTER TABLE fines ADD CONSTRAINT ck_fines_amount
    CHECK (fine_amount >= 0);

ALTER TABLE fines ADD CONSTRAINT ck_fines_status
    CHECK (status IN ('UNPAID', 'PARTIAL', 'PAID'));

ALTER TABLE payments ADD CONSTRAINT ck_payments_amount
    CHECK (payment_amount > 0);

ALTER TABLE payments ADD CONSTRAINT ck_payments_method
    CHECK (payment_method IN ('CASH', 'CARD', 'ONLINE'));

ALTER TABLE books ADD CONSTRAINT fk_books_publisher
    FOREIGN KEY (publisher_id) REFERENCES publishers (publisher_id);

ALTER TABLE books ADD CONSTRAINT fk_books_category
    FOREIGN KEY (category_id) REFERENCES categories (category_id);

ALTER TABLE book_authors ADD CONSTRAINT fk_book_authors_book
    FOREIGN KEY (book_id) REFERENCES books (book_id);

ALTER TABLE book_authors ADD CONSTRAINT fk_book_authors_author
    FOREIGN KEY (author_id) REFERENCES authors (author_id);

ALTER TABLE book_copies ADD CONSTRAINT fk_book_copies_book
    FOREIGN KEY (book_id) REFERENCES books (book_id);

ALTER TABLE book_copies ADD CONSTRAINT fk_book_copies_staff
    FOREIGN KEY (added_by_staff_id) REFERENCES staff (staff_id);

ALTER TABLE copy_movements ADD CONSTRAINT fk_copy_movements_copy
    FOREIGN KEY (copy_id) REFERENCES book_copies (copy_id);

ALTER TABLE copy_movements ADD CONSTRAINT fk_copy_movements_staff
    FOREIGN KEY (staff_id) REFERENCES staff (staff_id);

ALTER TABLE loans ADD CONSTRAINT fk_loans_copy
    FOREIGN KEY (copy_id) REFERENCES book_copies (copy_id);

ALTER TABLE loans ADD CONSTRAINT fk_loans_member
    FOREIGN KEY (member_id) REFERENCES members (member_id);

ALTER TABLE loans ADD CONSTRAINT fk_loans_staff
    FOREIGN KEY (staff_id) REFERENCES staff (staff_id);

ALTER TABLE reservations ADD CONSTRAINT fk_reservations_book
    FOREIGN KEY (book_id) REFERENCES books (book_id);

ALTER TABLE reservations ADD CONSTRAINT fk_reservations_member
    FOREIGN KEY (member_id) REFERENCES members (member_id);

ALTER TABLE fines ADD CONSTRAINT fk_fines_loan
    FOREIGN KEY (loan_id) REFERENCES loans (loan_id);

ALTER TABLE payments ADD CONSTRAINT fk_payments_fine
    FOREIGN KEY (fine_id) REFERENCES fines (fine_id);

ALTER TABLE payments ADD CONSTRAINT fk_payments_staff
    FOREIGN KEY (staff_id) REFERENCES staff (staff_id);

CREATE INDEX idx_books_publisher_id ON books (publisher_id);
CREATE INDEX idx_books_category_id ON books (category_id);
CREATE INDEX idx_book_authors_author_id ON book_authors (author_id);
CREATE INDEX idx_book_copies_book_id ON book_copies (book_id);
CREATE INDEX idx_book_copies_staff_id ON book_copies (added_by_staff_id);
CREATE INDEX idx_copy_movements_copy_id ON copy_movements (copy_id);
CREATE INDEX idx_copy_movements_staff_id ON copy_movements (staff_id);
CREATE INDEX idx_loans_copy_id ON loans (copy_id);
CREATE INDEX idx_loans_member_id ON loans (member_id);
CREATE INDEX idx_loans_staff_id ON loans (staff_id);
CREATE INDEX idx_reservations_book_id ON reservations (book_id);
CREATE INDEX idx_reservations_member_id ON reservations (member_id);
CREATE INDEX idx_fines_loan_id ON fines (loan_id);
CREATE INDEX idx_payments_fine_id ON payments (fine_id);
CREATE INDEX idx_payments_staff_id ON payments (staff_id);

CREATE INDEX idx_members_name ON members (last_name, first_name);
CREATE INDEX idx_staff_name ON staff (last_name, first_name);
CREATE INDEX idx_authors_name ON authors (last_name, first_name);
CREATE INDEX idx_books_title ON books (title);
CREATE INDEX idx_book_copies_status ON book_copies (status);
CREATE INDEX idx_loans_status_dates ON loans (status, loan_date, due_date);
CREATE INDEX idx_reservations_status_date ON reservations (status, reservation_date);
CREATE INDEX idx_fines_status_date ON fines (status, fine_date);
