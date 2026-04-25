----Business Statement
---1.Count the number of movies vs TV shows
---2.Find the most common rating for movies and TV shows
---3.List all movies released in a specific year
---4.find the top 5 countries with the most content on Netflix
---5.Identify the longest movie or TV show duration 
---6.Find content added in the last 5 years
---7.Find all the movie/TV shows by director 'Rajiv Chilka'
---8.List all TV shows with more than 5 seasons
---9.Count the number of content items in each genre
---10.Find the each year and the  average number of content produced in a india country, return top 5 year wit highest avg content release
---11.List all movies that are documentaries
---12.Find all content without a director
---13.Find how many movie actor'Salman Khan' appeared in last 10 years
---14.Find the top 10 actors who have appeared in the highest number of movies produced in
---15.Categorize the content based on 'Kill' and 'Voilence' in description field.Label content contaning these keywords as 'Bad' and all other content as 'Good'.Count how many items fall into each category



---1.Count the number of movies vs TV shows
select type, count(*) as total_count
from Netflix
group by type

---2.Find the most common rating for movies and TV shows
select type, rating, count(*) as Most_Rated
from Netflix
group by 1,2
order by Most_Rated desc
limit 1

---3.List all movies released in a specific year(2020)
select type, title 
from Netflix
where type = 'Movie' and
      release_year = 2020


---4.find the top 5 countries with the most content on Netflix
select 
unnest(string_to_array(country, ',')) as new_country,
count(show_id) as total_content
from Netflix
group by new_country
order by total_content desc
limit 5

---5.Identify the longest movie or TV show duration 
select title, duration
from Netflix
where type= 'Movie'
order by duration desc
limit 1

---6.Find content added in the last 5 years
select 
*
from Netflix
where to_date(date_added, 'Month DD YYYY') >= current_date - interval'5 years' 

---7.Find all the movie/TV shows by director 'Rajiv Chilka'
select *
from Netflix
where director like '%Rajiv Chilaka%'

---8.List all TV shows with more than 5 seasons
select * 
from Netflix
where type = 'TV Show' and
      duration > '5 Seasons'

---9.Count the number of content items in each genre
select unnest(string_to_array(listed_in, ',')) as genre,
count(show_id)
from Netflix
group by genre

---10.Find the each year and the  average number of content produced in a india country, return top 5 year wit highest avg content release

select 
extract(year from to_date(date_added, 'Month DD, YYYY'))  as Year,
count(*)
from Netflix
where country = 'India'
group by year

---11.List all movies that are documentaries
select
title
from Netflix
where listed_in like '%Documentaries%' and
      type = 'Movie' 

---12.Find all content without a director
select * 
from Netflix
where director is null


---13.Find how many movie actor'Salman Khan' appeared in last 10 years
select 
to_date(date_added, 'Month DD, YYYY') as date,
*
from Netflix
where type = 'Movie' and
      casts like '%Salman Khan%' and
	  date >=  current_date - interval'10 years' 

	  


	  
