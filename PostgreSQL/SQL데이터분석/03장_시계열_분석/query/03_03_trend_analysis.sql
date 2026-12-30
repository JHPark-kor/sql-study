

-- 3.3 데이터 트렌드 분석
-- 목적: 데이터의 트렌드(추세)를 파악하고 다양한 '시계열 분석 기법'을 익힘

-- DB - 스키마 내 Table 생성 및 csv 파일 적재
DROP TABLE IF EXISTS retail_sales;
CREATE TABLE retail_sales
(
sales_month date
,naics_code varchar
,kind_of_business varchar
,reason_for_null varchar
,sales decimal
)
;

COPY retail_sales FROM 'us_retail_sales.csv' DELIMITER ',' CSV HEADER;


-- (1) 간단한 트렌드
SELECT SALES_MONTH
, SALES
FROM RETAIL_SALES
WHERE kind_of_business = 'Retail and food services sales, total'
ORDER BY 1
;

SELECT DATE_PART('YEAR', SALES_MONTH) AS sales_year
, sum(sales) as sales
FROM retail_sales
WHERE kind_of_business = 'Retail and food services sales, total'
GROUP BY 1
ORDER BY 1
;


SELECT DATE_PART('MONTH', SALES_MONTH) AS SALES_MONTH
, AVG(SALES) AS AVG_SALES
FROM RETAIL_SALES
WHERE KIND_OF_BUSINESS = 'Retail and food services sales, total'
GROUP BY 1
ORDER BY 1
;

-- (2) 요소비교
SELECT DATE_PART('YEAR', SALES_MONTH) AS sales_year
, KIND_OF_BUSINESS
, SUM(SALES) AS sales
FROM RETAIL_SALES
WHERE KIND_OF_BUSINESS IN ('Book stores', 'Sporting godds stores', 'Hobby, toy, and game stores')
GROUP BY 1, 2
ORDER BY 1, 2
;

SELECT SALES_MONTH,
KIND_OF_BUSINESS,
SALES
FROM RETAIL_SALES
WHERE KIND_OF_BUSINESS IN ('Men''s clothing stores', 'Women''s clothing stores')
ORDER BY 1, 2
;

SELECT DATE_PART('YEAR', SALES_MONTH) AS YEAR,
KIND_OF_BUSINESS,
SUM(SALES) AS SALES
FROM RETAIL_SALES
WHERE KIND_OF_BUSINESS IN ('Men''s clothing stores', 'Women''s clothing stores')
GROUP BY 1, 2
ORDER BY 1, 2
;

SELECT DATE_PART('YEAR', SALES_MONTH) AS SALES_YEAR,
SUM(CASE WHEN KIND_OF_BUSINESS = 'Women''s clothing stores'
		THEN SALES
		END) AS womens_sales,
SUM(CASE WHEN KIND_OF_BUSINESS = 'Men''s clothing stores'
	THEN SALES
	END) AS mens_sales
FROM RETAIL_SALES
WHERE KIND_OF_BUSINESS IN ('Men''s clothing stores', 'Women''s clothing stores')
GROUP BY 1
ORDER BY 1
;

SELECT SALES_YEAR,
		WOMEN_SALES - MEN_SALES AS WOMEN_MINUS_MEN,
		MEN_SALES - WOMEN_SALES AS MEN_MINUS_WOMEN
FROM (
	SELECT DATE_PART('YEAR', SALES_MONTH) AS SALES_YEAR,
	SUM(CASE WHEN KIND_OF_BUSINESS = 'Women''s clothing stores'
			THEN SALES
			END) AS WOMEN_SALES,
	SUM(CASE WHEN KIND_OF_BUSINESS = 'Men''s clothing stores'
			THEN SALES
			END) AS MEN_SALES
	FROM RETAIL_SALES
	WHERE KIND_OF_BUSINESS IN ('Men''s clothing stores', 'Women''s clothing stores')
	and sales_month <= '2019-12-01'
	GROUP BY 1
) A
ORDER BY 1
;


