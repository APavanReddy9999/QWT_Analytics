{{
    config(
        materialized='incremental',
        unique_key=['Order_ID', 'Line_No']    )
}}

WITH order_dates AS (
    SELECT
        OrderID,
        OrderDate
    FROM
        {{ source('qwt_raw', 'raw_orders') }}
),

stg_data AS (
    -- 2. Join order details with order dates
    SELECT
        d.OrderID AS order_id,      
        d.LineNo AS line_no,        
        o.OrderDate AS order_date,
        d.ProductID AS product_id,
        d.Quantity,
        d.UnitPrice,
        d.Discount
        -- Removed the trailing comma here
    FROM
        {{ source('qwt_raw', 'raw_orderdetails') }} d 
    INNER JOIN
        order_dates o ON d.OrderID = o.OrderID
)

SELECT * FROM stg_data

{% if is_incremental() %}

    -- 3. Filter for new or updated records based on the joined OrderDate
    WHERE order_date > ( 
        SELECT MAX(order_date)
        FROM {{ this }}
    )

{% endif %}