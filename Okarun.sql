drop database if exists Okarun;
create database Okarun;
use Okarun;
create table Emp(Id int auto_increment primary key not null,
				 Nom varchar(20) not null,
                 Correo varchar(40) not null,
                 Puesto varchar(40) not null,
                 Salario decimal(10,2) default 15900.70 not null,
                 Horario varchar(30) default '10:00Am-4:30Pm' not null,
                 Edad int default 25 not null,
                 NumTel bigint not null,
                 VacanPendi int default 75 not null
);
insert into Emp (Nom,Correo,Puesto,Salario,Horario,Edad,NumTel,VacanPendi) values
('Franco_Escamilla','Franca@gmail.com','IngeDeSoftware',default,default,37,5517312111,default),
('Fernanda_Moctezuma','Moc@yahoo.com','IngeDeConfiabilidad',17000.80,default,27,5517129105,95),
('Jesus_Quintero','Quintom@gmail.com','ArquiSolucionesEnLaNube',default,'9:00am-3:38pm',47,5557112001,90),
('Juana_Jimenez','Ana@yahoo.com','CientificaDeInvestigacion',18970.00,default,28,5396008555,83),
('Lucas_Addams','Lucas@gmail.com','CientificoDeInvestigacion',18900.00,default,28,5396008555,300),
('Lucy_Hernandez','Luz@gmail.com','ArquiSolucionesEnLaNube',default,default,29,5521005000,80),
('Homero_Adams','Homer@yahoo.com','GerenteDeCuentas',20000.50,default,33,5577121455,99),
('Morticia_Adams','Morti@yahoo.com','AnalistaDeMarketing',25000.00,default,24,5582123000,120),
('Homero_Fenix','Mark@gmail.com','ReclutadorDeTalento',default,default,27,5571122001,125),
('Felicia_Jimenez','Feli@gmail.com','ReclutadorDeTalento',8000.00,'10:30am-4:38pm',25,5589127201,75),
('Little_Cat','Cat@gmail.com','AnalistaFinanciero',70000.50,'9:30am-3:30pm',49,5500211185,default),
('Hermione_Potter','HP@yahoo.com','AdminDeCentroDeDatos',75000.90,'9:00am-3:00pm',29,5513100225,195),
('Harry_Grennger','HG@yahoo.com','AdminDeCentroDeDatos',64800.40,'9:00am-6:00pm',30,5518192055,245),
('Carlos_Trejo','Cts@gmail.com','SeguridadDeDatos',default,'8:30Am-6:30Pm',60,5518000654,275),
('Ichigo_Kurosaki','BLC@yahoo.com','SeguridadDeDatos',default,'2:00Pm-8:25Pm',18,5542444460,300);
describe Emp;
select * from Emp;
select * from Emp order by Salario asc, VacanPendi desc, Edad asc;
select * from Emp order by Salario desc, VacanPendi asc, Edad desc;
select max(Salario), min(VacanPendi),max(Edad) from Emp;
select min(Salario), max(VacanPendi),min(Edad) from Emp;
select avg(Salario), avg(VacanPendi), avg(Edad) from Emp;
select * from Emp where Edad < 37;
select * from Emp where Edad >= 37;
select * from Emp where VacanPendi < 195;
select * from Emp where VacanPendi >= 195;
select * from Emp where Salario < 18900.00;
select * from Emp where Salario >= 18900.00;
select * from Emp where Correo like '%gmail.com';
select * from Emp where Correo like '%yahoo.com';
select Puesto, count(*) from Emp group by Puesto;
update Emp set Salario = Salario + 100 where Id <=7;
select * from Emp;
delete from Emp where Edad > 39;
select * from Emp;
select * from Emp where Correo like '%gmail.com';
select * from Emp where Correo like '%yahoo.com';
select Nom, Edad,
case 
    when Edad < 30 then 'Eres_Menor_de_30'
    when Edad between 30 and 35 then 'Tienes_30'
    else 'Casi_tienes_40'
end as CategoriaEdad
from Emp;
select Nom, Salario,
case
    when Salario < 18000 then 'Bajo'
    when Salario between 18000 and 50000 then 'Medio'
    else 'Alto'
