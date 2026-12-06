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

    def listarRegistros(self, idCentro):
        sql = """SELECT idRegistro, nombreRegistro, codigoRegistro, modalidad, `version`
        FROM programa 
        WHERE centroRegistro_FK = %s"""

        cursor.execute(sql, (idCentro,))
        result = cursor.fetchall()

        return result   
    
class Autoevaluacion:

    def __init__(self, idUsuario):
        self.idUsuario = idUsuario

    # CONSULTAR CONDICIONES
    def consultarProgramas(self):

        sql = """
            SELECT idRegistro, nombreRegistro, codigoRegistro
            FROM programa  
            WHERE centroRegistro_FK = 1
        """

        cursor.execute(sql)
        registros = cursor.fetchall()

        return registros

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

    def guardarEvidencias(self, idRegistro, idCondicion, idItem, evidencias):
        columnasPermitidas = [
        "evidencia1",
        "evidencia2",
        "evidencia3",
        "evidencia4",
        "evidencia5"
        ]

        if not evidencias or not all(
        campo in columnasPermitidas for campo in evidencias
        ):
            return False

        campos = ", ".join(
            f"{campo} = %s" for campo in evidencias
        )

        valores = list(evidencias.values())

        sql = f"""
            UPDATE items
            SET {campos}
            WHERE idItems = %s
            AND idcondicion_FK = %s
            AND idRegistro_FK = %s
        """
        valores = list(evidencias.values())
        valores.extend([idItem, idCondicion, idRegistro])
        try:
            cursor.execute(sql, valores)
            database.commit()

            return cursor.rowcount
        except Exception as e:
            print(f"Error al guardar evidencias: {e}")
            return False