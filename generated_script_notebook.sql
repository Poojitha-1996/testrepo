-- Databricks notebook source
-- Table Creation Script

    CREATE TABLE dwh.EDWSWR.fact_usg_R_CustID_M_TransactionDetails (
        
    cust_id INT COMMENT 'Customer ID',
    agent_id INT COMMENT 'Agent ID',
    bill_id INT COMMENT 'Bill ID',
    customer_name STRING COMMENT 'Name of the customer',
    agent_name STRING COMMENT 'Name of the agent',
    bill_amount DECIMAL(10, 2) COMMENT 'Amount of the bill',
    transaction_date TIMESTAMP COMMENT 'Date of the transaction',
    created_at TIMESTAMP COMMENT 'Record creation timestamp',
    updated_at TIMESTAMP COMMENT 'Record update timestamp'

    ) USING DELTA 
    TBLPROPERTIES ('tag' = 'mssdemo');
    

-- View Creation Scripts

        CREATE VIEW dwh.EDWSWV.fact_usg_R_CustID_M_TransactionDetails AS
        SELECT * FROM dwh.EDWSWR.fact_usg_R_CustID_M_TransactionDetails;
        COMMENT ON VIEW dwh.EDWSWV.fact_usg_R_CustID_M_TransactionDetails IS 'Wholesale view of the result table';
        

        CREATE VIEW dwh.EDWSRV.fact_usg_R_CustID_M_TransactionDetails AS
        SELECT * FROM dwh.EDWSWR.fact_usg_R_CustID_M_TransactionDetails;
        COMMENT ON VIEW dwh.EDWSRV.fact_usg_R_CustID_M_TransactionDetails IS 'Retail view of the result table';
        
