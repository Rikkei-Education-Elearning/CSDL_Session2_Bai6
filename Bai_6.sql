create table Books (
	bookId char(5) primary key,
	bookName varchar(200) not null,
    bookNumber bigint check(bookNumber >= 0),
    price decimal(2,1) default 5000
);

alter table Books
add NgayNhap date;

create table Borrow_book (
	borrowId int primary key auto_increment,
    bookId int,
    borrowDate date default (current_date()),
    foreign key (bookId) references Books(bookId)
);
