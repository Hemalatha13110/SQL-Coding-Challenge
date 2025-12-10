create database the_reading_room_book_store;
use the_reading_room_book_store;

create table books (
	book_id int primary key,
    book_title varchar(100),
	Author varchar(100),
    ISBN varchar(20)
);

create table orders (
	order_id int primary key,
    book_id int,
    order_date date,
    quantity int,
    foreign key (book_id) references Books(book_id)
);

alter table books
add constraint unique_isbn unique (ISBN);

insert into books (book_id, book_title, Author, ISBN)
values 
	(101, 'Modern_Economics', 'Author1', '10122501'),
	(102, 'Economics', 'Author2', '09122502'),
    (103, 'Econometrics', 'Author3', '04122501');

insert into orders (order_id, book_id, order_date, quantity)
values
	(1, 101, '2025-12-10', 2),
    (2, 102, '2025-12-09', 4),
    (3, 103, '2025-12-04', 1);

delete from orders
where book_id = 101;

truncate table orders;

    
    


