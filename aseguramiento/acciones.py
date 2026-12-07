from aseguramiento.autoevaluacion import Autoevaluacion, RegistroCalificado, Roles
from aseguramiento.submenus import MenuCalificacion, MenuAutoevaluacion, MenuRoles
class Acciones:
    def registrocalificado(self, usuario):
        print(f"\nOk {usuario[1]} !! Te mostrare las opciones existentes:")
        print("""
        Acciones disponibles:  
            * Agregar Registro (1)
            * Ver Registros (2)
            * Atras (3)
        """)
        opcion = input("Seleccione una opcion: ")

        if opcion == "1":
            print(f"\nOk, subiremos un registro calificado:")

            documento = input("Introduce el documento de resolucion del registro calificado: ")
            fechaInicio = input("Digite la fecha de inicio (YYYY-MM-DD): ")

            registroCalificado = RegistroCalificado(documento, fechaInicio)
            guardar = registroCalificado.guardar()

            if guardar[0] >= 1:
                print(f"\nPerfecto has guardado el registro calificado: {registroCalificado.documento}")
            else:
                print(f"\nNo se ha guardado el registro calificado, lo siento {usuario[1]}")
        elif opcion == "2":
            print("\nOk, estos son los registros calificados existentes:")
            self.listarRegistros(usuario)
        elif opcion == "3":
            return
        else:
            print("\nOpcion no valida, intentalo de nuevo")

    def listarRegistros(self, usuario):
        modelo = RegistroCalificado()

        registros = modelo.listarRegistros(usuario[7])

        if not registros:
            print("\nNo existen programas disponibles para este centro.")
            return

        print("\nPROGRAMAS DISPONIBLES")

        for registro in registros:
            print(f"""
            ID: {registro[0]}
            Programa: {registro[1]}
            Codigo: {registro[2]}
            Modalidad: {registro[3]}
            Version: {registro[4]}
            """)
            
    def autoevaluacion(self, usuario):
            print(f"\nOk {usuario[1]} !! Te mostrare las opciones existentes:")
            print("""
            Acciones disponibles:  
                * Crear espacio de autoevaluacion (1)
                * Ver items (2)
                * Atras (3)
            """)
            opcion = input("Seleccione una opcion: ")
    
            if opcion == "1":
                codigo = input("Ingrese el código del programa: ")
                autoevaluacion = Autoevaluacion(usuario[0])
                resultado = autoevaluacion.crearEspacio(codigo)
                if resultado[0]:
                    print(f"\n{resultado[1]}")
                else:
                    print(f"\n{resultado[1]}")
            elif opcion == "2":
                menu = MenuAutoevaluacion()
                menu.consultarProgramas(usuario)
            elif opcion == "3":
                return
            else:
                print("\nOpcion no valida, intentalo de nuevo")

    def roles(self, usuario):
            print(f"\nOk {usuario[1]} !! Te mostrare las opciones existentes:.")
            print("""
            Acciones disponibles:  
                * Mostrar roles evaluadores (1)
                * Asignar rol evaluador (2)
                * Atras (3)
            """)
            opcion = input("Seleccione una opcion: ")
    
            if opcion == "1":
                print(f"\nOk, estos son los roles existentes:")
                modelo = Roles()
                roles = modelo.listarRoles()
                if roles:
                    for rol in roles:
                        print(f"ID: {rol[0]} | Rol: {rol[1]}")
                else:
                    print("No hay roles registrados.")
            elif opcion == "2":
                menu = MenuRoles()
                menu.consultarProgramas(usuario)
            elif opcion == "3":
                return
            else:
                print("\nOpcion no valida, intentalo de nuevo")
    
    
    def calificacion(self, usuario):

        print(f"\n¡Ok {usuario[1]}! Te mostraré las opciones existentes.")

        menu = MenuCalificacion(usuario)

        while True:

            print("""
            ACCIONES DISPONIBLES

            1. Mostrar evidencias
            2. Calificar evidencia
            3. Ver calificaciones
            4. Atrás
            """)

            opcion = input("Seleccione una opción: ")

            if opcion == "1":

                print("\nEVIDENCIAS ASIGNADAS A TU ROL")
                menu.mostrarEvidencias()

            elif opcion == "2":

                print("\nCALIFICAR EVIDENCIA")
                menu.calificarEvidencia()

            elif opcion == "3":
                print("\nCALIFICACIONES")
                menu.mostrarCalificaciones()
                 
            elif opcion == "4":
                return

            else:
                print("\nOpción no válida, inténtalo de nuevo.")

    def renovacion(self, usuario):
                        print(f"\nOk {usuario[1]} !! Te mostrare las opciones existentes:.")
                        print("""
                        Acciones disponibles:  
                            * Crear espacio de autoevaluacion (1)
                            * Ver items (2)
                            * Atras (3)
                        """)
                        opcion = input("Seleccione una opcion: ")
                
                        if opcion == "1":
                            print(f"\nOk, estos son las evidencias existentes (limite de 10 evidencias):")
                        elif opcion == "2":
                            print(f"\nOk, estos son los items existentes (limite de 10 items):")
                        elif opcion == "3":
                            return
                        else:
                            print("\nOpcion no valida, intentalo de nuevo")
    