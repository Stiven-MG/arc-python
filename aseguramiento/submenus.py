from aseguramiento.autoevaluacion import Autoevaluacion, Roles, Calificacion

class MenuAutoevaluacion:
                    def __init__(self):
                        self.modelo = None
                    #Programas
                    def consultarProgramas(self, usuario):
                    
                        self.modelo = Autoevaluacion(usuario[0])

                        idCentro = usuario[7]

                        registros = self.modelo.consultarProgramas(idCentro)

                        if not registros:
                            print("\nNo existen programas disponibles.")
                            return

                        print("\nREGISTROS DISPONIBLES")

                        for registro in registros:
                            print(f"Registro: {registro}")

                        idRegistro = input("\nSeleccione el ID del programa: ")
                        
                        self.mostrarCondiciones(idRegistro, usuario)

                    # Condiciones
                    def mostrarCondiciones(self, idRegistro, usuario):

                        condiciones = self.modelo.consultarCondiciones()

                        print("\nCONDICIONES DISPONIBLES")

                        for condicion in condiciones:
                            print(f"Condicion: {condicion}")

                        idCondicion = input("\nSeleccione el ID de la condicion: ")

                        items = self.modelo.consultarItems(idCondicion)

                        if not items:
                            print("\nNo existen items para esta condicion.")
                            return

                        print("\nITEMS DISPONIBLES")

                        for item in items:
                            print(f"Item: {item}")

                        idItem = input("\nSeleccione el ID del item: ")

                        self.menuMostrar(idRegistro, idCondicion, idItem, usuario)

                    #items
                    def menuMostrar(self, idRegistro, idCondicion, idItem, usuario):
                        
                        print(f"\nPrograma seleccionada: {idRegistro}")
                        print(f"\nCondicion seleccionada: {idCondicion}")
                        print(f"Item seleccionado: {idItem}")

                        while True:

                            print("""
                            MENU DE EVIDENCIAS

                            1. Subir evidencias
                            2. Ver evidencias
                            3. Atras
                            """)

                            opcion = input("Seleccione una opcion: ")

                            if opcion == "1":
                                print(f"\nOk, subiremos una evidencia:")
                                self.registrarEvidencias(idRegistro, idCondicion, idItem)
                            
                            elif opcion == "2":
                                print("\nMostrando evidencias...")
                                self.mostrarEvidencias(idRegistro, idItem)

                            elif opcion == "3":
                                return
                    
                            else:
                                print("\nOpcion no valida.")
                    def mostrarEvidencias(self, idRegistro, idItem):
                        evidencia = self.modelo.consultarEvidencias(
                            idRegistro,
                            idItem
                        )

                        if not evidencia:
                            print("\nNo hay evidencias registradas para este ítem.")
                            return

                        print("\n========== EVIDENCIAS DEL ÍTEM ==========")
                        print(f"ID evidencia: {evidencia[0]}")

                        for numero, archivo in enumerate(evidencia[1:], start=1):

                            if archivo:
                                print(f"Evidencia {numero}: {archivo}")
                            else:
                                print(f"Evidencia {numero}: Sin cargar")

                    def registrarEvidencias(self, idRegistro, idCondicion, idItem):

                        evidencias = {}

                        # Archivo 1 obligatorio
                        archivo = input("Ingrese la evidencia 1 (obligatorio): ")

                        while not archivo.strip():
                            print("La evidencia 1 es obligatoria.")
                            archivo = input("Ingrese evidencia 1: ")

                        evidencias["evidencia1"] = archivo

                        # Archivos adicionales opcionales
                        for i in range(2, 6):

                            respuesta = input(f"¿Desea agregar el archivo {i}? (Y/N): ").lower()

                            if respuesta != "y":
                                break

                            archivo = input(f"Ingrese evidencia {i}: ")

                            evidencias[f"evidencia{i}"] = archivo

                        resultado = self.modelo.guardarEvidencias(
                            idRegistro,
                            idCondicion,
                            idItem,
                            evidencias
                        )

                        if resultado is not False and resultado > 0:
                            print("\n¡Evidencias guardadas correctamente!")

                        elif resultado == 0:
                            print("\nNo se realizaron cambios.")

                        else:
                            print("\nNo fue posible guardar las evidencias.")
                            


