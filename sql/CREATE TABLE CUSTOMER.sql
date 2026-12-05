CREATE TABLE customer (
  CUS_ID     VARCHAR2(10)  NOT NULL,
  CUS_LNAME   VARCHAR2(100) NOT NULL,
  CUS_FNAME   VARCHAR2(100) NOT NULL,
  CUS_EMAIL  VARCHAR2(100) NOT NULL,
  CUS_PHONE   VARCHAR2(20)  NOT NULL,
  CUS_POINTS   NUMBER(7) DEFAULT 0 NOT NULL,
  
  CONSTRAINT pk_customer PRIMARY KEY (customer_id),
  CONSTRAINT customer_point_check CHECK (customer_point >= 0),
  CONSTRAINT customer_email_unique UNIQUE (customer_email));  


INSERT INTO customer (customer_id, customer_lname, customer_fname, customer_email, customer_phone)
VALUES ('C000001', 'Tan', 'Wei Ming', 'weiming@email.com', '019-8929812');
INSERT INTO customer (customer_id, customer_lname, customer_fname, customer_email, customer_phone)
VALUES ('C000002', 'Lim', 'Ai Lian', 'ailian@email.com', '016-84067906');
INSERT INTO customer (customer_id, customer_lname, customer_fname, customer_email, customer_phone)
VALUES ('C000003', 'Chew', 'Kai Yang', 'kaiyang@email.com', '014-9058634');
INSERT INTO customer (customer_id, customer_lname, customer_fname, customer_email, customer_phone)
VALUES ('C000004', 'Low', 'Jia Wei', 'jiawei@email.com', '011-2348500');
INSERT INTO customer (customer_id, customer_lname, customer_fname, customer_email, customer_phone)
VALUES ('C000005', 'Goh', 'Xiao Lin', 'xiaolin@email.com', '014-7593936');

SET LINESIZE 150
SET PAGESIZE 50
COLUMN customer_id      FORMAT A10 HEADING 'ID'
COLUMN customer_lname   FORMAT A10 HEADING 'Last Name'
COLUMN customer_fname   FORMAT A20 HEADING 'First Name'
COLUMN customer_email   FORMAT A30 HEADING 'Email'
COLUMN customer_phone   FORMAT A20 HEADING 'Phone'
COLUMN customer_points  FORMAT 9999999 HEADING 'Points'

SELECT * FROM customer;