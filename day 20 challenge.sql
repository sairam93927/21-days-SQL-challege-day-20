select service, week,patients_admitted, sum(patients_admitted) over (partition by service order by week) 
as cumulative_admissions, round( avg(patient_satisfaction) over( partition by service order by week rows between 
2 preceding and current row ), 1 ) as moving_avg_satisfaction, patients_admitted -
     (select avg(patients_admitted)
        from services_weekly sw2
        where sw2.service = sw.service
    ) as diff_from_service_avg

from services_weekly sw
where week between 10 and 20
order by service, week;
