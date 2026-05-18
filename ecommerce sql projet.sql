Create database ecommerce;
use  ecommerce;
Drop database ecommerce;


#Table 1------------------------------------------------------------------

CREATE TABLE olist_geolocation_dataset (
  geolocation_zip_code_prefix int,
  geolocation_lat int,
  geolocation_lng int,
  geolocation_city varchar (50) ,
  geolocation_state varchar (50));

Select * from olist_geolocation_dataset;
select count(*) from olist_geolocation_dataset;
drop table olist_geolocation_dataset;

LOAD DATA INFILE "C:\\ProgramData\\MySQL\\MySQL Server 8.0\\Uploads\\olist_geolocation_dataset.csv"
INTO TABLE olist_geolocation_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

#Table 2------------------------------------------------------------------


CREATE TABLE olist_order_items_dataset
(order_id	varchar(50),
order_item_id varchar(50),
product_id varchar(50),
seller_id varchar(50),
shipping_limit_date varchar(50),
price int,
freight_value int
);

select * from olist_order_items_dataset;
select count(*) from olist_order_items_dataset;

LOAD DATA INFILE "C:\\ProgramData\\MySQL\\MySQL Server 8.0\\Uploads\\olist_order_items_dataset.csv"
INTO TABLE olist_order_items_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

#Table 3------------------------------------------------------------------

Create table olist_orders_dataset(
order_id varchar(50),
customer_id varchar(50),
order_status varchar(50),
order_purchase_timestamp varchar(50),
order_approved_at varchar(50),
order_delivered_carrier_date varchar(50),
order_delivered_customer_date varchar(50),
order_estimated_delivery_date varchar(50)
);
							

select * from olist_orders_dataset;
select count(*) from olist_orders_dataset;
Drop table olist_orders_dataset;

LOAD DATA INFILE "C:\\ProgramData\\MySQL\\MySQL Server 8.0\\Uploads\\olist_orders_dataset.csv"
INTO TABLE olist_orders_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

#Table 4------------------------------------------------------------------

create table olist_order_payments_dataset(
order_id varchar(50),
payment_sequential	int , 
payment_type varchar(50),
payment_installments int,
payment_value int );

select * from olist_order_payments_dataset;
select count(*) from olist_order_payments_dataset;

LOAD DATA INFILE "C:\\ProgramData\\MySQL\\MySQL Server 8.0\\Uploads\\olist_order_payments_dataset.csv"
INTO TABLE olist_order_payments_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


#Table 5------------------------------------------------------------------

Create Table olist_customers_dataset(
customer_id varchar(50),
customer_unique_id Varchar(50),
customer_zip_code_prefix int,
customer_city varchar(50),
customer_state varchar(50));

select * from olist_customers_dataset;
select count(*) from olist_customers_dataset;

LOAD DATA INFILE "C:\\ProgramData\\MySQL\\MySQL Server 8.0\\Uploads\\olist_customers_dataset.csv"
INTO TABLE olist_customers_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

#Table 6------------------------------------------------------------------

create table olist_products_dataset
(product_id	Varchar(50),
product_category_name Varchar(50),
product_name_lenght Varchar(50),
product_description_lenght	varchar(50),
product_photos_qty varchar(50),
product_weight_g	varchar(50),
product_length_cm	varchar(50),
product_height_cm	varchar(50),
product_width_cm varchar(50)
);

select * from olist_products_dataset;
select count(*) from olist_products_dataset;
Drop table olist_products_dataset;

LOAD DATA INFILE "C:\\ProgramData\\MySQL\\MySQL Server 8.0\\Uploads\\olist_products_dataset.csv"
INTO TABLE olist_products_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

#Table 7------------------------------------------------------------------

Create table olist_sellers_dataset(
seller_id varchar(50),
seller_zip_code_prefix int,
seller_city	varchar(50),
seller_state varchar(50) );

select * from olist_sellers_dataset;
select count(*) from olist_sellers_dataset;
Drop table olist_sellers_dataset;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_sellers_dataset.csv'
INTO TABLE olist_sellers_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

#Table 8------------------------------------------------------------------


create table product_category_name_translation(
product_category_name varchar(50),
product_category_name_english varchar(50));

select * from product_category_name_translation;
select count(*) from product_category_name_translation;
Drop table product_category_name_translation;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/product_category_name_translation.csv'
INTO TABLE product_category_name_translation
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

#Table 9------------------------------------------------------------------

Create table olist_order_reviews_dataset
(review_id	varchar(500),
order_id varchar(500),
review_score	 varchar(500),
review_comment_title varchar(500),
review_comment_message varchar(500),
review_creation_date varchar(500),
review_answer_timestamp varchar(500));

select * from olist_order_reviews_dataset;
select count(*) from olist_order_reviews_dataset;
drop table olist_order_reviews_dataset;

SET sql_mode='';

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_order_reviews_dataset.csv'
INTO TABLE olist_order_reviews_dataset
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;


#Question 1------------------------------------------------------------------

select 
case 
when dayofweek(order_purchase_timestamp) in (1,7) then 'weekend'
else 'weekday'
end as day_type,
count(o.order_id) as total_orders,round(sum(payment_value),2) as total_payment,round(avg(payment_value),2) as avg_payment from olist_orders_dataset o
join olist_order_payments_dataset p
on o.order_id = p.order_id
group by day_type;

#Question 2------------------------------------------------------------------

select count(o.order_id) as total_orders from olist_orders_dataset o
join olist_order_payments_dataset p
on o.order_id = p.order_id
join olist_order_reviews_dataset r
on o.order_id = r.order_id
where review_score = 5
and payment_type = 'credit_card';

#Question 3------------------------------------------------------------------

select round(avg(datediff(order_delivered_customer_date,
order_purchase_timestamp)),2) as avg_days from olist_orders_dataset o
join olist_order_items_dataset i
on o.order_id = i.order_id
join olist_products_dataset p
on i.product_id = p.product_id
where product_category_name = 'pet_shop';

#Question 4------------------------------------------------------------------

select 
round(avg(price),2) as avg_price,
round(avg(payment_value),2) as avg_payment from olist_customers_dataset c
join olist_orders_dataset o
on c.customer_id = o.customer_id
join olist_order_items_dataset i
on o.order_id = i.order_id
join olist_order_payments_dataset p
on o.order_id = p.order_id
where customer_city = 'sao paulo';


#Question 5-------------------------------------------------------------------

select review_score,round(avg(datediff(order_delivered_customer_date,
order_purchase_timestamp)),2) as avg_shipping_days from olist_orders_dataset o
join olist_order_reviews_dataset r
on o.order_id = r.order_id
group by review_score
order by review_score;