SELECT DATE_PART('YEAR', SALES_MONTH) AS SALES_YEAR,
SUM(CASE WHEN KIND_OF_BUSINESS = 'Women''s clothing stores'
	THEN SALES
	END) 
	- 
	SUM(CASE WHEN KIND_OF_BUSINESS = 'Men''s clothing stores'
	THEN SALES
	END)
	AS WOMEN
FROM RETAIL_SALES
WHERE KIND_OF_BUSINESS IN ('Men''s clothing stores', 'Women''s clothing stores')
AND SALES_MONTH <= '2019-12-01'
GROUP BY 1
ORDER BY 1
;

SELECT DATE_PART('YEAR', SALES_MONTH) AS SALES_YEAR,
SUM(CASE WHEN KIND_OF_BUSINESS = 'Women''s clothing stores'
		THEN SALES
		END)
/
SUM(CASE WHEN KIND_OF_BUSINESS = 'Men''s clothing stores'
		THEN SALES
		END)
AS RATIO_WOMEN_MEN
FROM RETAIL_SALES
WHERE KIND_OF_BUSINESS IN ('Men''s clothing stores', 'Women''s clothing stores')
AND SALES_MONTH <= '2019-12-01'
GROUP BY 1
ORDER BY 1
;

SELECT SALES_YEAR,
(WOMENS_SALES / MENS_SALES -1) * 100 AS WOMENS_PCT_OF_MENS
FROM
(
	SELECT DATE_PART('YEAR', SALES_MONTH) AS SALES_YEAR,
	SUM(CASE WHEN KIND_OF_BUSINESS = 'Women''s clothing stores'
	THEN SALES
	END) AS WOMENS_SALES,
	SUM(CASE WHEN KIND_OF_BUSINESS = 'Men''s clothing stores'
	THEN SALES
	END) AS MENS_SALES
	FROM RETAIL_SALES
	WHERE KIND_OF_BUSINESS IN ('Men''s clothing stores', 'Women''s clothing stores')
	and SALES_MONTH <= '2019-12-01'
	GROUP BY 1
) A
ORDER BY 1
;

-- (3) 전체 대비 비율 계산
SELECT SALES_MONTH
,KIND_OF_BUSINESS
,SALES * 100 / TOTAL_SALES AS PCT_TOTAL_SALES
FROM
(
	SELECT A.SALES_MONTH, A.KIND_OF_BUSINESS, A.SALES
	,SUM(B.SALES) AS TOTAL_SALES
	FROM RETAIL_SALES A
	JOIN RETAIL_SALES B ON A.SALES_MONTH = B.SALES_MONTH
	AND B.KIND_OF_BUSINESS IN ('Men''s clothing stores', 'Women''s clothing stores')
	WHERE A.KIND_OF_BUSINESS IN ('Men''s clothing stores', 'Women''s clothing stores')
	GROUP BY 1, 2, 3
) AA
ORDER BY 1, 2
;


SELECT SALES_MONTH, KIND_OF_BUSINESS, SALES,
SALES / TOTAL_SALES * 100 AS PCT_TOTAL_SALES
FROM
(SELECT A.SALES_MONTH, A.KIND_OF_BUSINESS, A.SALES, SUM(B.SALES) AS TOTAL_SALES
FROM RETAIL_SALES AS A
JOIN RETAIL_SALES AS B ON (A.SALES_MONTH = B.SALES_MONTH 
	AND B.KIND_OF_BUSINESS IN ('Men''s clothing stores', 'Women''s clothing stores'))
WHERE A.KIND_OF_BUSINESS IN ('Men''s clothing stores', 'Women''s clothing stores')
GROUP BY 1, 2, 3
)
ORDER BY 1, 2
;


select *
from retail_sales
limit 10;

select sales_month, kind_of_business, sum(sales) as month_sales_sum
from retail_sales
where kind_of_business in ('Men''s clothing stores', 'Women''s clothing stores')
group by 1, 2
order by 1, 2
;

