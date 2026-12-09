BEGIN;

CREATE TABLE dim_product_category (
    category_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_name text NOT NULL UNIQUE
);

CREATE TABLE dim_product (
    product_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source_file text NOT NULL,
    source_id text NOT NULL,
    category_id integer NOT NULL REFERENCES dim_product_category (category_id),
    product_name text NOT NULL,
    pet_category text,
    brand text,
    weight numeric,
    color text,
    size text,
    material text,
    description text,
    price numeric,
    product_quantity integer,
    rating numeric,
    reviews integer,
    release_date date,
    expiry_date date,
    UNIQUE (source_file, source_id),
    FOREIGN KEY (source_file, source_id) REFERENCES mock_data (source_file, id)
);

COMMIT;