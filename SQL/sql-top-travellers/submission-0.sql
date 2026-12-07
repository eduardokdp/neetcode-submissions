-- Write your query below
select u.name, COALESCE(SUM(r.distance), 0) as total_dist
from users u
join rides r on r.id = u.id
group by u.id, u.name
order by total_dist desc, u.name asc;