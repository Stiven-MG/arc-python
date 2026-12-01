import usuarios.usuario as modelo

class Acciones:
    def registro(self):
        print("\nOk!! Vamos a registrarte en el sistema")

        nombre = input("¿Cual es tu nombre?: ")
        apellidos = input("¿Cuales son tus apellidos?: ")
        email = input("Introduce tu email: ")
        tipodoc = input("""¿Cual es tu tipo de documento?:
            - Tarjeta de Identidad (TI)
            - Cédula de Ciudadania (CC)
            - Libreta Militar (LM)
            - Pasaporte (PSP)
            - Cédula de Extranjería (CEXT)    
        """)
        documento = input("Introduce tu numero de documento: ")
        regional = input("""¿Cual es la regional que pertenece?: 
            - Cauca (1)    
        """)
        centro = input("""¿Cual es el centro que pertence?: 
            - Centro agropecuario (1)
            - Centro de Comercio y Servicios (2)
            - Centro de Teleinformática y Producción Industrial (3)
        """)
        rol = input("""¿Cual es su rol en el sena?: 
            - Aseguramiento de la calidad (1)
            - Instructor (2)
            - Coordinador (3)
        """)

        area = input("""¿A que área pertenece?: 
            - Área de Gestión Administrativa (1)
        """)

        password = input("Digita la contraseña: ")

        usuario = modelo.Usuario(nombre, apellidos, email, tipodoc, documento, regional, centro, rol, area, password)
        registro = usuario.registrar()

        if registro[0] >= 1:
            print(f"\nPerfecto {registro[1].nombre} te has registrado con email {registro[1].email} y rol {registro[1].rol}")
        else:
            print("\nNo te has registrado correctamente")

    def login(self):
        print("\nVale!! Identificate en el sistema")

        try:
            email = input("Introduce tu email: ")
            password = input("Digita la contraseña: ")

            usuario = modelo.Usuario('', '', email, '', '', '', '', '', '', password)
            login = usuario.identificar()

            if email == login[3]:
                print(f"\nBienvenid@ {login[1]}, ha ingresado correctamente en el sistema")
                self.proximasAcciones(login)
        except Exception as e:
             print(f"\nLogin incorrecto!! Intentalo mas tarde")

    def accionesAseguramiento(self, usuario):
        print("""
        Acciones disponibles:
        - Mostrar registros calificados (mostrarReg)
            * Subir Registro (subirReg)
            * Subir resolucion de calificacion (subirResCal)
        - Mostrar condiciones (mostrarCond)
            * Mostar items (mostrarItems)
                ~ Subir evidencias (subirEvid)
        - Mostrar roles evaluadores (mostrarRoles)
            * Asignar rol evaluador (asignarRol)
        - Calificar evidencias (calificar)
            * Mostrar evidencias (mostrarEvid)
        - Salir (salir)
        """)

    def accionesEvaluador(self, usuario):
            print("""
            Acciones disponibles:
            - Mostrar condiciones (mostrarCond)
                * Mostar items (mostrarItems)
            - Mostrar roles evaluadores (mostrarRoles)
                * Asignar rol evaluador (asignarRol)
            - Calificar evidencias (calificar)
                * Mostrar evidencias (mostrarEvid)
            - Salir (salir)
            """)