import usuarios.usuario as modelo
import aseguramiento.acciones
class Acciones:
    
    def registro(self):
        print("\nOk!! Vamos a registrarte en el sistema")

        nombre = input("¿Cual es tu nombre?: ")
        apellidos = input("¿Cuales son tus apellidos?: ")
        def validarCorreo(correo):
                return correo.lower().strip().endswith("@soy.sena.edu.co")
        while True:
            email = input("Correo institucional: ").strip()

            if validarCorreo(email):
                break
            else:
                print("ERROR: Solo se permiten correos @soy.sena.edu.co")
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

        password = input("Digita la contraseña: ")

        usuario = modelo.Usuario(nombre, apellidos, email, tipodoc, documento, regional, centro, rol, password)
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

            usuario = modelo.Usuario('', '', email, '', '', '', '', '', password)
            login = usuario.identificar()

            if email == login[3]:
                print(f"\nBienvenid@ {login[1]}, ha ingresado correctamente en el sistema")
                self.accionesAseguramiento(login)

        except Exception as e:
             print(f"\nLogin incorrecto!! Intentalo mas tarde")

    
    def accionesAseguramiento(self, usuario):
        print("""
        Acciones disponibles:
        - Registros calificados (1)
        - Autoevaluacion (2)
        - Roles evaluadores (3)
        - Calificacion (4) 
        - Renovacion de registro calificado (5)
        - Salir (6)
        """)

        opcion = input("Seleccione una opcion: ")
        hazEl = aseguramiento.acciones.Acciones()

        if opcion == "1":
            hazEl.registrocalificado(usuario)
            self.accionesAseguramiento(usuario)
        elif opcion == "2":
            hazEl.autoevaluacion(usuario)
            self.accionesAseguramiento(usuario)
        elif opcion == "3":
            hazEl.roles(usuario)
            self.accionesAseguramiento(usuario)
        elif opcion == "4":
            hazEl.calificacion(usuario)
            self.accionesAseguramiento(usuario)
        elif opcion == "5":
            hazEl.renovacion(usuario)
            self.accionesAseguramiento(usuario)
        elif opcion == "6":
            print("\nSaliendo del sistema...")
            exit()
        else:
            print("\nOpcion no valida. Intente nuevamente.")

    # def accionesEvaluador(self, usuario):
    #         print("""
    #         Acciones disponibles:
    #         - Mostrar condiciones (1)
    #             * Mostar items (1)
    #             * Atras (2)
    #         - Mostrar roles evaluadores (2)
    #             * Asignar rol evaluador (1)
    #             * Atras (2)
    #         - Autoevaluacion (3) 
    #             * Mostrar evidencias (1)
    #             * Calificar evidencia (2)
    #                 ~ Colocar calificacion (1)
    #                 ~ Ver calificaciones (2)
    #                 ~ Cambiar calificacion (3)
    #                 ~ Subir Calificacion (4)
    #                 ~ Atras (5)
    #             * Atras (3)
    #         - Salir (4)
    #         """)