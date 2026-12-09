BEGIN;

CREATE TABLE dim_customer (
    customer_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name text,
    last_name text,
    age integer,
    email text NOT NULL UNIQUE,
    country text,
    postal_code text,
    pet_type text,
    pet_name text,
    pet_breed text
);

CREATE TABLE dim_seller (
    seller_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name text,
    last_name text,
    email text NOT NULL UNIQUE,
    country text,
    postal_code text
);

CREATE TABLE dim_store (
    store_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    store_name text,
    location text,
    city text,
    state text,
    country text,
    phone text,
    email text NOT NULL UNIQUE
);

CREATE TABLE dim_supplier (
    supplier_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    supplier_name text,
    contact text,
    email text NOT NULL UNIQUE,
    phone text,
    address text,
    city text,
    country text
);

CREATE TABLE dim_date (
    sale_date date PRIMARY KEY,
    year smallint NOT NULL,
    month smallint NOT NULL,
    day smallint NOT NULL
);

CREATE TABLE fact_sale (
    sale_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source_file text NOT NULL,
    source_id text NOT NULL,
    customer_id integer NOT NULL REFERENCES dim_customer (customer_id),
    seller_id integer NOT NULL REFERENCES dim_seller (seller_id),
    product_id integer NOT NULL REFERENCES dim_product (product_id),
    store_id integer NOT NULL REFERENCES dim_store (store_id),
    supplier_id integer NOT NULL REFERENCES dim_supplier (supplier_id),
    sale_date date NOT NULL REFERENCES dim_date (sale_date),
    sale_quantity integer NOT NULL,
    sale_total_price numeric NOT NULL,
    UNIQUE (source_file, source_id),
    FOREIGN KEY (source_file, source_id) REFERENCES mock_data (source_file, id)
);

COMMIT;