end as Nivel
from Emp;
select Nom, coalesce(Horario, 'Sin_Horario') as HorarioSeguro from Emp;
select Nom, coalesce(Salario, 0) as Salario_Ganado from Emp order by Salario_Ganado asc;
select Nom, coalesce(VacanPendi,0) as VacacionesSeguras from Emp order by VacacionesSeguras desc;
select Nom, coalesce(Edad, 0) as EdadDelEmpleado from Emp order by EdadDelEmpleado asc;
select Nom, coalesce(Id, 0) as IdDelEmpleado from Emp order by IdDelEmpleado desc;
select Puesto, count(*) from Emp group by Puesto;
select * from Emp where Correo like '%gmail.com';
select * from Emp where Correo like '%yahoo.com';
with SalariosMenores as(
select Nom, Salario
from Emp 
where Salario <18000
)
select * from SalariosMenores order by Salario desc;

with SalariosMayores as(
select Nom, Salario
from Emp 
where Salario >=18000
)
select * from SalariosMayores order by Salario asc;

with MenorCantidadDevaciones as(
select Nom, VacanPendi
from Emp 
where VacanPendi <125
)
select * from MenorCantidadDevaciones order by VacanPendi desc;

with MayorCantidadDevaciones as(
select Nom, VacanPendi
from Emp 
where VacanPendi >=125
)
select * from MayorCantidadDevaciones order by VacanPendi asc;

with MenoresDe30 as(
select Nom, Edad
from Emp 
where Edad <30
)
select * from MenoresDe30 order by Edad desc;

with MayoresDe30 as(
select Nom, Edad
from Emp 
where Edad >=30
)
select * from MayoresDe30 order by Edad asc;
select Nom, Salario,
rank()over(order by Salario asc) as RankingSalarioMenorAMayor from Emp;
select Nom, Salario,
rank()over(order by Salario desc) as RankingSalarioMayorAMenor from Emp;
select Nom, Edad,
rank()over(order by Edad desc) as RankingEdadMayorAMenor from Emp;
select Nom, Edad,
rank()over(order by Edad asc) as RankingEdadMenorAMayor from Emp;
select Nom, VacanPendi,
rank()over(order by VacanPendi desc) as RankingVacacionesMayorAMenor from Emp;
select Nom, VacanPendi,
rank()over(order by VacanPendi asc) as RankingVacacionesMenorAMayor from Emp;
select Nom, Puesto from Emp where Edad <=30
union
select Nom, Puesto from Emp where Edad >30;

select Nom, Edad from Emp where VacanPendi <125
union
select Nom, Edad from Emp where VacanPendi >=125;

select Nom, Salario from Emp where Salario <18000
union
select Nom, Salario from Emp where Salario >=18000;

select Nom, VacanPendi from Emp where Edad <30
union
select Nom, VacanPendi from Emp where Edad >=30;

create table Instalaciones(Id int auto_increment primary key not null,
						   Nom varchar(50) not null,
                           Ciudad varchar(25) not null,
                           Pais varchar(40) default 'Mexico' not null,
                           Tipo varchar(30) default'Oficinas',
                           Capacidad int default 70 not null,
                           FechaDeConstruccion varchar(30) not null,
                           Responsable varchar(10) not null,
                           Estado varchar(20) default'Activo' not null);
insert into Instalaciones(Nom,Ciudad,Pais,Tipo,Capacidad,FechaDeConstruccion,Responsable,Estado) values
('CampusCentral','CDMX',default,default,750,'2005-08-15','Jose',default),
('DataCenterNorte','Monterrey',default,'CentroDeDatos',70,'2010-04-22','Alexa','Mantenimiento'),
('HqCalifornia','SanFrancisco','EstadosUnidos',default,360,'2011-10-15','Robert',default),
('DataCenterTexas','Dallas','EstadosUnidos','CentroDeDatos',70,'2014-12-25','Gwen','Mantenimiento'),
('TorreAdministrativa','Guadalajara',default,'Administracion',250,'2009-12-25','Felipe',default),
('CampusCDMXSur','CDMX',default,default,70,'2020-11-12','Luisa','Mantenimiento'),
('CampusToronto','Toronto','Canada',default,260,'2023-08-25','Kate',default),
('CentroOperativoBerlin','Berlin','Alemania','Operaciones',70,'2009-10-15','Pepe',default),
('SedeCancun','Cancun',default,'Laboratorio',70,'2019-06-02','Karla',default),
('CentroInvestigacionQRO','Queretaro',default,'Investigacion',100,'2017-06-30','Hans','Mantenimiento'),
('LaboratorioVancouver','Vancouver','Canada','Laboratorio',75,'2019-03-18','Emily',default),
('CampusTokyo','Tokyo','Japon',default,70,'2013-12-01','Touma',default),
('BaseSaga','Saga','Japon',default,70,'2015-10-01','Tae','Mantenimiento'),
('LaboratorioTokyo','Tokyo','Japon','Laboratorio',70,'2021-02-10','Hiro',default),
('BaseKioto','Kioto','Japon',default,70,'2017-01-02','Yugiri',default);
describe Instalaciones;
select * from Instalaciones;
select * from Instalaciones order by Capacidad asc, Ciudad desc, Nom asc;
select * from Instalaciones order by Capacidad desc, Ciudad asc, Nom desc;
select max(Capacidad), min(Capacidad), max(Id) from Instalaciones;
select min(Capacidad), max(Id), min(Id) from Instalaciones;
select avg(Capacidad), avg(Id) from Instalaciones;
select * from Instalaciones where Capacidad < 100;
select * from Instalaciones where Capacidad >= 100;

