# Gold Layer Data Catalog

## gold.dim_customers

**Purpose:** This view shows customer details.

| Column Name | Data Type | Description |
| :--- | :---: | :--- |
| customer_key | BIGINT | Surrogate key uniquely identifying a customer record in the dimension table |
| customer_id | INT | Unique numerical identifier assigned to each customer |
| customer_number | NVARCHAR | Alphanumeric identifier representing the customer, used for tracking and referencing |
| first_name | NVARCHAR | The customer's first name |
| last_name | NVARCHAR | The customer's last name |
| country | NVARCHAR | The customer's country (e.g. 'United States') |
| marital_status | NVARCHAR | The marital status of the customer (e.g. 'Single', 'Married') |
| gender | NVARCHAR | The customer's gender (e.g. 'Male', 'Female', 'n/a') |
| birthdate | DATE | The customer's birth date, as YYYY-MM-DD |
| create_date | DATE | The date when the customer was created in the system |

## gold.dim_products

**Purpose:** This view shows product details.

| Column Name | Data Type | Description |
| :--- | :---: | :--- |
| product_key | BIGINT | Surrogate key uniquely identifying a product record in the dimension table |
| product_id | INT | Unique numerical identifier assigned to each product |
| product_number | NVARCHAR | Alphanumeric identifier representing the product, used for tracking and referencing |
| product_name | NVARCHAR | The product's name |
| category_id | NVARCHAR | The ID of the product's category, giving information about both category and subcategory (e.g. 'BI_MB' and 'BI_RB' representing Mountain Bikes and Road Bikes) |
| category | NVARCHAR | The product's category name |
| subcategory | NVARCHAR | The product's subcategory name |
| maintenance | NVARCHAR | Indicates whether the product requires maintenance (e.g., 'Yes', 'No') |
| cost | INT | The product's cost |
| product_line | NVARCHAR | The specific product line |
| start_date | DATE | The date when the product became available for sale |

## gold.fact_sales

**Purpose:** This view shows sales data for BI.

| Column Name | Data Type | Description |
| :--- | :---: | :--- |
| order_number | NVARCHAR | A unique alphanumeric identifier for each sales order |
| product_key | BIGINT | Surrogate key linking the order to the product dimension table |
| customer_key | BIGINT | Surrogate key linking the order to the customer dimension table |
| order_date | DATE | The date when the order was placed |
| ship_date | DATE | The date when the order was shipped |
| due_date | DATE | The date when the order payment was due |
| sales_amount | INT | The total value of the sale for the line item |
| quantity | INT | The number of units of the product ordered for the line item |
| price | INT | The price per unit of the product for the line item |


