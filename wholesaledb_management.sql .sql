# CREATE THE DATA BASE 

create database WholesaleDB  ;

# USE WholesaleDB DATA BASE ; 

use WholesaleDB ;  

# CREATE TABLE WHOLESALERS

create table wholesalers(
wholesaler_no INT PRIMARY KEY , 
wholesaler_name VARCHAR(255) NOT NULL,
wholesaler_address TEXT(255) NOT NULL, 
wholesaler_city VARCHAR(255) NOT NULL 
);  


# DESCRIBING WHOLESALERS TABLE STRUCTUER   

desc wholesalers ;

# CARET TABLE PRODUTS; 

create table produts(
produt_no INT  ,
wholesaler_no INT , 
produt_name VARCHAR(255) NOT NULL
) ;  

# ALTER TABLE USING ADD FOREIGN KEY  


alter table produts add foreign key(wholesaler_no) 
references wholesalers(wholesaler_no) ;



# DESCRIBING PRODUTS TABLE STRUCTUER 

desc produts ;  


#INERTING RECORDS IN WHOLSAERS TABLE  

insert into wholesalers(wholesaler_no , wholesaler_name ,
wholesaler_address, wholesaler_city) 
values (211,'Rajesh Sharma' , '12 MG Road', 'Mumbai') ; 


insert into wholesalers(wholesaler_no, wholesaler_name, 
wholesaler_address, wholesaler_city ) 
values(212,'Anita Verma', '45 Nehru Street ', 'Chennai') ;

insert into wholesalers(wholesaler_no, wholesaler_name, 
wholesaler_address, wholesaler_city) 
values(213, 'Agarwal' , '12 Station Road', 'Ahmednagar') ;



insert into wholesalers(wholesaler_no, wholesaler_name, 
wholesaler_address,wholesaler_city)  
values(214, 'Kunal Mehta ', '89 park Avenue', 'Ahmedabad') ;

insert into wholesalers(wholesaler_no, wholesaler_name, 
wholesaler_address, wholesaler_city ) 
values(215,'Vikram Singh', '101 Gandhi Marg','Delhi') ;


insert into wholesalers(wholesaler_no, wholesaler_name, 
wholesaler_address, wholesaler_city ) 
values(216,'Arjun Patel', '45 Shivaji Chowk', 'Ahmednagar'); 


insert into wholesalers(wholesaler_no, wholesaler_name, 
wholesaler_address, wholesaler_city ) 
values(217,'Sneha Desai', '56 Station Road', 'Lucknow') ; 

insert into wholesalers(wholesaler_no, wholesaler_name, 
wholesaler_address, wholesaler_city ) 
values(218, 'Amit Gupta','34 MG Road', 'Ahmednagar') ; 

insert into wholesalers(wholesaler_no, wholesaler_name, 
wholesaler_address, wholesaler_city ) 
values(219, 'Rohan Kulkarni', '78 Banjara Hills', 'Hyderabad') ; 

insert into wholesalers(wholesaler_no, wholesaler_name, 
wholesaler_address, wholesaler_city ) 
values(220, 'Aditya Pandey', '67 Pipeline Road', 'Ahmednagar') ; 


# DESCRIBING THE WHOLESALERS RECODS ;  

select * from wholesalers ; 


# INSERTING RECODS IN THE PRODUTS TABLE  


insert into produts(produt_no, wholesaler_no, 
produt_name) 
value(411, 211, 'book' ) ;  


insert into produts(produt_no, wholesaler_no, 
produt_name) 
values( 412, 212, 'Cooking Oil'); 


insert into produts(produt_no, 
wholesaler_no, produt_name) 
values (413, 213,'Spices Pack') ;


insert into produts(produt_no, 
wholesaler_no, produt_name)
values(414, 214, 'book') ;


insert into produts(produt_no, wholesaler_no, 
produt_name) 
values( 415, 215, 'book'); 


insert into produts(produt_no, 
wholesaler_no, produt_name) 
values (416, 216,'Spices Pack') ;

insert into produts(produt_no, 
wholesaler_no, produt_name)
values(417, 217, 'book') ;



insert into produts(produt_no, wholesaler_no, 
produt_name) 
values( 418, 218,   'Basmati Rice'); 


insert into produts(produt_no, 
wholesaler_no, produt_name) 
values (419, 219,'book') ;
 
 
 
 insert into produts(produt_no, 
wholesaler_no, produt_name) 
values (420, 220,'Whole Wheat Flour') ;


 # DESCRIBING THE PRODUTS RECODS ; 
 
 select * from produts ;
 
#1  List the wholesalers of products "book"

-- using sub query 

select * from wholesalers where wholesaler_no IN
				( select wholesaler_no from produts where produt_name = 'book') ;
                
                
                
# 2 Count the number of wholesalesr in the city ‘pune”

-- using  clause of group by



#2.COUNT THE NUMBER OF WHOLESALESR IN THE CITY ‘PUNE” 


select count(*)  as Total_wholesaler 
,wholesaler_city from wholesalers 
where wholesaler_city = 'Ahmednagar'
group by wholesaler_city ;


# 3 Insert a record wholesaler

select * from wholesalers ; 

delete from wholesalers where 
wholesaler_no = 221 ;

-- using insert into  command
 

insert into wholesalers(wholesaler_no, wholesaler_name ,
wholesaler_address, wholesaler_city ) 
values(221, 'Suresh Malhotra', '11 Camp Area', 'Pune') ;


select * from wholesalers ;




# 4 To print wholesalewise product.

-- using inner join
select *
from wholesalers as whol 
inner join produts as pro 
on whol.wholesaler_no = pro.wholesaler_no ; 




