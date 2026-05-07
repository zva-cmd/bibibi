class Curso:
    def __init__(self, nombre, costo, materia, docente):
        self.nombre = nombre
        self.costo = costo
        self.materia = materia
        self.docente = docente


    def obtener_curso(self):
        print("El nombre del curso es:" + self.nombre)
        print(f"El costo del curso es: {self.costo}")
        print("El docente del curso es:" + self.docente)

    def cambiar_nombre(self, nuevo_nombre):
        self.nombre = nuevo_nombre;
        print("El nuevo nombre del curso es:" + self.nombre)

    def cambiar_costo(self, nuevo_costo):
        self.costo = nuevo_costo;
        print(f"El nuevo costo del curso es: {self.costo}" )


# create a instance
mi_curso = Curso("Curso de Javascript", 500, "Programación web", "Juan")
mi_curso.obtener_curso()
mi_curso.cambiar_nombre("Programacion Orientada a objetos")
mi_curso.cambiar_costo(888)
