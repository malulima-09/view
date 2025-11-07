create database bd_view;
use bd_view;

create table funcionario(
cod int primary key auto_increment,
nome varchar(255),
especialidade varchar(255)
);

create table dependentes(
cod int primary key auto_increment,
nome varchar(255),
cod_func int,
foreign key(cod_func) references funcionario (cod)
);

Insert into funcionario(nome,especialidade) 
values('Maria Lima','Cardiologia'),
('Rafaela','Dermatologia'),
('João Pedro','Neurologia'),
('João Fernandes','Ortopedia'),
('Vitor Gabriel','Pediatria');
select * from funcionario;

Insert into dependentes(nome,cod_func)
values ('José', 1),
('Alice',2),
('Duda',3),
('Malu',4),
('Dulce',1);
select * from dependentes;

#criando uma view
create view Vw_lista_funcionarios as
select cod,nome,especialidade
from funcionario;

#executando uma view
select * from Vw_lista_funcionarios;

#2° exemplo
create view Vw_lista_dependentes as
select cod_func,nome
from dependentes;
select * from Vw_lista_dependentes;

#3° atividade -- funcionario sem especialidade
create view Vw_funcionario_sem_especialidade as
select cod,nome,especialidade
from funcionario
where especialidade is null;
select * from Vw_funcionario_sem_especialidade;

#4° atividade -- funcionario com o nome iniciando por "A"
create view Vw_funcionario_por_letra_A AS
select cod,nome,especialidade
from funcionario
where nome like'A%';
select * from Vw_funcionario_por_letra_A;

create view Vw_funcionario_por_letra_R AS
select cod,nome,especialidade
from funcionario
where nome like'R%';
select * from Vw_funcionario_por_letra_R;

#5° atividade funcionarios e dependentes
create view Vw_funcionarios_com_dependentes as
select f.nome as nome_funcionario, d.nome as nomes_dependentes
from funcionario f
inner join dependentes d
on f.cod = d.cod_func;
select * from Vw_funcionarios_com_dependentes;

#6° atividade mostrar o num de dependentes por funcionario
create view Vw_mostrar_num_de_dependentes_por_funcionario as
select f.nome as nome_funcionario, count(d.cod) as qtde_dependentes
from funcionario f
inner join dependentes d
on f.cod = d.cod_func
group by f.nome;
select * from  Vw_mostrar_num_de_dependentes_por_funcionario;




