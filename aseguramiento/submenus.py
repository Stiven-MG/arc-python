from aseguramiento.autoevaluacion import Autoevaluacion

class MenuAutoevaluacion:
                    def __init__(self):
                        self.modelo = None

                    def mostrarCondiciones(self, usuario):

                        self.modelo = Autoevaluacion(usuario[0])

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

                        self.menuMostrar(idCondicion, idItem, usuario)

                    def menuMostrar(self, idCondicion, idItem, usuario):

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
                                print("\nSubir evidencia...")

                            elif opcion == "2":
                                print("\nVer evidencias...")

                            elif opcion == "3":
                                return

                            else:
                                print("\nOpcion no valida.")

class MenuCalificacion:
                    def __init__(self):
                        self.modelo = None

                    def mostrarCondiciones(self, usuario):

                        self.modelo = Autoevaluacion(usuario[0])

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

                        self.menuCalificacion(idCondicion, idItem, usuario)

                    def menuCalificacion(self, idCondicion, idItem, usuario):

                        print(f"\nCondicion seleccionada: {idCondicion}")
                        print(f"Item seleccionado: {idItem}")

                        while True:

                            print("""
                            MENU DE CALIFICACION

                            1. Colocar calificacion
                            2. Ver calificaciones
                            3. Cambiar calificacion
                            4. Subir calificacion
                            5. Atras
                            """)

                            opcion = input("Seleccione una opcion: ")

                            if opcion == "1":
                                print("\nColocar calificacion...")

                            elif opcion == "2":
                                print("\nVer calificaciones...")

                            elif opcion == "3":
                                print("\nCambiar calificacion...")

                            elif opcion == "4":
                                print("\nSubir calificacion...")

                            elif opcion == "5":
                                return

                            else:
                                print("\nOpcion no valida.")