class MenuRoles:

                    def __init__(self):
                        self.modelo = None
                        self.modeloRoles = Roles()

                    # CONSULTAR PROGRAMAS
                    def consultarProgramas(self, usuario):

                        self.modelo = Autoevaluacion(usuario[0])

                        idCentro = usuario[7]
                        registros = self.modelo.consultarProgramas(idCentro)

                        if not registros:
                            print("\nNo existen programas disponibles.")
                            return

                        print("\nREGISTROS DISPONIBLES")

                        for registro in registros:
                            print(f"Registro: {registro}")

                        idRegistro = input("\nSeleccione el ID del programa: ")

                        self.mostrarCondiciones(idRegistro, usuario)

                    # CONSULTAR CONDICIONES E ITEMS
                    def mostrarCondiciones(self, idRegistro, usuario):

                        condiciones = self.modelo.consultarCondiciones()

                        print("\nCONDICIONES DISPONIBLES")

                        for condicion in condiciones:
                            print(f"Condicion: {condicion}")

                        idCondicion = input("\nSeleccione el ID de la condicion: ")

                        items = self.modelo.consultarItems(idCondicion)

                        if not items:
                            print("\nNo existen items para esta condicion.")
                            return

                        print("\nITEMS DISPONIBLES")

                        for item in items:
                            print(f"Item: {item}")

                        idItem = input("\nSeleccione el ID del item: ")

                        self.menuMostrar(idRegistro, idCondicion, idItem, usuario)

                    # MENU DE ROLES
                    def menuMostrar(self, idRegistro, idCondicion, idItem, usuario):

                        print(f"\nPrograma seleccionado: {idRegistro}")
                        print(f"Condicion seleccionada: {idCondicion}")
                        print(f"Item seleccionado: {idItem}")

                        while True:

                            print("""
                            MENU DE ROLES

                            1. Asignar Roles
                            2. Ver asignaciones
                            3. Atras
                            """)

                            opcion = input("Seleccione una opcion: ")

                            if opcion == "1":
                                self.registrarAsignaciones(
                                    idRegistro, idCondicion, idItem, usuario
                                )

                            elif opcion == "2":
                                asignaciones = self.modeloRoles.consultarAsignaciones(
                                    idRegistro, idItem
                                )

                                for asignacion in asignaciones:
                                    print(f"Ítem: {asignacion[1]}")
                                    print(f"Evaluador 1: {asignacion[2]}")
                                    print(f"Evaluador 2: {asignacion[3]}")
                                    print(f"Evaluador 3: {asignacion[4]}")
                                    print(f"Evaluador 4: {asignacion[5]}")

                            elif opcion == "3":
                                return

                            else:
                                print("\nOpcion no valida.")

                    # REGISTRAR ASIGNACIONES
                    def registrarAsignaciones(self, idRegistro, idCondicion, idItem, usuario):

                        asignaciones = []

                        roles = self.modeloRoles.listarRoles()

                        print("\nROLES DISPONIBLES")

                        for rol in roles:
                            print(f"ID: {rol[0]} | Rol: {rol[1]}")

                        print("\nIngrese los ID de los roles registrados en la tabla rolsena.")

                        for i in range(1, 5):

                            rol = input(f"Ingrese el ID del rol evaluador {i}: ").strip()

                            if rol == "":
                                if i == 1:
                                    print("\nEl primer rol es obligatorio.")
                                    return

                                asignaciones.append(None)
                                continue

                            if not rol.isdigit():
                                print("\nDebe ingresar un ID numérico.")
                                return

                            asignaciones.append(int(rol))

                        resultado = self.modeloRoles.guardarAsignaciones(
                            idRegistro,
                            idCondicion,
                            idItem,
                            usuario[0],
                            asignaciones
                        )

                        if resultado:
                            print("\n¡Roles asignados correctamente!")
                        else:
                            print("\nNo fue posible guardar las asignaciones.")


class MenuCalificacion:

    def __init__(self, usuario):
        self.modelo = Calificacion()
        self.usuario = usuario

    # MOSTRAR EVIDENCIAS QUE PUEDE CALIFICAR
    def mostrarEvidencias(self):

        idRol = self.usuario[8]

        evidencias = self.modelo.consultarEvidencias(idRol)

        if not evidencias:
            print("\nNo tienes evidencias asignadas para calificar.")
            return

        print("\nEVIDENCIAS DISPONIBLES PARA CALIFICAR")

        for evidencia in evidencias:

            print(f"\nID evidencia: {evidencia[0]}")
            print(f"ID ítem: {evidencia[1]}")
            print(f"Nombre del ítem: {evidencia[2]}")

            for numero, archivo in enumerate(evidencia[3:8], start=1):
                if archivo:
                    print(f"Evidencia {numero}: {archivo}")

    
    def mostrarCalificaciones(self):

        calificaciones = self.modelo.consultarCalificaciones()

        if not calificaciones:
            print("\nNo hay calificaciones registradas.")
            return

        print("\n========== CALIFICACIONES REGISTRADAS ==========")

        for fila in calificaciones:
            print(f"""
            --------------------------------------------
            Condición: {fila[1]}
            ID ítem: {fila[2]}
            Nombre del ítem: {fila[3]}
            ID evidencia: {fila[4]}

            Evaluador 1: {fila[5] if fila[5] is not None else 'Pendiente'}
            Evaluador 2: {fila[6] if fila[6] is not None else 'Pendiente'}
            Evaluador 3: {fila[7] if fila[7] is not None else 'Pendiente'}
            Evaluador 4: {fila[8] if fila[8] is not None else 'Pendiente'}
            --------------------------------------------
            """)


    # COLOCAR CALIFICACIÓN
    def calificarEvidencia(self):

        idRol = self.usuario[8]

        evidencias = self.modelo.consultarEvidencias(idRol)

        if not evidencias:
            print("\nNo tienes evidencias asignadas para calificar.")
            return

        print("\nEVIDENCIAS QUE PUEDES CALIFICAR")

        for evidencia in evidencias:
            print(f"\nID evidencia: {evidencia[0]}")
            print(f"Ítem: {evidencia[2]}")

        idEvidencia = input("\nIngrese el ID de la evidencia que desea calificar: ").strip()

        if not idEvidencia.isdigit():
            print("\nDebe ingresar un ID numérico.")
            return

        idEvidencia = int(idEvidencia)

        # Comprobar que la evidencia esté dentro de las permitidas
        evidenciaSeleccionada = next(
            (e for e in evidencias if e[0] == idEvidencia),
            None
        )

        if evidenciaSeleccionada is None:
            print("\nNo tienes permiso para calificar esta evidencia.")
            return

        nota = input("\nIngrese la calificación (1 a 5): ").strip().replace(",", ".")

        try:
            nota = float(nota)
        except ValueError:
            print("\nLa calificación debe ser numérica.")
            return

        if nota < 1 or nota > 5:
            print("\nLa calificación debe estar entre 1 y 5.")
            return

        resultado = self.modelo.guardarCalificacion(
            idEvidencia,
            idRol,
            nota
        )

        print(f"\n{resultado[1]}")

