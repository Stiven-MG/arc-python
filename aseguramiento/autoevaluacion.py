import usuarios.conexion as conexion

connect = conexion.conectar()
database = connect[0]
cursor = connect[1]

class autoevaluacion:
    def __init__(self, idUsuario, titulo, descripcion, archivo):
        self.idUsuario = idUsuario
        self.titulo = titulo
        self.descripcion = descripcion
        self.archivo = archivo