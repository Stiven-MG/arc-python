from aseguramiento.autoevaluacion import Autoevaluacion, RegistroCalificado, Roles, Renovacion
from aseguramiento.submenus import MenuCalificacion, MenuAutoevaluacion, MenuRoles
class Acciones:

    def mostrarMenu(self, usuario):
        idRol = usuario[8] 

        if idRol == 1:
            self.menuAseguramiento(usuario)
        else:
            self.menuEvaluador(usuario)

    def menuAseguramiento(self, usuario):

        while True:
            print("""
            ===== ASEGURAMIENTO DE CALIDAD =====

            1. Registros calificados
            2. Autoevaluacion
            3. Roles evaluadores
            4. Calificacion
            5. Renovacion de registro calificado
            6. Cerrar sesion
            """)

            opcion = input("Seleccione una opcion: ")

            if opcion == "1":
                self.registrocalificado(usuario)

            elif opcion == "2":
                self.autoevaluacion(usuario)

            elif opcion == "3":
                self.roles(usuario)

            elif opcion == "4":
                self.calificacion(usuario)

            elif opcion == "5":
                self.renovacion(usuario)

            elif opcion == "6":
                print("\nCerrando sesion...")
                return

            else:
                print("\nOpcion no valida.")
    def menuEvaluador(self, usuario):

        while True:
            print("""
            ===== MENU EVALUADOR =====

            1. Calificacion
            2. Cerrar sesion
            """)

            opcion = input("Seleccione una opcion: ")

            if opcion == "1":
                self.calificacion(usuario)

            elif opcion == "2":
                print("\nCerrando sesion...")
                return

            else:
                print("\nOpcion no valida.")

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

        renovacion = Renovacion()

        while True:
            print(f"\nOk {usuario[1]} !! Te mostrare las opciones existentes:")
            print("""
                Acciones disponibles:
                    * Crear espacio de autoevaluacion (1)
                    * Ver items (2)
                    * Atras (3)
            """)

            opcion = input("Seleccione una opcion: ")

            if opcion == "1":

                print("\nREGISTROS DISPONIBLES")

                # Aquí utilizas tu método existente para consultar registros.
                registros = Autoevaluacion(usuario[0]).consultarRegistros(usuario[0])

                if not registros:
                    print("\nNo hay registros disponibles.")
                    continue

                for registro in registros:
                    print(f"ID: {registro[0]} - Programa: {registro[1]}")

                idRegistro = input("\nSeleccione el ID del programa: ")

                tipos = renovacion.consultarRenovaciones(idRegistro)
                existentes = [r[0] for r in tipos]

                disponibles = []

                if "Primera" not in existentes:
                    disponibles.append("Primera")

                if "Segunda" not in existentes:
                    disponibles.append("Segunda")

                if not disponibles:
                    print("\nEste registro ya tiene sus dos autoevaluaciones.")
                    continue

                print("\nTIPOS DE AUTOEVALUACION DISPONIBLES")

                for i, tipo in enumerate(disponibles, 1):
                    print(f"{tipo} ({i})")

                seleccion = input("\nSeleccione el tipo: ")

                if not seleccion.isdigit() or not 1 <= int(seleccion) <= len(disponibles):
                    print("\nOpcion no valida.")
                    continue

                tipo = disponibles[int(seleccion) - 1]

                fechaInicio = input("Ingrese la fecha de inicio (YYYY-MM-DD): ")

                renovacion.crearRenovacion(
                    idRegistro,
                    tipo,
                    fechaInicio
                )

            elif opcion == "2":
                print("\nAqui mostraremos los items de la renovacion.")

            elif opcion == "3":
                return

            else:
                print("\nOpcion no valida, intentalo de nuevo.")