select * from Instalaciones where Estado = 'Activo';
select * from Instalaciones where Estado = 'Mantenimiento';

select * from Instalaciones where Pais = 'Mexico';
select * from Instalaciones where Pais != 'Mexico';
select * from Instalaciones where Nom like '%Campus%';
select * from Instalaciones where Tipo like '%Laboratorio%';
select Tipo, count(*) from Instalaciones group by Tipo;
select Estado, count(*) from Instalaciones group by Estado;
select Pais, count(*) from Instalaciones group by Pais;
update Instalaciones set Capacidad = Capacidad + 200 where Id <= 7;
select * from Instalaciones;
delete from Instalaciones where Estado = 'Mantenimiento';
select * from Instalaciones;
select Nom, Capacidad,
case 
    when Capacidad < 100 then 'Pequeña'
    when Capacidad between 100 and 200 then 'Mediana'
    else 'Grande'
end as CategoriaCapacidad
from Instalaciones;
select Nom, Tipo,
case
    when Tipo = 'Oficinas' then 'Tipo_Oficina'
    when Tipo = 'CentroDeDatos' then 'Tipo_Datos'
    when Tipo = 'Laboratorio' then 'Tipo_Lab'
    else 'Otro_Tipo'
end as CategoriaTipo
from Instalaciones;
select Nom, coalesce(Capacidad,0) as CapacidadSegura from Instalaciones order by CapacidadSegura asc;
select Nom, coalesce(Tipo,'Sin_Tipo') as TipoSeguro from Instalaciones order by TipoSeguro asc;
select Nom, coalesce(Estado,'Desconocido') as EstadoSeguro from Instalaciones order by EstadoSeguro desc;
with CapacidadMenor as(
    select Nom, Capacidad
    from Instalaciones
    where Capacidad < 100
)
select * from CapacidadMenor order by Capacidad desc;
with CapacidadMayor as(
    select Nom, Capacidad
    from Instalaciones
    where Capacidad >= 100
)
select * from CapacidadMayor order by Capacidad asc;
with SoloMexico as(
    select Nom, Pais from Instalaciones where Pais = 'Mexico'
)
select * from SoloMexico;

with NoMexico as(
    select Nom, Pais from Instalaciones where Pais != 'Mexico'
)
select * from NoMexico;
select Nom, Capacidad,
rank() over(order by Capacidad asc) as RankingCapacidadMenorAMayor
from Instalaciones;
select Nom, Capacidad,
rank() over(order by Capacidad desc) as RankingCapacidadMayorAMenor
from Instalaciones;
select Nom, Id,
rank() over(order by Id asc) as RankingIdMenorAMayor
from Instalaciones;
select Nom, Pais from Instalaciones where Pais = 'Mexico'
union
select Nom, Pais from Instalaciones where Pais != 'Mexico';
select Nom, Tipo from Instalaciones where Tipo = 'Oficinas'
union
select Nom, Tipo from Instalaciones where Tipo = 'Laboratorio';
select Nom, Estado from Instalaciones where Estado = 'Activo'
union
select Nom, Estado from Instalaciones where Estado = 'Mantenimiento';

create table Servicios(
    Id int auto_increment primary key not null,
    Nom varchar(40) not null,
    Tipo varchar(30) default 'General',
    Costo decimal(10,2) default 2000,
    Disponible varchar(10) default 'Si' not null,
    Responsable varchar(30) not null,
    FechaInicio varchar(20) not null,
    Duracion int default 30,
    Prioridad varchar(15) default 'Normal'
);

