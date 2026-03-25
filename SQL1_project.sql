create database inventory
create table supplier (SID varchar(20) primary key, SName Varchar(20) not null,Sadd varchar(20) not null,
SCity varchar(20) default  'Delhi',
SPhone bigint Unique,email varchar(20));
create table product (PID varchar(20) primary key,PDESC varchar(20) not null,
Price decimal(10,2) check (price >0),
Category varchar(20) check (category in(  'IT','HA','HC')),
SID varchar(20) references supplier (SID));
create table stock (PID varchar(20) references product(PID),SQTY varchar(20) check (SQty>=0),
ROL int check (ROL>0),MOQ int check (MOQ>=5));
Create table cust
(CID varchar(20) Primary key,CName varchar(20) not null,
Address varchar(20) not null,City varchar(20) not null, 
Phone bigint not null,Email varchar(20) not null,
DOB date check (dob<'1-Jan-2000'));
drop table cust
create table orders
(OID varchar(20) primary key,
Odate date,
Pid varchar(20) references product (PID),
CID varchar(20) references Cust(CID),
OQTY varchar (20) check (OQTY >=1));
drop table orders
-- insert records
select * from supplier;
INSERT INTO SUPPLIER (SID, SNAME, SADD, SCITY, SPHONE, EMAIL)
VALUES
('S0001', 'Tech Suppliers', '123 Tech St', 'DELHI', '9876543210', 'tech@suppliers.com'),
('S0002', 'Home Appliances Inc', '456 Home Ave', 'MUMBAI', '9876543211', 'home@appliances.com'),
('S0003', 'Health Care Ltd', '789 Health Rd', 'DELHI', '9876543212', 'health@care.com'),
('S0004', 'Gadget World', '321 Gadget Ln', 'BANGALORE', '9876543213', 'gadget@world.com'),
('S0005', 'Electro Mart', '654 Electro Blvd', 'CHENNAI', '9876543214', 'electro@mart.com');

select * from product
insert into product values
('P0001','Laptop','50000','IT','S0001'),
('P0002','Refrigerator','30000','IT','S0002'),
('P0003','AC','40000','IT','S0002'),
('P0004','Blood pressure','20000','IT','S0003'),
('P0005','Smartphone','23000','IT','S0001');

select * from stock
insert into stock values
 ('P0001',50,10,5),
 ('P0002',60,40,6),
 ('P0003',70,60,5),
 ('P0004',50,40,6),
 ('P0005',10,30,5);
 select * from cust;
INSERT INTO CUST (CID, CNAME, ADDRESS, CITY, PHONE, EMAIL, DOB)
VALUES
('C0001', 'Amit Sharma', '123 Main St', 'DELHI', '9876543215', 'amit@sharma.com', '1990-05-15'),
('C0002', 'Priya Singh', '456 Elm St', 'MUMBAI', '9876543216', 'priya@singh.com', '1992-08-20'),
('C0003', 'Rahul Gupta', '789 Oak St', 'BANGALORE', '9876543217', 'rahul@gupta.com', '1985-12-10'),
('C0004', 'Neha Patel', '321 Pine St', 'CHENNAI', '9876543218', 'neha@patel.com', '1995-03-25'),
('C0005', 'Suresh Kumar', '654 Maple St', 'DELHI', '9876543219', 'suresh@kumar.com', '1988-07-30');

INSERT INTO ORDERS (OID, ODATE, CID, PID, OQTY)
VALUES
('O0001', '2023-10-01', 'C0001', 'P0001', 2),
('O0002', '2023-10-02', 'C0002', 'P0002', 1),
('O0003', '2023-10-03', 'C0003', 'P0003', 1),
('O0004', '2023-10-04', 'C0004', 'P0004', 5),
('O0005', '2023-10-05', 'C0005', 'P0005', 3);

-- display product details with supplier information

select * from product;
select * from supplier;
select pid,pdesc,price,category,Sname,Scity,Sphone from product join
supplier on product.sid=supplier.SID;

--Query 2: Display Order Details with Customer and Product Information

select * from orders
select * from cust;
select * from product

select oid,odate,Oqty,CName,City,phone,Price,pdesc,(Orders.Oqty*Product.Price) as
amount from orders join
cust on orders.cid=cust.cid join
product on orders.Pid=product.PID;

--Query 3: Create a View for Billing Information

select oid, odate

