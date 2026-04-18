
--------------------------------------------------------------
--> MYNTRA SALES ANALYSIS
--------------------------------------------------------------
--0.Data Overview
select * from myntra_sales


--1.Data Cleaning: Removing Duplicate Records
select distinct * from myntra_sales

--2.Feature Engineering: Calculating Discount Amount
select *, (MRP - price) as [Discount Amount] from myntra_sales

--3.Filtering High-Performing Products (Ratings & Discounts)
select * from myntra_sales
where ratings > 4 and discount_percent > 30

--4.Unique Brand Identification
select distinct brand_name from myntra_sales

--5.Sorting Products by Ratings (Descending Order)
select * from myntra_sales
order by ratings desc

--6.Brand-Based Filtering using IN Clause
select * from myntra_sales
where brand_name in ('Nike','Puma')

--7.Price Range Analysis using BETWEEN
select * from myntra_sales
where price between 500 and 2000
order by price desc

--8.Product Search using LIKE (Keyword: Jeans)
select * from myntra_sales
where pants_description like '%Jeans%'

--9.Brand-Level Performance Analysis (Aggregation)
select 
	brand_name [Brand],
	count(*) as [Total Products],
	avg(ratings) as [Avg Rating],
	sum(number_of_ratings) as [Total Engagement]
from myntra_sales
group by brand_name
order by [Total Products] desc

--10.Brand Pricing & Discount Analysis
select 
	brand_name [Brand],
	avg(Price) as [Avg Price],
	avg(discount_percent) as [Avg Dsicount]
from myntra_sales
group by brand_name

--11.Identifying Top Brands using HAVING Clause
select 
	brand_name [Brand],
	avg(ratings) as [Avg Rating]
from myntra_sales
group by brand_name
having avg(ratings) > 4
order by [Avg Rating] desc

--12.Product Categorization using CASE Statement
select pants_description,
case 
	when ratings >= 4 then 'Top Rated'
	when ratings >= 3 then 'Average'
	else 'Low Rated'
end as [Rating Category]
from myntra_sales

--13.Identifying Top Product per Brand (Advanced Self Join)
select A. * from myntra_sales A
left join myntra_sales B on A.brand_name = B.brand_name
	and (A.ratings < B.ratings or A.ratings = B.ratings) 
	and (A.number_of_ratings < B.number_of_ratings)
where B.brand_name is null

--14.Advanced Product Segmentation using Nested CASE
select pants_description,
case
	when ratings >= 4 then
		case
			when discount_percent > 0.40 then 'High Rated & High Discount'
			else 'High Rated'
		end
	else 'Others'
end as [Category]
from myntra_sales

--15.Top 10 Most Engaged Products (Top N Analysis)
select top 10 brand_name,pants_description,number_of_ratings
from myntra_sales m
order by number_of_ratings desc

--16.Subquery Analysis
--(i)Products Above Average Ratings
select * from myntra_sales
where ratings > (
	select avg(ratings) from myntra_sales
)

--(ii)Products Above Average Price
select * from myntra_sales
where price > (
	select avg(price) from myntra_sales
)

--17.Key Business Insights
--> High-rated products with high discounts drive more engagement
--> Certain brands dominate in product count but not in ratings
--> Mid-price range products have higher customer interaction