insert into Servicios(Nom,Tipo,Costo,Disponible,Responsable,FechaInicio,Duracion,Prioridad) values
('MantenimientoRed','Tecnico',1500,default,'Robert','2020-03-10',20,'Alta'),
('SeguridadDigital','Seguridad',3500,'No','Felicia','2021-06-14',45,'Alta'),
('SoporteGeneral',default,1200,default,'Hans','2019-02-20',30,default),
('AnalisisDatos','Analitico',4500,default,'Emily','2022-05-12',60,'Media'),
('RespaldoServidores','Tecnico',default,'No','Gwen','2020-10-11',40,'Alta'),
('AuditoriaInterna','Administrativo',6000,default,'Pepe','2023-08-19',25,'Media'),
('ConsultoriaTI',default,5000,default,'Luisa','2022-01-01',90,'Alta'),
('LimpiezaLaboratorio',default,700,default,'Karla','2021-12-05',15,default),
('MonitoreoRed','Tecnico',default,'No','Alexa','2018-09-07',60,'Alta'),
('DesarrolloWeb','Tecnico',8000,default,'Lucas','2022-11-22',120,'Alta'),
('ActualizacionSoftware',default,3000,default,'Hiro','2023-03-03',10,'Media'),
('CapacitacionSeguridad','Educativo',default,'No','Kate','2019-07-18',20,'Media'),
('ReparacionEquipos','Tecnico',1800,default,'Jose','2018-10-22',7,'Alta'),
('AnalisisFinanciero','Administrativo',6000,default,'Little','2021-04-12',50,'Alta'),
('AtencionCliente',default,1000,default,'Morticia','2023-01-10',30,default);
describe Servicios;
select * from Servicios;
select * from Servicios order by Costo asc, Tipo desc, Nom asc;
select * from Servicios order by Costo desc, Tipo asc, Nom desc;
select max(Costo), min(Costo), max(Id) from Servicios;
select min(Costo), max(Id), min(Id) from Servicios;
select avg(Costo), avg(Duracion) from Servicios;
select * from Servicios where Costo < 3000;
select * from Servicios where Costo >= 3000;
select * from Servicios where Disponible = 'Si';
select * from Servicios where Disponible = 'No';
select * from Servicios where Tipo = 'Tecnico';
select * from Servicios where Tipo != 'Tecnico';
select * from Servicios where Nom like '%Red%';
select * from Servicios where Tipo like '%General%';
select Tipo, count(*) from Servicios group by Tipo;
select Disponible, count(*) from Servicios group by Disponible;
select Prioridad, count(*) from Servicios group by Prioridad;
update Servicios set Costo = Costo + 500 where Id <= 7;
select * from Servicios;
delete from Servicios where Disponible = 'No';
select * from Servicios;
select Nom, Costo,
case 
    when Costo < 1500 then 'Barato'
    when Costo between 1500 and 4000 then 'Medio'
    else 'Caros'
end as CategoriaCosto
from Servicios;
select Nom, Prioridad,
case
    when Prioridad = 'Alta' then 'Urgente'
    when Prioridad = 'Media' then 'Moderada'
    else 'Normal'
end as CategoriaPrioridad
from Servicios;
select Nom, coalesce(Costo,0) as CostoSeguro from Servicios order by CostoSeguro asc;
select Nom, coalesce(Tipo,'Sin_Tipo') as TipoSeguro from Servicios order by TipoSeguro asc;
select Nom, coalesce(Prioridad,'Sin_Prioridad') as PrioridadSegura from Servicios order by PrioridadSegura desc;

with Baratos as(
    select Nom, Costo
    from Servicios
    where Costo < 3000
)
select * from Baratos order by Costo desc;

with Caros as(
    select Nom, Costo
    from Servicios
    where Costo >= 3000
)
select * from Caros order by Costo asc;

with SoloTecnicos as(
    select Nom, Tipo from Servicios where Tipo = 'Tecnico'
)
select * from SoloTecnicos;

with NoTecnicos as(
    select Nom, Tipo from Servicios where Tipo != 'Tecnico'
)
select * from NoTecnicos;

select Nom, Costo,
rank() over(order by Costo asc) as RankingCostoMenorAMayor
from Servicios;
select Nom, Costo,
rank() over(order by Costo desc) as RankingCostoMayorAMenor
from Servicios;
select Nom, Duracion,
rank() over(order by Duracion asc) as RankingDuracion
from Servicios;
select Nom, Tipo from Servicios where Tipo = 'Tecnico'
union
select Nom, Tipo from Servicios where Tipo = 'General';
select Nom, Disponible from Servicios where Disponible = 'Si'
union
select Nom, Disponible from Servicios where Disponible = 'No';
select Nom, Prioridad from Servicios where Prioridad = 'Alta'
union
select Nom, Prioridad from Servicios where Prioridad = 'Media';

