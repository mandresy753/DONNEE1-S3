--Afficher l’id, first_name, last_name des employés qui n’ont pas d’équipe. 
select id, first_name, last_name 
from employee 
left join team 
on employee.team_id = team.id; 
where team.id is null

--Afficher l’id, first_name, last_name des employés qui n’ont jamais pris de congé de leur vie.
select id, first_name, last_name 
from employee 
left join leave
on employee.leave_id = leave.id
where leave.id is null

--Afficher les congés de tel sorte qu’on voie l’id du congé, 
--le début du congé, la fin du congé, le nom & prénom de l’employé 
--qui prend congé et le nom de son équipe.
select id, start_date, end_date, employee.first_name, employee.last_name, team.name
from leave
inner join employee on employee.id = leave.employee_id
left join team on employee.team_id = team.id;

--Affichez par le nombre d’employés
-- par contract_type, vous devez afficher 
--le type de contrat, et le nombre d’employés associés.

select contract_type, count(*) as nb_employees
 from employee
group by contract_type;

--Afficher le nombre d’employés en congé aujourd'hui. 
--La période de congé s'étend de start_date inclus jusqu’à end_date inclus.
select count(*) as nb_employes_en_conge
from leave
where current_date between start_date AND end_date;

--Afficher l’id, le nom, le prénom de tous les employés + le nom de leur équipe qui sont en congé aujourd’hui. 
--Pour rappel, la end_date est incluse dans le congé, l’employé ne revient que le lendemain. 
select e.id, e.first_name, e.last_name, t.name as team_name
from employee e
left join team t on e.team_id = t.id
join leave l on e.id = l.employee_id
where current_date between l.start_date and l.end_date;
