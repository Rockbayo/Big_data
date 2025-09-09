CREATE DATABASE DB_Usuarios
use DB_Usuarios

create table Acceso_Organizacional(
	Id_Acceso int identity(1,1) primary key,
	Id_Usuario int not null,
	Id_Organizacion int not null,
	Id_Rol int not null,
	Fecha_Asignacion datetime default getdate(),

	constraint FK_AccesoOrg_Usuario foreign key (Id_Usuario) references Usuarios(Id_Usuario),
	constraint FK_AccesoOrg_Organizacion foreign key (Id_Organizacion) references Organizaciones(Id_Organizacion),
	constraint FK_AccesoOrg_Rol foreign key (Id_Rol) references Roles(Id_Rol)
	)