create table Correo(Id int auto_increment primary key not null,
					Emisor varchar(50) not null,
                    Receptor varchar(50) not null,
                    Asunto varchar(80) default 'Sin asunto',
                    Contenido varchar(255) not null,
                    FechaEnvio varchar(20) not null,
                    Estado varchar(15) default 'Enviado',
                    Prioridad varchar(15) default 'Normal',
                    TamañoKB int default 15
);
insert into Correo(Emisor,Receptor,Asunto,Contenido,FechaEnvio,Estado,Prioridad,TamañoKB) values
('franco@empresa.com','felicia@empresa.com','Reporte','AdjuntoReporteSemanal','2023-10-12',default,'Alta',55),
('lucas@empresa.com','hans@empresa.com',default,'RevisiónDeEquipos','2023-11-03',default,default,15),
('morticia@empresa.com','admin@empresa.com','Alerta','ProblemaDetectado','2022-05-18','Enviado','Alta',40),
('harry@empresa.com','juana@empresa.com','Solicitud','RequieroAcceso','2021-06-25',default,default,20),
('kate@empresa.com','karla@empresa.com','Horario','ConfirmoAsistencia','2020-03-14','Leído',default,10),
('hiro@empresa.com','pepe@empresa.com','Actualización','ServidorActualizado','2022-08-09',default,'Alta',32),
('gwen@empresa.com','carlos@empresa.com',default,'PendienteRevisar','2023-01-07','Enviado',default,12),
('little@empresa.com','emily@empresa.com','Datos','AdjuntoLosDatos','2021-09-29',default,default,18),
('felicia@empresa.com','hans@empresa.com','Aviso','NoEstareManana','2023-02-11','Leído','Alta',8),
('lucy@empresa.com','robert@empresa.com','Proyecto','EnvioAvances','2019-10-22',default,'Alta',25),
('emma@empresa.com','robert@empresa.com','Reunión','Confirmacion','2020-11-09',default,default,14),
('juan@empresa.com','franco@empresa.com','Entrega','DocumentoEnviado','2021-07-05',default,'Alta',20),
('sofia@empresa.com','morticia@empresa.com',default,'EstadoDelSistema','2023-04-22','Leído',default,19),
('ana@empresa.com','ichigo@empresa.com','Pendiente','RequiereSolucion','2019-12-18',default,'Alta',33),
('sergio@empresa.com','kate@empresa.com','Revision','ArchivoCorregido','2022-10-01','Enviado',default,21);
describe Correo;
describe Correo;
select * from Correo;
select * from Correo order by TamañoKB asc, Estado desc, Emisor asc;
select * from Correo order by TamañoKB desc, Estado asc, Emisor desc;
select max(TamañoKB), min(TamañoKB), max(Id) from Correo;
select min(TamañoKB), max(Id), min(Id) from Correo;
select avg(TamañoKB), avg(Id) from Correo;
select * from Correo where TamañoKB < 20;
select * from Correo where TamañoKB >= 20;

select * from Correo where Estado = 'Enviado';
select * from Correo where Estado = 'Leído';

select * from Correo where Prioridad = 'Alta';
select * from Correo where Prioridad != 'Alta';
select * from Correo where Asunto like '%Re%';
select * from Correo where Emisor like '%@empresa.com%';

select Estado, count(*) from Correo group by Estado;
select Prioridad, count(*) from Correo group by Prioridad;
select Emisor, count(*) from Correo group by Emisor;

update Correo set TamañoKB = TamañoKB + 10 where Id <= 7;
select * from Correo;

delete from Correo where Estado = 'Leído';
select * from Correo;

select Emisor, TamañoKB,
case 
    when TamañoKB < 15 then 'Ligero'
    when TamañoKB between 15 and 30 then 'Medio'
    else 'Pesado'
end as CategoriaPeso
from Correo;

select Emisor, Prioridad,
case
    when Prioridad = 'Alta' then 'Urgente'
    when Prioridad = 'Normal' then 'Regular'
    else 'Baja'
end as CategoriaPrioridad
from Correo;

select Emisor, coalesce(Asunto,'Sin asunto') as AsuntoSeguro from Correo order by AsuntoSeguro asc;
select Emisor, coalesce(Estado,'Desconocido') as EstadoSeguro from Correo order by EstadoSeguro asc;
select Emisor, coalesce(Prioridad,'Sin prioridad') as PrioridadSegura from Correo order by PrioridadSegura desc;

with Ligeros as(
    select Emisor, TamañoKB
    from Correo
    where TamañoKB < 20
)
select * from Ligeros order by TamañoKB desc;

with Pesados as(
    select Emisor, TamañoKB
    from Correo
    where TamañoKB >= 20
)
select * from Pesados order by TamañoKB asc;

