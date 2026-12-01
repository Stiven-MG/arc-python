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
        regional = input("¿Cual es la regional que pertenece?: ")
        centro = input("¿Cual es el centro que pertence?: ")
        rol = input("¿Cual es su rol en el sena?: ")
        area = input("¿A que área pertenece?: ")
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
                print(f"\nBienvenid@ {login[1]}, ha ingresado correctamente en el sistema el {login[11]}")
                self.proximasAcciones(login)
        except Exception as e:
             print(f"\nLogin incorrecto!! Intentalo mas tarde")