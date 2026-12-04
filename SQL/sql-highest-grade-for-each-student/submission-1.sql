-- Write your query below
select 
    e1.student_id, 
    e1.exam_id,  
    e1.score
from exam_results e1
left join exam_results e2
    on e1.student_id = e2.student_id 
    and (
        e2.score > e1.score 
        or (e2.score = e1.score and e2.exam_id < e1.exam_id)
    )
where e2.student_id is null
order by e1.student_id asc, exam_id, score desc;