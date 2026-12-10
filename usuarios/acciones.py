import usuarios.usuario as modelo
import aseguramiento.acciones
from aseguramiento.autoevaluacion import Roles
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
        roles = Roles().listarRoles()

        print("\nROLES DISPONIBLES")

        if not roles:
            print("No hay roles registrados.")
            return

        for rol in roles:
            print(f"ID: {rol[0]} | Rol: {rol[1]}")

        while True:
            try:
                rol = int(input("\nSeleccione el ID de su rol: "))

                rolesDisponibles = [r[0] for r in roles]

                if rol in rolesDisponibles:
                    break
                else:
                    print("Seleccione un ID de rol válido.")

            except ValueError:
                print("Debe ingresar un número.")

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
                hazEl = aseguramiento.acciones.Acciones()
                hazEl.mostrarMenu(login)

        except Exception as e:
            print(f"\nError: {e}")