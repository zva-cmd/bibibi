create table libros(id_libro int not null auto_increment primary key,
                    titulo text not null,
		    numero_de_paginas int not null);

create table usuarios(id_usuario int not null
                      auto_increment primary key,
		      nombre text not null, 
		      email text not null unique,
		      password text not null);


create table autores(id_autor int not null
                     auto_increment primary key,
                     nombre text not null);

create table auto_libro(id int auto_increment primary key,
                        id_autor int not null
			REFERENCES autores(id_autor)
			ON UPDATE RESTRICT
			ON DELETE RESTRICT,
			id_libro int not null,
			FOREIGN KEY (id_libro) REFERENCES libros (id_libro)
			ON UPDATE RESTRICT ON DELETE RESTRICT);

##
show create table auto_libro; 
