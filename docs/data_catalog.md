# Gold Layer Data Catalog

## gold.dim_customers
-**Purpose:** This view shows customer details
| *Column Name* | *Data Type* | *Description* |
| :--- | :---: | ---: |
| customer_key | BIGINT | Surrogate key uniquely identyfing customer record in dimension table |
| customer_id | INT | Unique numerical identifyer assigned to each customer |
| customer_number | NVARCHAR | Alphanumeric identifyer representing the customer, used for tracking and referencing |
| first_name | NVARCHAR | The customer's first name |
| last_name | NVARCHAR | The customer's last name |
| country | NVARCHAR | The customer's country (e.g. 'United States') |
| marital_status | NVARCHAR | The marital status of the customer (e.g. 'Single', 'Married') |
| gender | NVARCHAR | The customer's gender (e.g. 'Male', 'Female', 'n/a') |
| birthdate | DATE | The customer's birth date, as YYYY-MM-DD |
| create_date | DATE | The date when the customer was created in the system |

## gold.dim_products
-**Purpose:** This view shows prooducts details
| *Column Name* | *Data Type* | *Description* |
| :--- | :---: | ---: |
| product_key | BIGINT | Surrogate key uniquely identyfing product record in dimension table |
| product_id | INT | Unique numerical identifyer assigned to each product |
| product_number | NVARCHAR | Alphanumeric identifyer representing the product, used for tracking and referencing |
| product_name | NVARCHAR | The products's name |
| category_id | NVARCHAR | The id of the product's category, giving information about botth category and subcategory (e.g.  BI_MB and BI_RB representing respectively Mountain Bikes and Road Bikes |
| category | NVARCHAR | The product's category name |
| subcategory | NVARCHAR | The product's subcategory name |
| maintenance | NVARCHAR | Informs whether the product requires maintenance (e.g., 'Yes', 'No'). |
| cost | INT | The products's cost |
| product_line | NVARCHAR | The specific product line |
| start_date | DATE | The date when the product became available for sale |
