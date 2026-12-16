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
