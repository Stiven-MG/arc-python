import aseguramiento.acciones
from aseguramiento.autoevaluacion import Autoevaluacion
from aseguramiento.submenus import MenuAutoevaluacion
from aseguramiento.submenus import MenuCondiciones
class Acciones:
    def registrocalificado(self, usuario):
        print(f"\nOk {usuario[1]} !! Te mostrare las opciones existentes:")
        print("""
        Acciones disponibles:  
            * Subir Registro (1)
            * Subir resolucion de calificacion (2)
            * Atras (3)
        """)
        opcion = input("Seleccione una opcion: ")

        if opcion == "1":
            print(f"\nOk, subiremos un registro calificado. Añada un archivo:")
        elif opcion == "2":
            print(f"\nOk, subiremos una resolucion de calificacion. Añada un archivo:")
        elif opcion == "3":
            return
        else:
            print("\nOpcion no valida, intentalo de nuevo")

    def condiciones(self, usuario):
            print(f"\nOk {usuario[1]} !! Te mostrare las opciones existentes:")
            print("""
            Acciones disponibles:  
                * Ver items (1)
                * Atras (2)
            """)
            opcion = input("Seleccione una opcion: ")
    
            if opcion == "1":
                menu = MenuCondiciones()
                menu.mostrarCondiciones(usuario)
            elif opcion == "2":
                return
            else:
                print("\nOpcion no valida, intentalo de nuevo")

    def roles(self, usuario):
            print(f"\nOk {usuario[1]} !! Te mostrare las opciones existentes:.")
            print("""
            Acciones disponibles:  
                * Asignar rol evaluador (1)
                * Atras (2)
            """)
            opcion = input("Seleccione una opcion: ")
    
            if opcion == "1":
                print(f"\nOk, estos son los roles existentes (limite de 10 roles):")
            elif opcion == "2":
                return
            else:
                print("\nOpcion no valida, intentalo de nuevo")

    def autoevaluacion(self, usuario):
            print(f"\nOk {usuario[1]} !! Te mostrare las opciones existentes:.")
            print("""
            Acciones disponibles:  
                * Mostrar evidencias (1)
                * Calificar evidencia (2)
                * Atras (3)
            """)
            opcion = input("Seleccione una opcion: ")
    
            if opcion == "1":
                print(f"\nOk, estos son las evidencias existentes (limite de 10 evidencias):")
            elif opcion == "2":
                menu = MenuAutoevaluacion()
                menu.menuAuto(usuario)
            elif opcion == "3":
                return
            else:
                print("\nOpcion no valida, intentalo de nuevo")