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

    def crearEspacio(self, codigoPrograma):
        try:
            database.start_transaction()

            sqlPrograma = """
                SELECT idRegistro, idDireccion_FK
                FROM programa
                WHERE codigoRegistro = %s
            """
            cursor.execute(sqlPrograma, (codigoPrograma,))
            programa = cursor.fetchone()

            if not programa:
                database.rollback()
                return [False, "No se encontró el programa."]

            idRegistro = programa[0]
            idDireccion = programa[1]

            sqlExiste = """
                SELECT COUNT(*)
                FROM evidencias
                WHERE idRegistro_FK = %s
            """
            cursor.execute(sqlExiste, (idRegistro,))
            existe = cursor.fetchone()[0]

            if existe > 0:
                database.rollback()
                return [False, "Este programa ya tiene un espacio de autoevaluación."]

            sqlItems = """
                SELECT idItems
                FROM items
                WHERE idDireccion_FK = %s
            """
            cursor.execute(sqlItems, (idDireccion,))
            items = cursor.fetchall()

            if not items:
                database.rollback()
                return [False, "No hay ítems registrados para este programa."]

            sqlEvidencia = """
                INSERT INTO evidencias (idItem_FK, idRegistro_FK)
                VALUES (%s, %s)
            """

            sqlAutoevaluacion = """
                INSERT INTO autoevaluacion (idEvidencia_FK, idUsuario_FK)
                VALUES (%s, %s)
            """

            sqlAsignacion = """
                INSERT INTO asignacionusuarios (idUsuario_FK, idEvidencia_FK)
                VALUES (%s, %s)
            """

            for item in items:

                cursor.execute(
                    sqlEvidencia,
                    (item[0], idRegistro)
                )

                idEvidencia = cursor.lastrowid

                cursor.execute(
                    sqlAutoevaluacion,
                    (idEvidencia, self.idUsuario)
                )

                cursor.execute(
                    sqlAsignacion,
                    (self.idUsuario, idEvidencia)
                )

            database.commit()
            return [
                True,
                f"Espacio creado correctamente. Se generaron {len(items)} registros de evidencias."
            ]

        except Exception as error:
            database.rollback()
            return [False, f"Error al crear el espacio: {error}"]

    # CONSULTAR PROGRAMAS 
    def consultarProgramas(self, idCentro):

        sql = """
            SELECT idRegistro, nombreRegistro, codigoRegistro
            FROM programa  
            WHERE centroRegistro_FK = %s
        """

        cursor.execute(sql, (idCentro,))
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

class Roles:
    def listarRoles(self):
        sql = """
            SELECT idrolsena, nombreSena
            FROM rolsena
        """
        cursor.execute(sql)
        roles = cursor.fetchall()

        return roles

    def consultarProgramas(self, idCentro):
    
            sql = """
                SELECT idRegistro, nombreRegistro, codigoRegistro
                FROM programa  
                WHERE centroRegistro_FK = %s
            """
    
            cursor.execute(sql, (idCentro,))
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

    def guardarRoles(self, idRegistro, idCondicion, idItem, asignaciones):
        columnasPermitidas = [
        "idAsigCf_FK1",
        "idAsigCf_FK2",
        "idAsigCf_FK3",
        "idAsigCf_FK4"
        ]

        if not asignaciones or not all(
        campo in columnasPermitidas for campo in asignaciones
        ):
            return False

        campos = ", ".join(
            f"{campo} = %s" for campo in asignaciones
        )

        valores = list(asignaciones.values())

        sql = f"""
            UPDATE items
            SET {campos}
            WHERE idItems = %s
            AND idRegistro_FK = %s
        """
        valores = list(asignaciones.values())
        valores.extend([idItem, idCondicion, idRegistro])
        try:
            cursor.execute(sql, valores)
            database.commit()

            return cursor.rowcount
        except Exception as e:
            print(f"Error al guardar asignaciones: {e}")
            return False

    def registrarEvidencias(self, idRegistro, idCondicion, idItem):
    
            asignaciones = {}
    
            # Archivo 1 obligatorio
            archivo = input("Ingrese la evidencia 1 (obligatorio): ")
    
            while not archivo.strip():
                print("La evidencia 1 es obligatoria.")
                archivo = input("Ingrese evidencia 1: ")
    
            asignaciones["idAsigCf_FK1"] = archivo
    
            # Archivos adicionales opcionales
            for i in range(2, 6):
    
                respuesta = input(f"¿Desea agregar el archivo {i}? (Y/N): ").lower()
    
                if respuesta != "y":
                    break
    
                archivo = input(f"Ingrese evidencia {i}: ")
    
                asignaciones[f"idAsigCf_FK{i}"] = archivo
    
            resultado = self.modelo.guardarAsignaciones(
                idRegistro,
                idCondicion,
                idItem,
                asignaciones
            )
    
            if resultado is not False and resultado > 0:
                print("\n¡Evidencias guardadas correctamente!")
    
            elif resultado == 0:
                print("\nNo se realizaron cambios.")
    
            else:
                print("\nNo fue posible guardar las evidencias.")