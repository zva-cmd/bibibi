create database biblioteca;
create user biblio_usuario with password '12345678;'
## ver usuarios
postgres=# \du
## ver base de datos
postgres=# \l
## Ver la base de datos biblioteca
postgres=# \l biblioteca
## Conectarse a la base de datos biblioteca
postgres=# \c biblioteca
## conectarse con el usuario
psql -U biblio_usuario -h localhost -d biblioteca

create table libros(id_libro serial primary key,
                    titulo text not null,
		    numero_de_paginas int not null);

create table usuarios(id_usuario serial primary key,
                      nombre text not null,
		      email text not null);
create table autores(id_autor serial primary key,
                     nombre text not null);
create table autor_libro(id serial primary key,
                        id_autor int not null
			REFERENCES autores(id_autor)
			ON UPDATE RESTRICT
			ON DELETE RESTRICT,
			id_libro int not null,
			FOREIGN KEY (id_libro) REFERENCES libros (id_libro)
			ON UPDATE RESTRICT ON DELETE RESTRICT);

create table prestamos(id serial primary key,
                       id_libro int not null
		       references libros(id_libro)
		       -- integridad referencial
		       on update restrict
		       on delete restrict,
		       id_usuario int not null
		       references usuarios(id_usuario)
		       -- integridad referencial
		       on update restrict
		       on delete restrict,
		       -- current_timestamp estándar y now() de postgres
		       fecha_prestamo timestamptz not null default now()
		       );

