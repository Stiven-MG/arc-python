import usuarios.conexion as conexion

connect = conexion.conectar()
database = connect[0]
cursor = connect[1]
class Autoevaluacion:

    def __init__(self, idUsuario):
        self.idUsuario = idUsuario

    # CONSULTAR CONDICIONES
    def consultarCondiciones(self):

        connect = conexion.conectar()
        cursor = connect[1]

        sql = """
            SELECT idCondicion, nombreCondicion
            FROM condicion
        """

        cursor.execute(sql)
        condiciones = cursor.fetchall()

        return condiciones

    # CONSULTAR ITEMS SEGUN LA CONDICION
    def consultarItems(self, idCondicion):

        connect = conexion.conectar()
        cursor = connect[1]

        sql = """
            SELECT idItems, nombreItem
            FROM items
            WHERE idcondicion_FK = %s
        """

        cursor.execute(sql, (idCondicion,))
        items = cursor.fetchall()

        return items