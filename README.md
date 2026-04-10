#### dbt Ecommerce Project


### Overview
This project is a small end-to-end dbt pipeline built on an ecommerce dataset (Kaggle Olist).

The goal was to understand how to structure a dbt project from raw data to business-ready models, including testing and documentation.

------

### Setup
- Source: CSV files (orders, customers, order_items, products)
- Warehouse: Snowflake (trial)
- Transformation: dbt

------

### Project structure

- staging layer: basic cleaning and renaming of raw tables
- marts layer:
  - fact table: order items (fct_order_items)
  - dimension: customers (dim_ecommerce_customers)
  - aggregates:
    - customer_revenue
    - product_revenue
    - monthly_revenue

------

### Testing

Used generic dbt tests:
- not_null
- unique
- relationships

Main idea:
start with generic tests as a foundation, and only use more specific tests if really needed.

------

### How to run
dbt build --select ecommerce

------


### Notes

This project was built as part of learning dbt fundamentals.
Focus was on understanding layering (staging ? marts), refs, and testing rather than covering all edge cases.





### Author
Dr. Mahsa Ghaempanah
Data Scientist & Software Engineer (Python, SQL, ML, Cloud/AWS)

