import usuarios.conexion as conexion

connect = conexion.conectar()
database = connect[0]
cursor = connect[1]
class RegistroCalificado:
    def __init__(self, documento= "", fechaInicio= ""):
        self.documento = documento
        self.fechaInicio = fechaInicio

    def guardar(self):
        sql = "INSERT INTO registrocalificado (acta,fechaInicio)VALUES(%s, %s)"
        fechaRegistro = (self.documento, self.fechaInicio)

        cursor.execute(sql, fechaRegistro)
        database.commit()

        return [cursor.rowcount, self]
class Autoevaluacion:

    def __init__(self, idUsuario):
        self.idUsuario = idUsuario

    # CONSULTAR CONDICIONES
    def consultarCondiciones(self):

        sql = """
            SELECT idCondicion, nombreCondicion
            FROM condicion
        """

        cursor.execute(sql)
        condiciones = cursor.fetchall()

        return condiciones

    # CONSULTAR ITEMS SEGUN LA CONDICION
    def consultarItems(self, idCondicion):

        sql = """
            SELECT idItems, nombreItem
            FROM items
            WHERE idcondicion_FK = %s
        """

        cursor.execute(sql, (idCondicion,))
        items = cursor.fetchall()

        return items