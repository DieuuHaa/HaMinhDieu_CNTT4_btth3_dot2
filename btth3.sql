use edu_pro;
-- 1
select t.full_name as ten_gv, count(c.id) as so_luong_khoa_hoc
from teachers t
left join courses c on t.id = c.teacher_id
group by t.id, t.full_name;
-- 2
select c.course_name, (count(e.student_id) * c.tuition_fee) as tong_doanh_thu
from courses c
left join enrollments e on c.id = e.course_id
group by c.id, c.course_name, c.tuition_fee;
-- 3
select s.full_name as ten_sv, count(e.course_id) as so_luong_mon_hoc
from students s
join enrollments e on s.id = e.student_id
group by s.id, s.full_name
having count(e.course_id) >= 3;
-- 4
select c.course_name, avg(e.score) as diem_tb
from courses c
join enrollments e on c.id = e.course_id
group by c.id, c.course_name
having avg(e.score) < 5.0;