---Netflix Project

drop table if exists Netflix;
create table Netflix(
show_id varchar(10),
type varchar(500),
title varchar(500),
director varchar(500),
casts varchar(1000),
country varchar(500),
date_added varchar(500),
release_year int,
rating varchar(500),
duration varchar(500),
listed_in varchar(500),
description varchar(1000)
);


---Check the dataset
select*from Netflix;



---Check all rows are imported
select
count(*) as total_content
from Netflix

---Total distinct Columns
select 
distinct type
from Netflix