-- 남성, 여성 의류 별 월별 합계 내 비중
select a.sales_month, a.kind_of_business, a.sales, sum(b.sales)
from retail_sales as a
join retail_sales as b on a.sales_month = b.sales_month 
and b.kind_of_business in ('Men''s clothing stores', 'Women''s clothing stores')
where a.kind_of_business in ('Men''s clothing stores', 'Women''s clothing stores')
group by 1, 2, 3
limit 10;


select sales_month, kind_of_business, sales, 
sales / total_sales * 100 as sales_pct
from
(
select a.sales_month, a.kind_of_business, a.sales, sum(b.sales) as total_sales
from retail_sales as a
join retail_sales as b on (a.sales_month = b.sales_month 
	and
	b.kind_of_business in ('Men''s clothing stores', 'Women''s clothing stores'))
where a.kind_of_business in ('Men''s clothing stores', 'Women''s clothing stores')
group by 1, 2, 3
)
order by 1, 2
;

select sales_month, kind_of_business, sales, sales / sum(sales) over (partition by sales_month) * 100 as sales_month_pct
from retail_sales
where kind_of_business in ('Men''s clothing stores', 'Women''s clothing stores')
order by 1, 2
;

select sales_month, kind_of_business, sales
from retail_sales
where kind_of_business in ('Men''s clothing stores', 'Women''s clothing stores')
order by 1, 2
;

select sales_month, 
kind_of_business, 
sales, 
sales / sum(sales) over (partition by kind_of_business) as sales_kind_pct
from retail_sales
where kind_of_business in ('Men''s clothing stores', 'Women''s clothing stores')
order by 1, 2
;


-- 업종별 연매출 대비 월간 매출 비율
select sales_month, kind_of_business, sales, sum(sales) over (partition by date_part('year', sales_month), kind_of_business) as sum_sales_yearly
,sales / sum(sales) over (partition by date_part('year', sales_month), kind_of_business) * 100 as pct_sales_yearly
from retail_sales
where kind_of_business in ('Men''s clothing stores', 'Women''s clothing stores')
group by 1, 2, 3
order by 1, 2
;

select sales_month, kind_of_business, sales, yearly_sales
, round(sales / yearly_sales * 100, 2)as pct_sales_yearly
from 
(
select a.sales_month, a.kind_of_business, a.sales
, sum(b.sales) as yearly_sales
from retail_sales as a
join retail_sales as b on date_part('year', a.sales_month) = date_part('year', b.sales_month)
	and a.kind_of_business = b.kind_of_business
	and b.kind_of_business in ('Men''s clothing stores', 'Women''s clothing stores')
where a.kind_of_business in ('Men''s clothing stores', 'Women''s clothing stores')
group by 1, 2, 3
)
order by 1, 2
;


-- 시계열 데이터 인덱싱 
select sales_year,
	sales,
	first_value(sales) over (order by sales_year)
from
(
select date_part('year', sales_month) as sales_year,
	sum(sales) as sales
from retail_sales
where kind_of_business = 'Women''s clothing stores'
group by 1
) a
order by 1
;

select sales_year, sales, round((sales / first_value(sales) over (order by sales_year desc) -1) *100, 3) as pct_from_index
from
(select date_part('year', sales_month) as sales_year
	, sum(sales) as sales
from retail_sales
where kind_of_business = 'Women''s clothing stores'
group by 1
) as a
order by 1
;


select sales_year,
	kind_of_business,
	sales,
	round((sales / first_value(sales) over (partition by kind_of_business order by sales_year) - 1) * 100, 3) as pct_sales_index
from
	(
		select date_part('year', sales_month) as sales_year,
			kind_of_business,
			sum(sales) as sales
		from retail_sales
		where kind_of_business in ('Men''s clothing stores', 'Women''s clothing stores')
			and sales_month <= '2019-12-31'
		group by 1, 2
	) a
order by 1, 2
;


-- 시간 윈도우 롤링
