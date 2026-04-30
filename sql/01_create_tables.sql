-- Kutuphane Veritabani Yonetim Sistemi
-- Oracle tablo olusturma kodlari

CREATE TABLE members (
    member_id       NUMBER        NOT NULL,
    first_name      VARCHAR2(50)  NOT NULL,
    last_name       VARCHAR2(50)  NOT NULL,
    email           VARCHAR2(100) NOT NULL,
    phone           VARCHAR2(20),
    address         VARCHAR2(255),
    membership_date DATE          DEFAULT SYSDATE NOT NULL,
    status          VARCHAR2(20)  DEFAULT 'ACTIVE' NOT NULL
);

CREATE TABLE staff (
    staff_id   NUMBER        NOT NULL,
    first_name VARCHAR2(50)  NOT NULL,
    last_name  VARCHAR2(50)  NOT NULL,
    email      VARCHAR2(100) NOT NULL,
    phone      VARCHAR2(20),
    position   VARCHAR2(50)  NOT NULL,
    hire_date  DATE          DEFAULT SYSDATE NOT NULL
);

CREATE TABLE authors (
    author_id   NUMBER       NOT NULL,
    first_name  VARCHAR2(50) NOT NULL,
    last_name   VARCHAR2(50) NOT NULL,
    birth_date  DATE,
    nationality VARCHAR2(50)
);

CREATE TABLE publishers (
    publisher_id   NUMBER        NOT NULL,
    publisher_name VARCHAR2(100) NOT NULL,
    email          VARCHAR2(100),
    phone          VARCHAR2(20),
    address        VARCHAR2(255)
);

CREATE TABLE categories (
    category_id   NUMBER        NOT NULL,
    category_name VARCHAR2(100) NOT NULL,
    description   VARCHAR2(255)
);

CREATE TABLE books (
    book_id          NUMBER        NOT NULL,
    isbn             VARCHAR2(20)  NOT NULL,
    title            VARCHAR2(150) NOT NULL,
    publisher_id     NUMBER        NOT NULL,
    category_id      NUMBER        NOT NULL,
    publication_year NUMBER(4),
    language         VARCHAR2(30),
    page_count       NUMBER
);

CREATE TABLE book_authors (
    book_id   NUMBER NOT NULL,
    author_id NUMBER NOT NULL
);

CREATE TABLE book_copies (
    copy_id           NUMBER       NOT NULL,
    book_id           NUMBER       NOT NULL,
    added_by_staff_id NUMBER       NOT NULL,
    barcode           VARCHAR2(50) NOT NULL,
    shelf_location    VARCHAR2(50),
    status            VARCHAR2(20) DEFAULT 'AVAILABLE' NOT NULL,
    added_date        DATE         DEFAULT SYSDATE NOT NULL
);

CREATE TABLE copy_movements (
    movement_id   NUMBER        NOT NULL,
    copy_id       NUMBER        NOT NULL,
    staff_id      NUMBER        NOT NULL,
    movement_type VARCHAR2(30)  NOT NULL,
    old_status    VARCHAR2(20),
    new_status    VARCHAR2(20),
    movement_date DATE          DEFAULT SYSDATE NOT NULL,
    description   VARCHAR2(255)
);

CREATE TABLE loans (
    loan_id     NUMBER       NOT NULL,
    copy_id     NUMBER       NOT NULL,
    member_id   NUMBER       NOT NULL,
    staff_id    NUMBER       NOT NULL,
    loan_date   DATE         DEFAULT SYSDATE NOT NULL,
    due_date    DATE         NOT NULL,
    return_date DATE,
    status      VARCHAR2(20) DEFAULT 'BORROWED' NOT NULL
);

CREATE TABLE reservations (
    reservation_id   NUMBER       NOT NULL,
    book_id          NUMBER       NOT NULL,
    member_id        NUMBER       NOT NULL,
    reservation_date DATE         DEFAULT SYSDATE NOT NULL,
    expiry_date      DATE         NOT NULL,
    status           VARCHAR2(20) DEFAULT 'ACTIVE' NOT NULL
);

CREATE TABLE fines (
    fine_id     NUMBER        NOT NULL,
    loan_id     NUMBER        NOT NULL,
    fine_amount NUMBER(8,2)   NOT NULL,
    fine_reason VARCHAR2(100) NOT NULL,
    fine_date   DATE          DEFAULT SYSDATE NOT NULL,
    status      VARCHAR2(20)  DEFAULT 'UNPAID' NOT NULL
);

CREATE TABLE payments (
    payment_id     NUMBER       NOT NULL,
    fine_id        NUMBER       NOT NULL,
    staff_id       NUMBER       NOT NULL,
    payment_amount NUMBER(8,2)  NOT NULL,
    payment_date   DATE         DEFAULT SYSDATE NOT NULL,
    payment_method VARCHAR2(30) NOT NULL
);
