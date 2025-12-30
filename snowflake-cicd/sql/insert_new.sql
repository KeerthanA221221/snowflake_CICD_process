INSERT INTO EDW_DEV.CURATED.REGION_INFO_NEW (REGION_ID, REGION_NAME, COUNTRY, CONTINENT, TIMEZONE, ACTIVE_FLAG, CREATED_DATE)
VALUES
(1, 'North America East', 'USA', 'North America', 'EST', 'Y', CURRENT_DATE),
(2, 'North America West', 'USA', 'North America', 'PST', 'Y', CURRENT_DATE),
(3, 'Canada Central', 'Canada', 'North America', 'CST', 'Y', CURRENT_DATE),
(4, 'South America East', 'Brazil', 'South America', 'BRT', 'Y', CURRENT_DATE),
(5, 'Europe West', 'Germany', 'Europe', 'CET', 'Y', CURRENT_DATE),
(6, 'Europe North', 'Sweden', 'Europe', 'CET', 'Y', CURRENT_DATE),
(7, 'Asia South', 'India', 'Asia', 'IST', 'Y', CURRENT_DATE),
(8, 'Asia East', 'Japan', 'Asia', 'JST', 'Y', CURRENT_DATE),
(9, 'Australia East', 'Australia', 'Oceania', 'AEST', 'Y', CURRENT_DATE),
(10, 'Middle East', 'UAE', 'Asia', 'GST', 'N', CURRENT_DATE);