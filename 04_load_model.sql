BEGIN;

INSERT INTO dim_product_category (category_name)
SELECT DISTINCT product_category
FROM mock_data;

INSERT INTO dim_product (
    source_file, source_id, category_id, product_name, pet_category, brand,
    weight, color, size, material, description, price, product_quantity,
    rating, reviews, release_date, expiry_date
)
SELECT m.source_file, m.id, c.category_id, m.product_name, m.pet_category, m.product_brand,
       m.product_weight::numeric, m.product_color, m.product_size, m.product_material,
       m.product_description, m.product_price::numeric, m.product_quantity::integer,
       m.product_rating::numeric, m.product_reviews::integer,
       to_date(m.product_release_date, 'MM/DD/YYYY'),
       to_date(m.product_expiry_date, 'MM/DD/YYYY')
FROM mock_data AS m
JOIN dim_product_category AS c ON c.category_name = m.product_category;

INSERT INTO dim_customer (
    first_name, last_name, age, email, country, postal_code, pet_type, pet_name, pet_breed
)
SELECT customer_first_name, customer_last_name, customer_age::integer, customer_email,
       customer_country, customer_postal_code, customer_pet_type, customer_pet_name, customer_pet_breed
FROM mock_data;

INSERT INTO dim_seller (first_name, last_name, email, country, postal_code)
SELECT seller_first_name, seller_last_name, seller_email, seller_country, seller_postal_code
FROM mock_data;

INSERT INTO dim_store (store_name, location, city, state, country, phone, email)
SELECT store_name, store_location, store_city, store_state, store_country, store_phone, store_email
FROM mock_data;

INSERT INTO dim_supplier (supplier_name, contact, email, phone, address, city, country)
SELECT supplier_name, supplier_contact, supplier_email, supplier_phone,
       supplier_address, supplier_city, supplier_country
FROM mock_data;

INSERT INTO dim_date (sale_date, year, month, day)
SELECT sale_day, EXTRACT(YEAR FROM sale_day), EXTRACT(MONTH FROM sale_day), EXTRACT(DAY FROM sale_day)
FROM (
    SELECT DISTINCT to_date(sale_date, 'MM/DD/YYYY') AS sale_day
    FROM mock_data
) AS dates;

INSERT INTO fact_sale (
    source_file, source_id, customer_id, seller_id, product_id,
    store_id, supplier_id, sale_date, sale_quantity, sale_total_price
)
SELECT m.source_file, m.id, c.customer_id, s.seller_id, p.product_id,
       st.store_id, su.supplier_id, d.sale_date, m.sale_quantity::integer, m.sale_total_price::numeric
FROM mock_data AS m
JOIN dim_customer AS c ON c.email = m.customer_email
JOIN dim_seller AS s ON s.email = m.seller_email
JOIN dim_product AS p ON (p.source_file, p.source_id) = (m.source_file, m.id)
JOIN dim_store AS st ON st.email = m.store_email
JOIN dim_supplier AS su ON su.email = m.supplier_email
JOIN dim_date AS d ON d.sale_date = to_date(m.sale_date, 'MM/DD/YYYY');

COMMIT;
