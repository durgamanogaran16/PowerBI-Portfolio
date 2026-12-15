use `final_project`;

select * from retail_sales_final_6; 
select count(*) from retail_sales_final_6;

#1.Products generating the most revenue
select ProductID,sum(Price) as total_price from retail_sales_final_6 group by ProductID order by total_price desc LIMIT 15;  

#1.Best-selling items by volume 
select ProductID,sum(Quantity) as total_quantity from retail_sales_final_6 group by ProductID order by total_quantity desc LIMIT 15;

#2. Monthly Sales Trend
select DATE_FORMAT(InvoiceDate, '%Y-%m') as Months,SUM(Price) as total_price from retail_sales_final_6 group by Months order by Months;

#2. Sales by Month Across Years
select month(InvoiceDate) as Months,sum(Price) as total_price from retail_sales_final_6 group by Months order by total_price desc;

#3. High Value customers
select CustomerID, count(distinct InvoiceNo) as No_of_orders,sum(Price) as money_spent from retail_sales_final_6 group by CustomerID order by money_spent desc LIMIT 15;

#3. customer segmentation
select CustomerID, count(distinct InvoiceNo) as No_of_orders,sum(Price) as money_spent,
case when sum(Price)>50000 Then 'High-Value customers'
     when sum(Price)>40000 Then 'Middle-Value customers'
     else 'Low-Value customers'
     end as CustomerSegment
 from retail_sales_final_6 group by CustomerID ;


#3.frequently ordered customers
select CustomerID, count(distinct InvoiceNo) as No_of_orders from retail_sales_final_6 group by CustomerID having No_of_orders>100 order by No_of_orders desc LIMIT 15;

#3. customers not returned back
select CustomerID, count(distinct InvoiceNo) as No_of_orders from retail_sales_final_6 group by CustomerID having No_of_orders=1 order by No_of_orders desc ;