with SoloAlta as(
    select Emisor, Prioridad from Correo where Prioridad = 'Alta'
)
select * from SoloAlta;

with NoAlta as(
    select Emisor, Prioridad from Correo where Prioridad != 'Alta'
)
select * from NoAlta;

select Emisor, TamañoKB,
rank() over(order by TamañoKB asc) as RankingPesoMenorAMayor
from Correo;
select Emisor, TamañoKB,
rank() over(order by TamañoKB desc) as RankingPesoMayorAMenor
from Correo;
select Emisor, Id,
rank() over(order by Id asc) as RankingIdMenorAMayor
from Correo;
select Emisor, Estado from Correo where Estado = 'Enviado'
union
select Emisor, Estado from Correo where Estado = 'Leído';
select Emisor, Prioridad from Correo where Prioridad = 'Alta'
union
select Emisor, Prioridad from Correo where Prioridad = 'Normal';
select Emisor, Asunto from Correo where Asunto like '%Re%'
union
select Emisor, Asunto from Correo where Asunto like '%Pro%';
create table Cursos(
   Id int auto_increment primary key not null,
   Nom varchar(50) not null,
   Instructor varchar(40) not null,
   Categoria varchar(40) default 'General' not null,
   Costo decimal(10,2) default 1200 not null,
   Duracion int default 30 not null,
   FechaInicio date not null,
   Modalidad varchar(20) default 'Online' not null
);
insert into Cursos (Nom,Instructor,Categoria,Costo,Duracion,FechaInicio,Modalidad) values
('Introduccion a Redes','Robert','Tecnologia',1500,20,'2023-01-10','Presencial'),
('Programacion Basica','Emily','Tecnologia',default,30,'2023-02-14',default),
('Analisis de Datos','Hans','Analitico',2500,45,'2023-03-20','Presencial'),
('Ciberseguridad Inicial','Felicia','Seguridad',3200,40,'2023-04-11',default),
('Mantenimiento de Hardware','Carlos','Tecnico',1800,25,'2023-05-03','Presencial'),
('Desarrollo Web','Lucas','Tecnologia',3500,60,'2023-06-18',default),
('SQL Avanzado','Hermione','Tecnologia',2800,40,'2023-07-25',default),
('Inteligencia Artificial','Harry','Tecnologia',4200,50,'2023-08-12','Presencial'),
('Gestión de Proyectos','Juana','Administrativo',2600,35,'2023-09-01',default),
('Redes Inalámbricas','Gwen','Tecnologia',1900,30,'2023-10-06','Presencial'),
('Machine Learning','Ichigo','Educativo',4500,60,'2023-11-10',default),
('Etica Hacking','Morticia','Seguridad',2800,20,'2023-12-20',default),
('Virtualización','Kate','Informatica',2700,40,'2024-01-15','Presencial'),
('Modelado 3D','Alexa','Arte Digital',3000,45,'2024-02-10',default),
('Administración de Servidores','Pepe','Tecnologia',3500,50,'2024-03-22','Presencial');
describe Cursos;
select * from Cursos;
select * from Cursos order by Costo asc, Duracion desc, Instructor asc;
select * from Cursos order by Costo desc, Duracion asc, Instructor desc;
select max(Costo), min(Costo), max(Id) from Cursos;
select min(Costo), max(Id), min(Id) from Cursos;
select avg(Costo), avg(Duracion) from Cursos;
select * from Cursos where Costo < 2000;
select * from Cursos where Costo >= 2000;
select * from Cursos where Categoria = 'Tecnologia';
select * from Cursos where Categoria != 'Tecnologia';
select * from Cursos where Modalidad = 'Online';
select * from Cursos where Modalidad = 'Presencial';
select * from Cursos where Nom like '%Datos%';
select * from Cursos where Instructor like '%a%';
select Categoria, count(*) from Cursos group by Categoria;
select Modalidad, count(*) from Cursos group by Modalidad;
select Instructor, count(*) from Cursos group by Instructor;
update Cursos set Costo = Costo + 500 where Id <= 7;
select * from Cursos;
delete from Cursos where Costo = 4200;
select * from Cursos;
select Nom, Costo,
case
    when Costo < 2000 then 'Barato'
    when Costo between 2000 and 3500 then 'Normal'
    else 'Caro'
end as CategoriaCosto
from Cursos;
select Nom, Duracion,
case
    when Duracion <= 25 then 'Corta'
    when Duracion <= 45 then 'Media'
    else 'Larga'
