create DATABASE food_delivery_db;
Use food_delivery_db;
select * from fooddelivery limit 10;


#1. Identify top-spending Customer:
select Customer_ID , round(sum(Final_Amount),2) as top_spending from fooddelivery 
group by Customer_ID 
order by sum(Final_Amount) desc limit 10;

#2.Analyze age group vs order group:
select customer_age_group, round(sum(order_value), 2) as total_order_value
from fooddelivery
group by customer_age_group
order by total_order_value desc;

#3.Weekend vs Weekday order pattern
select order_day, count(*) as total_orders
from fooddelivery
group by order_day
order by total_orders desc;

#4 . Monthly of revenge trend
select date_format(order_date, '%Y-%m') as month, round(sum(final_amount), 2) 
as total_revenue from fooddelivery
where order_status = 'delivered'
group by date_format(order_date, '%Y-%m')
order by month;

#'5 . Impact of discount on profit'
select Discount_Applied , count(*) as total_orders ,round(avg(Profit_Margin),2)
as ave_profit_margin from fooddelivery 
group by Discount_Applied order by Discount_Applied desc;  

#6 . High-revenue cities and cuisines
select City , Cuisine_Type , sum(Order_Value) as total_revenue from fooddelivery
group by city , Cuisine_Type order by total_revenue desc;

#7 . Average delivery time by  city 
select round(avg(Delivery_Time_Min),2) as avg_Delivery_time  , city from fooddelivery 
group by city  order by  avg_Delivery_time desc;

#8. Distance vs delivery delay analysis
select case when Distance_km < 5 then "0-5" WHEN Distance_km < 10 then "5-10" 
when Distance_km < 15 then "10- 15" else "15+" end as distance_range,
round(avg(Delivery_Time_Min),2) as avg_delivery_time from fooddelivery
group by distance_range
order by avg_delivery_time  desc ;

#9.Delivery rating vs delivery time
select delivery_rating, round(avg(delivery_time_min), 2) as average_delivery_time
from fooddelivery
where delivery_rating is not null
group by delivery_rating
order by delivery_rating desc;


#10 Top-Rated Restaurants
select Restaurant_Name , round(avg(Restaurant_Rating),2) 
as avg_restaurant_rating from fooddelivery
group by Restaurant_Name order by avg_restaurant_rating desc;

#11 Cancellation rate by restaurant
select Restaurant_Name , 
avg( case  when Order_Status= "Cancelled" then 1 else 0 end ) *100 AS cancellation_rate  from fooddelivery 
group by Restaurant_Name order by  cancellation_rate  desc limit 10;

#12 . Cuisine-wise Performance
select Cuisine_Type , sum (Final_Amount) as revenue from fooddelivery
group by Cuisine_Type  order  by  sum(Final_Amount) desc;

#13 .Peak hour demand analysis
select case when Peak_Hour = 1 then "Peak_hour" else "Non-peak_hour " end as  peak_hour_status,
count(*) as total_orders from fooddelivery 
group by peak_hour_status order by total_orders;

#14 .Payment mode preference
select Payment_Mode, count(*) as total_orders from fooddelivery
group by  Payment_mode order by  total_orders desc;

#15. Cancellation reason analysis
select cancellation_reason ,count(*) as total_cancellations
from fooddelivery
where order_status = 'cancelled'
group by cancellation_reason
order by total_cancellations desc;
 
KPI queries
 
#Total revenue
select sum(Final_Amount) as from fooddelivery;

#Average delivery time
select avg(Delivery_Time_Min) as avg_delivery_time from fooddelivery;

#Average delivery time
select avg( case  when Order_Status= "Cancelled" then 1 else 0 end ) *100 AS
cancellation_rate  from fooddelivery; 

#Average delivery rating
select avg(Delivery_Rating)  as average_delivery_rating from fooddelivery;

#Average profit margin
select avg(Profit_Margin_Percentage) as profit_margin from fooddelivery;

#Total orders
select count(*) as total_orders
from fooddelivery;

#Average order value
select round(avg(final_amount), 2) as average_order_value
from fooddelivery
where order_status = 'delivered';
