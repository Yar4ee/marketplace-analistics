create table raw.customers(
    customer_id varchar(32) primary key,
    customer_unique_id varchar(32) not null,
    customer_zip_code_prefix varchar(5) not null,
    customer_city text not null,
    customer_state varchar(2) not null
);

create table raw.sellers(
    seller_id varchar(32) primary key,
    seller_zip_code_prefix varchar(5) not null,
    seller_city text not null,
    seller_state varchar(2) not null
);

create table raw.category_translation(
    product_category_name text primary key,
    product_category_name_english text not null
);

create table raw.products(
    product_id varchar(32) primary key,
    product_category_name text,
    product_name_lenght integer,
    product_description_lenght integer,
    product_photos_qty integer,
    product_weight_g integer,
    product_length_cm integer,
    product_height_cm integer,
    product_width_cm integer,

    constraint fk_products_category
        foreign key(product_category_name)
        references raw.category_translation(product_category_name)
);

create table raw.orders(
    order_id varchar(32) primary key,
    customer_id varchar(32) not null,
    order_status varchar(20) not null,
    order_purchase_timestamp timestamp not null,
    order_approved_at timestamp,
    order_delivered_carrier_date timestamp,
    order_delivered_customer_date timestamp,
    order_estimated_delivery_date timestamp,

    constraint fk_orders_customers
        foreign key(customer_id)
        references raw.customers(customer_id)
);

create table raw.order_items(
    order_id varchar(32) not null,
    order_item_id integer not null,
    product_id varchar(32) not null,
    seller_id varchar(32) not null,
    shipping_limit_date timestamp not null,
    price numeric(10,2) not null,
    freight_value numeric(10,2) not null,

    constraint pk_order_items
        primary key (order_id, order_item_id),
    
    constraint fk_order_items_orders
        foreign key(order_id)
        references raw.orders(order_id),

    constraint fk_order_items_products
        foreign key(product_id)
        references raw.products(product_id),

    constraint fk_order_items_sellers
        foreign key(seller_id)
        references raw.sellers(seller_id)
);

create table raw.payments(
    order_id varchar(32) not null,
    payment_sequential integer not null,
    payment_type varchar(20) not null,
    payment_installments integer not null,
    payment_value numeric(10,2) not null,

    constraint pk_payments
        primary key (order_id, payment_sequential),
    
    constraint fk_payment_orders
        foreign key(order_id)
        references raw.orders(order_id)
);

create table raw.reviews(
    review_row_id bigint generated always as identity primary key,
    review_id varchar(32) not null,
    order_id varchar(32) not null,
    review_score integer not null,
    review_comment_title text,
    review_comment_message text,
    review_creation_date timestamp,
    review_answer_timestamp timestamp,

    constraint fk_reviews_orders
        foreign key(order_id)
        references raw.orders(order_id)
);

create table raw.geolo  cation(
    geolocation_id bigint generated always as identity primary key,
    geolocation_zip_code_prefix varchar(5) not null,
    geolocation_lat double precision not null,
    geolocation_lng double precision not null,
    geolocation_city text not null,
    geolocation_state varchar(2) not null
);