end as CategoriaDuracion
from Cursos;
select Nom, coalesce(Categoria,'General') as CategoriaSegura
from Cursos order by CategoriaSegura asc;
select Nom, coalesce(Modalidad,'SinModalidad') as ModalidadSegura
from Cursos order by ModalidadSegura asc;
select Nom, coalesce(Instructor,'SinInstructor') as InstructorSeguro
from Cursos order by InstructorSeguro desc;
with Baratos as(
    select Nom, Costo
    from Cursos
    where Costo < 2000
)
select * from Baratos order by Costo desc;
with Caros as(
    select Nom, Costo
    from Cursos
    where Costo >= 2000
)
select * from Caros order by Costo asc;
with SoloTec as(
    select Nom, Categoria from Cursos where Categoria = 'Tecnologia'
)
select * from SoloTec;
with NoTec as(
    select Nom, Categoria from Cursos where Categoria != 'Tecnologia'
)
select * from NoTec;
select Nom, Costo,
rank() over(order by Costo asc) as RankingCostoMenorAMayor
from Cursos;
select Nom, Costo,
rank() over(order by Costo desc) as RankingCostoMayorAMenor
from Cursos;
select Nom, Id,
rank() over(order by Id asc) as RankingIdMenorAMayor
from Cursos;
select Nom, Categoria from Cursos where Categoria = 'Tecnologia'
union
select Nom, Categoria from Cursos where Categoria = 'Seguridad';
select Nom, Modalidad from Cursos where Modalidad = 'Online'
union
select Nom, Modalidad from Cursos where Modalidad = 'Presencial';
select Nom, Instructor from Cursos where Instructor like '%a%'
union
select Nom, Instructor from Cursos where Instructor like '%e%';

create table Herramientas(Id int auto_increment primary key not null,
						  Nom varchar(40) not null,
                          Tipo varchar(30) default 'General',
                          Marca varchar(30) default 'Generica',
                          Estado varchar(15) default 'Operativa',
                          Cantidad int default 1,
                          FechaCompra varchar(20) not null,
                          Responsable varchar(40) not null,
                          CostoUnit decimal(10,2) default 500
);
insert into Herramientas(Nom,Tipo,Marca,Estado,Cantidad,FechaCompra,Responsable,CostoUnit) values
('Multimetro','Electronica','Fluke',default,default,'2020-04-10','Ichigo',default),
('RouterCisco','Redes','Cisco','NoOperativa',3,'2021-02-14','Carlos',2000),
('LaptopLenovo','Computo','Lenovo',default,10,'2022-09-30','Hermione',15000),
('ServidorHP','Infraestructura','HP','NoOperativa',default,'2020-01-05','Harry',35000),
('TaladroIndustrial','Mecanica','Bosch','NoOperativa',2,'2019-11-12','Gwen',1200),
('ProyectorHD','Multimedia','Sony',default,default,'2023-01-20','Lucas',default),
('SwitchNetgear','Redes','Netgear','NoOperativa',default,'2021-08-10','Hans',800),
('KitSoldadura','Electronica','Yihua',default,3,'2020-03-18','Pepe',950),
('UPS1200VA','Energia','APC','Operativa',default,'2022-07-22','Morticia',default),
('MonitorDell24','Computo','Dell',default,12,'2023-05-14','Felicia',2800),
('TecladoMecanico','Computo','Redragon','NoOperativa',8,'2022-03-11','Juana',650),
('AntenaWiFi','Redes','TPLink',default,10,'2021-09-05','Robert',default),
('CamaraSeguridad','Seguridad','Ezviz','NoOperativa',5,'2020-11-25','Emily',default),
('ImpresoraLaser','Oficina','HP',default,2,'2019-06-30','Harry',3500),
('MouseInalambrico','Computo','Logitech',default,default,'2023-02-22','Felicia',default);
describe Herramientas;
select * from Herramientas;
select * from Herramientas order by CostoUnit asc, Tipo desc, Nom asc;
select * from Herramientas order by CostoUnit desc, Tipo asc, Nom desc;
select max(CostoUnit), min(CostoUnit), max(Id) from Herramientas;
select min(CostoUnit), max(Id), min(Id) from Herramientas;
select avg(CostoUnit), avg(Cantidad) from Herramientas;
select * from Herramientas where CostoUnit < 2000;
select * from Herramientas where CostoUnit >= 2000;
select * from Herramientas where Estado = 'Operativa';
select * from Herramientas where Estado = 'NoOperativa';
select * from Herramientas where Tipo = 'Computo';
select * from Herramientas where Tipo != 'Computo';
select * from Herramientas where Nom like '%Pro%';
select * from Herramientas where Marca like '%HP%';
select Tipo, count(*) from Herramientas group by Tipo;
select Estado, count(*) from Herramientas group by Estado;
select Marca, count(*) from Herramientas group by Marca;
update Herramientas set CostoUnit = CostoUnit + 300 where Id <= 7;
select * from Herramientas;
delete from Herramientas where Estado = 'NoOperativa';
select * from Herramientas;
select Nom, CostoUnit,
case 
    when CostoUnit < 1000 then 'Barata'
    when CostoUnit between 1000 and 5000 then 'Media'
    else 'Cara'
