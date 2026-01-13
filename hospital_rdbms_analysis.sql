show databases;
use hospital_rdbms;
show tables;
select * from appointment;
select * from doctor;
select * from medication;
select * from patient;
select * from prescription;
select * from speciality;

select name, gender,state_code as state from patient;

select d.doctor_id, d.name as doctor_name, s.name as speciality 
from doctor d left join speciality s 
on d.speciality_id = s.speciality_id 
where s.name = "Cardiology";

select * from appointment where status="Completed";

select * from patient where name like "_a%";

select * from doctor where phone_number like "%04%";

select a.appointment_date, p.name as patient_name, d.name as doctor_name
from appointment a inner join patient p on a.patient_id = p.patient_id 
inner join doctor d on a.doctor_id = d.doctor_id;

select d.doctor_id, d.name as doctor_name, s.name as speciality_name 
from doctor d inner join speciality s on d.speciality_id = s.speciality_id;

select a.appointment_id, a.appointment_date, m.name as medication_name
from appointment a inner join prescription p on a.appointment_id = p.appointment_id
inner join medication m on p.medication_id = m.medication_id;

select state_code as state , count(*) as number_of_patients 
from patient 
group by state_code
order by number_of_patients desc;

select d.name as doctor_name, count(a.patient_id) as total_patients_handled 
from doctor d inner join appointment a 
on d.doctor_id = a.doctor_id
group by doctor_name
order by total_patients_handled desc;

select d.name as doctor_name, count(a.appointment_id) as total_appointments 
from doctor d inner join appointment a 
on d.doctor_id = a.doctor_id
group by doctor_name
having total_appointments > 5;

select state_code as state, count(patient_id) as total_patients
from patient 
group by state
having total_patients > 10
order by total_patients desc;

select distinct a.patient_id, p1.name as patient_name, p.prescription_id 
from appointment a left join prescription p on a.appointment_id = p.appointment_id 
inner join patient p1 on a.patient_id = p1.patient_id
where p.prescription_id is null;

select 
	d.doctor_id, 
    d.name as doctor_name, 
    count(a.appointment_id) as total_appointments, 
    dense_rank() over (order by count(a.appointment_id) desc) as rank_appointment 
from doctor d 
left join appointment a on d.doctor_id = a.doctor_id
group by d.doctor_id, d.name
order by rank_appointment;

select
	m.medication_id, 
    m.name as medication_name, 
    count(p.prescription_id) as times_prescribed
from medication m
join prescription p on m.medication_id = p.medication_id
group by m.medication_id, m.name
order by times_prescribed desc
limit 1;
