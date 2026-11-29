# Write your MySQL query statement below
with cte as (
    select host_team, guest_team, (case when host_goals>guest_goals then 3
                                   when host_goals=guest_goals then 1
                                  else 0 end) as host_points, (case when host_goals<guest_goals then 3
                                  when host_goals=guest_goals then 1
                                  else 0 end) as guest_points
    from matches
),
cte_host as (select host_team, sum(host_points) as host_total
             from cte
             group by host_team
),
cte_guest as (select guest_team, sum(guest_points) as guest_total
             from cte
             group by guest_team
)
select t.team_id, t.team_name, coalesce(h.host_total,0)+coalesce(g.guest_total,0) as num_points
from teams t
left join
cte_host h
on (t.team_id=h.host_team)
left join
cte_guest g
on (t.team_id=g.guest_team)
order by num_points desc, team_id

