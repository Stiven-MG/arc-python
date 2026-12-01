import mysql.connector
# import datetime
import hashlib
import usuarios.conexion as conexion

connect = conexion.conectar()
database = connect[0]
cursor = connect[1]

class Usuario:
    def __init__(self, nombre, apellidos, email, tipodoc, documento, regional, centro, rol, area, password):
        self.nombre = nombre
        self.apellidos = apellidos
        self.email = email
        self.tipodoc = tipodoc
        self.documento = documento
        self.regional = regional
        self.centro = centro
        self.rol = rol
        self.area = area
        self.password = password
        

    def registrar(self):
        # fecha = datetime.datetime.now()

        # Cifrar contraseña
        cifrado = hashlib.sha256()
        cifrado.update(self.password.encode('utf8'))

        sql = """INSERT INTO usuarios (
                nombreUsuario,
                apellidoUsuario,
                correoUsuario,
                tipoDocumentoU,
                numeroDocumentoU,
                idRegional_FK,
                centroUsuario_FK,
                idRol_FK,
                claveUsuario,
                idArea_FK,
                estadoUsuario
            ) 
            VALUES(%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, 'activo')"""
        usuario = (self.nombre, self.apellidos, self.email, self.tipodoc, self.documento, self.regional, self.centro, self.rol, cifrado.hexdigest(), self.area)

        try:
            cursor.execute(sql, usuario)
            database.commit()
            result = [cursor.rowcount, self]
        except: 
            result = [0, self]
        return result
    
    def identificar(self):
        # Consulta para comprobar si existe el usuario
        sql = "SELECT * FROM usuarios WHERE correoUsuario = %s AND claveUsuario = %s AND estadoUsuario = %s"

        # Cifrar contraseña
        cifrado = hashlib.sha256()
        cifrado.update(self.password.encode('utf8'))

        # Datos para la consulta
        usuario = (self.email, cifrado.hexdigest(), 'activo')

        cursor.execute(sql, usuario)
        result = cursor.fetchone()

        return result