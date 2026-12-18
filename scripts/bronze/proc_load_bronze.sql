/*
================================================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
================================================================================================
Script purpose:
	This stored procedure loads data into the 'bronze' schema from external CSV files.
	It performs the following actions:
		- truncates the bronze tables before loading data,
		- uses the 'BULK INSERT' command to load the data from CSV files to 'bronze' layer tables.
Parameters: 
	@base_path NVARCHAR(500) - path to the 'datasets' folder containing 'source_crm' and 'source_erp'.
Usage example:
	EXEC bronze.load_bronze @base_path = 'C:\Users\User\Downloads\sql-data-warehouse-project\datasets';
=================================================================================================
*/
CREATE OR ALTER PROCEDURE bronze.load_bronze
	@base_path NVARCHAR(500)
AS
BEGIN
	DECLARE @start_time DATETIME2, @end_time DATETIME2, @start_procedure DATETIME2;
	DECLARE @sql NVARCHAR(MAX);

	IF RIGHT(@base_path, 1) = '\'
		SET @base_path = LEFT(@base_path, LEN(@base_path) - 1);

	BEGIN TRY
		SET @start_procedure = SYSDATETIME();
		PRINT '====================';
		PRINT 'Loading Bronze Layer';
		PRINT '====================';

		PRINT '------------------';
		PRINT 'Loading CRM Tables';
		PRINT '------------------';

		SET @start_time = SYSDATETIME();
		PRINT '>> Truncating Table: bronze.crm_cust_info';
		TRUNCATE TABLE bronze.crm_cust_info;
		PRINT '>> Inserting Data into: bronze.crm_cust_info';
		SET @sql = N'
			BULK INSERT bronze.crm_cust_info
			FROM ''' + @base_path + N'\source_crm\cust_info.csv''
			WITH (
				FIRSTROW = 2,
				FIELDTERMINATOR = '','',
				TABLOCK
			);';
		EXEC sp_executesql @sql;
		SET @end_time = SYSDATETIME();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(millisecond, @start_time, @end_time) AS NVARCHAR) + ' ms';
		PRINT '------';

		SET @start_time = SYSDATETIME();
		PRINT '>> Truncating Table: bronze.crm_prd_info';
		TRUNCATE TABLE bronze.crm_prd_info;
		PRINT '>> Inserting Data into: bronze.crm_prd_info';
		SET @sql = N'
			BULK INSERT bronze.crm_prd_info
			FROM ''' + @base_path + N'\source_crm\prd_info.csv''
			WITH (
				FIRSTROW = 2,
				FIELDTERMINATOR = '','',
				TABLOCK
			);';
		EXEC sp_executesql @sql;
		SET @end_time = SYSDATETIME();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(millisecond, @start_time, @end_time) AS NVARCHAR) + ' ms';
		PRINT '------';

		SET @start_time = SYSDATETIME();
		PRINT '>> Truncating Table: bronze.crm_sales_details';
		TRUNCATE TABLE bronze.crm_sales_details;
		PRINT '>> Inserting Data into: bronze.crm_sales_details';
		SET @sql = N'
			BULK INSERT bronze.crm_sales_details
			FROM ''' + @base_path + N'\source_crm\sales_details.csv''
			WITH (
				FIRSTROW = 2,
				FIELDTERMINATOR = '','',
				TABLOCK
			);';
		EXEC sp_executesql @sql;
		SET @end_time = SYSDATETIME();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(millisecond, @start_time, @end_time) AS NVARCHAR) + ' ms';
		PRINT '------';

		PRINT '------------------';
		PRINT 'Loading ERP Tables';
		PRINT '------------------';

		SET @start_time = SYSDATETIME();
		PRINT '>> Truncating Table: bronze.erp_cust_az12';
		TRUNCATE TABLE bronze.erp_cust_az12;
		PRINT '>> Inserting Data into: bronze.erp_cust_az12';
		SET @sql = N'
			BULK INSERT bronze.erp_cust_az12
			FROM ''' + @base_path + N'\source_erp\CUST_AZ12.csv''
			WITH (
				FIRSTROW = 2,
				FIELDTERMINATOR = '','',
				TABLOCK
			);';
		EXEC sp_executesql @sql;
		SET @end_time = SYSDATETIME();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(millisecond, @start_time, @end_time) AS NVARCHAR) + ' ms';
		PRINT '------';

		SET @start_time = SYSDATETIME();
		PRINT '>> Truncating Table: bronze.erp_loc_a101';
		TRUNCATE TABLE bronze.erp_loc_a101;
		PRINT '>> Inserting Data into: bronze.erp_loc_a101';
		SET @sql = N'
			BULK INSERT bronze.erp_loc_a101
			FROM ''' + @base_path + N'\source_erp\LOC_A101.csv''
			WITH (
				FIRSTROW = 2,
				FIELDTERMINATOR = '','',
				TABLOCK
			);';
		EXEC sp_executesql @sql;
		SET @end_time = SYSDATETIME();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(millisecond, @start_time, @end_time) AS NVARCHAR) + ' ms';
		PRINT '------';

		SET @start_time = SYSDATETIME();
		PRINT '>> Truncating Table: bronze.erp_px_cat_g1v2';
		TRUNCATE TABLE bronze.erp_px_cat_g1v2;
		PRINT '>> Inserting Data into: bronze.erp_px_cat_g1v2';
		SET @sql = N'
			BULK INSERT bronze.erp_px_cat_g1v2
			FROM ''' + @base_path + N'\source_erp\PX_CAT_G1V2.csv''
			WITH (
				FIRSTROW = 2,
				FIELDTERMINATOR = '','',
				TABLOCK
			);';
		EXEC sp_executesql @sql;
		SET @end_time = SYSDATETIME();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(millisecond, @start_time, @end_time) AS NVARCHAR) + ' ms';
		PRINT '------';

		SET @end_time = SYSDATETIME();
		PRINT '==================================';
		PRINT '>> LOADING BRONZE LAYER SUCCEEDED; Procedure duration: ' + CAST(DATEDIFF(millisecond, @start_procedure, @end_time) AS NVARCHAR) + ' ms';
		PRINT '==================================';

	END TRY
	BEGIN CATCH
		PRINT '!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!';
		PRINT 'ERROR OCCURRED DURING LOADING BRONZE LAYER';
		PRINT '!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!';
		PRINT '==================================';
		PRINT 'ERROR MESSAGE: ' + ERROR_MESSAGE();
		PRINT '==================================';
		PRINT 'ERROR NUMBER: ' + CAST(ERROR_NUMBER() AS NVARCHAR);
		PRINT '==================================';
		PRINT 'ERROR STATE: ' + CAST(ERROR_STATE() AS NVARCHAR);
		PRINT '==================================';
	END CATCH
END;
GO