end as CategoriaCosto
from Herramientas;
select Nom, Estado,
case
    when Estado = 'Operativa' then 'Funcional'
    when Estado = 'NoOperativa' then 'Dañada'
    else 'Desconocida'
end as CategoriaEstado
from Herramientas;
select Nom, coalesce(CostoUnit,0) as CostoSeguro from Herramientas order by CostoSeguro asc;
select Nom, coalesce(Tipo,'Sin_Tipo') as TipoSeguro from Herramientas order by TipoSeguro asc;
select Nom, coalesce(Estado,'Desconocido') as EstadoSegura from Herramientas order by EstadoSegura desc;

with Baratas as(
    select Nom, CostoUnit
    from Herramientas
    where CostoUnit < 2000
)
select * from Baratas order by CostoUnit desc;

with Caras as(
    select Nom, CostoUnit
    from Herramientas
    where CostoUnit >= 2000
)
select * from Caras order by CostoUnit asc;

with SoloComputo as(
    select Nom, Tipo from Herramientas where Tipo = 'Computo'
)
select * from SoloComputo;

with NoComputo as(
    select Nom, Tipo from Herramientas where Tipo != 'Computo'
)
select * from NoComputo;

select Nom, CostoUnit,
rank() over(order by CostoUnit asc) as RankingCostoMenorAMayor
from Herramientas;
select Nom, CostoUnit,
rank() over(order by CostoUnit desc) as RankingCostoMayorAMenor
from Herramientas;
select Nom, Cantidad,
rank() over(order by Cantidad asc) as RankingCantidad
from Herramientas;
select Nom, Tipo from Herramientas where Tipo = 'Computo'
union
select Nom, Tipo from Herramientas where Tipo = 'Redes';
select Nom, Estado from Herramientas where Estado = 'Operativa'
union
select Nom, Estado from Herramientas where Estado = 'NoOperativa';
select Nom, Marca from Herramientas where Marca = 'HP'
union
select Nom, Marca from Herramientas where Marca = 'Dell';

select Puesto 
from Emp
where Puesto not in (select Nom from Servicios);
select distinct Responsable
from Servicios
where Responsable in (
    select Responsable
    from Instalaciones
);
select Nom, CostoUnit
from Herramientas
where CostoUnit > (select avg(CostoUnit) from Herramientas);
select
sum( case when Estado = 'Operativa' then 1 else 0 end) as Operativas,
sum( case when Estado = 'NoOperativa' then 1 else 0 end) as NoOperativas
from Herramientas;
select json_pretty(json_arrayagg(
         json_object(
           'Nombre', Nom,
           'Costo', CostoUnit
         )
       ) 
       )as Herramientas_JSON
from Herramientas;
select json_pretty(json_arrayagg(
         json_object(
           'Nombre', Nom,
           'Puesto', Puesto
         )
       )
       )as Empleados_Puesto_JSON
from Emp;
select json_pretty(
         json_arrayagg(
           json_object(
             'Nombre', Nom,
             'Puesto', Puesto,
             'Salario', Salario
           )
         )
       ) as Empleados_JSON
from Emp;
select json_pretty(
         json_arrayagg(
           json_object(
             'Instalacion', Nom,
             'Responsable', Responsable,
             'Estado', Estado
           )
         )
       ) as Instalaciones_JSON
from Instalaciones;
select json_pretty(
         json_arrayagg(
           json_object(
             'Servicio', Nom,
             'Costo', Costo,
             'Tipo', Tipo
           )
         )
       ) as Servicios_JSON
from Servicios;
select json_pretty(
         json_arrayagg(
           json_object(
             'Curso', Nom,
             'Instructor', Instructor,
             'Duracion', Duracion
           )
         )
       ) as Cursos_JSON
from Cursos;
select json_pretty(
         json_arrayagg(
           json_object(
             'Emisor', Emisor,
             'Receptor', Receptor,
             'Asunto', Asunto,
             'Estado',Estado
           )
         )
       ) as Correo_JSON
from Correo;
