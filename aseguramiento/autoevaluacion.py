import usuarios.conexion as conexion
from datetime import datetime, timedelta
import calendar

connect = conexion.conectar()
database = connect[0]
cursor = connect[1]

class ProgramaN:

    def __init__(self, nombre="", codigo="", version=1):
        self.nombre = nombre
        self.codigo = codigo
        self.version = version

    def listarProgramas(self):

        sql = """
            SELECT idProgramaN, nombre, codigo, version
            FROM programasnacional
            ORDER BY idProgramaN DESC
        """

        cursor.execute(sql)
        return cursor.fetchall()

    def guardar(self):

        sql = """
            INSERT INTO programasnacional
            (nombre, codigo, version)
            VALUES (%s, %s, %s)
        """

        try:
            cursor.execute(sql, (
                self.nombre,
                self.codigo,
                self.version
            ))

            database.commit()

            return [cursor.rowcount, self]

        except Exception as e:
            database.rollback()
            print(f"Error al registrar programa: {e}")
            return [0, self]
class RegistroCalificado:

    def __init__(self, idProgramaN=0, idCentro=0, modalidad="",
                 fechaInicio="", circular="", nombre="", codigo="", version=""):

        self.idProgramaN = idProgramaN
        self.idCentro = idCentro
        self.modalidad = modalidad
        self.fechaInicio = fechaInicio
        self.circular = circular
        self.nombre = nombre
        self.codigo = codigo
        self.version = version

    def listarProgramasNacionales(self):
        sql = """
            SELECT idProgramaN, nombre, codigo, version
            FROM programasnacional
        """
        cursor.execute(sql)
        return cursor.fetchall()
    
    def sumarMeses(self, fecha, meses):

        mes = fecha.month - 1 + meses
        anio = fecha.year + mes // 12
        mes = mes % 12 + 1

        dia = min(
            fecha.day,
            calendar.monthrange(anio, mes)[1]
        )

        return fecha.replace(
            year=anio,
            month=mes,
            day=dia
        )

    def calcularFecha(self):

        fechaInicio = datetime.strptime(
            self.fechaInicio, "%Y-%m-%d"
        ).date()
        fechaFinal = self.sumarMeses(fechaInicio, 84)
        fechaRenovacion = fechaFinal - timedelta(days=367)
        primeraAutoevaluacion = self.sumarMeses(fechaInicio, 30)
        segundaAutoevaluacion = self.sumarMeses(fechaInicio, 60)

        return (
            fechaFinal,
            fechaRenovacion,
            primeraAutoevaluacion,
            segundaAutoevaluacion
        )

    def guardar(self):

        fechas = self.calcularFecha()

        sql = """
            INSERT INTO programa
            (
                idProgramaN_FK,
                centroRegistro_FK,
                modalidad,
                formacion,
                mesesDuracion,
                fechaInicio,
                fechaFinal,
                fechaRN,
                fechaAV1,
                fechaAV2,
                circular
            )
            VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
        """

        datos = (
            self.idProgramaN,
            self.idCentro,
            self.modalidad,
            "Tecnologo",
            84,
            self.fechaInicio,
            fechas[0],
            fechas[1],
            fechas[2],
            fechas[3],
            self.circular
        )

        try:
            cursor.execute(sql, datos)
            database.commit()

            self.mostrarResumen()

            print("\n¡Registro calificado creado correctamente!")

            return [cursor.rowcount, self]

        except Exception as e:
            database.rollback()
            print(f"Error al registrar el programa: {e}")
            return [0, self]
    def mostrarResumen(self):
        fechas = self.calcularFecha()

        print("\n" + "=" * 45)
        print("       RESUMEN DEL REGISTRO CALIFICADO")
        print("=" * 45)

        print(f"ID Programa nacional: {self.idProgramaN}")
        print(f"Centro: {self.idCentro}")
        print(f"Modalidad: {self.modalidad}")
        print("Formación: Tecnólogo")
        print(f"Fecha de inicio: {self.fechaInicio}")
        print(f"Fecha de finalización: {fechas[0]}")
        print(f"Fecha de renovación: {fechas[1]}")
        print(f"Primera autoevaluación: {fechas[2]}")
        print(f"Segunda autoevaluación: {fechas[3]}")
        print(f"Circular: {self.circular}")

        print("=" * 45)
    def listarRegistros(self, idCentro):

        sql = """
            SELECT
                p.idRegistro,
                pn.nombre,
                pn.codigo,
                p.modalidad,
                pn.version
            FROM programa p
            INNER JOIN programasnacional pn
                ON p.idProgramaN_FK = pn.idProgramaN
            WHERE p.centroRegistro_FK = %s
        """

        cursor.execute(sql, (idCentro,))
        return cursor.fetchall()

    
class Autoevaluacion:

    def __init__(self, idUsuario):
        self.idUsuario = idUsuario

    def consultarEvidencias(self, idRegistro, idItem):
        sql = """
            SELECT
                idEvidencia,
                evidencia1,
                evidencia2,
                evidencia3,
                evidencia4,
                evidencia5
            FROM evidencias
            WHERE idRegistro_FK = %s
            AND idItem_FK = %s
        """

        cursor.execute(sql, (idRegistro, idItem))
        return cursor.fetchone()

    def crearEspacio(self, codigoPrograma, idCentro):
        try:
            database.start_transaction()

            sqlPrograma = """
                SELECT p.idRegistro, p.idDireccion_FK
                FROM programa p
                INNER JOIN programasnacional pn
                    ON p.idProgramaN_FK = pn.idProgramaN
                WHERE pn.codigo = %s
                AND p.centroRegistro_FK = %s
            """
            cursor.execute(sqlPrograma, (codigoPrograma, idCentro))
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
            SELECT
                p.idRegistro,
                pn.nombre,
                pn.codigo,
                pn.version
            FROM programa p
            INNER JOIN programasnacional pn
                ON p.idProgramaN_FK = pn.idProgramaN
            WHERE p.centroRegistro_FK = %s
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
        valores.extend([idItem, idRegistro])

        sql = f"""
            UPDATE evidencias
            SET {campos}
            WHERE idItem_FK = %s
            AND idRegistro_FK = %s
        """

        try:
            cursor.execute(sql, valores)
            database.commit()
            return cursor.rowcount

        except Exception as e:
            database.rollback()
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
                SELECT
                    p.idRegistro,
                    pn.nombre,
                    pn.codigo,
                    pn.version
                FROM programa p
                INNER JOIN programasnacional pn
                    ON p.idProgramaN_FK = pn.idProgramaN
                WHERE p.centroRegistro_FK = %s 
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
    def consultarItems(self, idRegistro, idCondicion):

        sql = """
            SELECT
                i.idItems,
                i.nombreItem
            FROM items i
            INNER JOIN evidencias e
                ON i.idItems = e.idItem_FK
            WHERE e.idRegistro_FK = %s
            AND i.idcondicion_FK = %s
        """

        cursor.execute(sql, (idRegistro, idCondicion))
        return cursor.fetchall()

    def guardarAsignaciones(self, idRegistro, idCondicion, idItem, idUsuario, asignaciones):
        try:
            print("ID Registro:", idRegistro)
            print("ID Condición:", idCondicion)
            print("ID Item:", idItem)
            print("ID Usuario:", idUsuario)
            sqlEvidencia = """
                SELECT e.idEvidencia
                FROM evidencias e
                INNER JOIN items i ON e.idItem_FK = i.idItems
                WHERE e.idRegistro_FK = %s
                AND i.idcondicion_FK = %s
                AND e.idItem_FK = %s
            """

            cursor.execute(
                sqlEvidencia,
                (idRegistro, idCondicion, idItem)
            )

            evidencia = cursor.fetchone()
            print("Evidencia encontrada:", evidencia)
            if not evidencia:
                print("\nNo se encontró la evidencia del ítem seleccionado.")
                return False

            idEvidencia = evidencia[0]

            sqlAsignacion = """
                UPDATE asignacionusuarios
                SET
                    idAsigCf_FK1 = %s,
                    idAsigCf_FK2 = %s,
                    idAsigCf_FK3 = %s,
                    idAsigCf_FK4 = %s
                WHERE idUsuario_FK = %s
                AND idEvidencia_FK = %s
            """

            valores = (
                asignaciones[0],
                asignaciones[1],
                asignaciones[2],
                asignaciones[3],
                idUsuario,
                idEvidencia
            )

            if cursor.rowcount == 0:
                database.rollback()
                print("\nNo se encontró la asignación del usuario para esta evidencia.")
                return False

            database.commit()

            return True

        except Exception as error:

            database.rollback()

            print(f"\nError al guardar las asignaciones: {error}")

            return False
    def consultarAsignaciones(self, idRegistro, idItem):

        sql = """
            SELECT
                i.idItems,
                i.nombreItem,
                r1.nombreSena,
                r2.nombreSena,
                r3.nombreSena,
                r4.nombreSena
            FROM asignacionusuarios a
            LEFT JOIN evidencias e
                ON a.idEvidencia_FK = e.idEvidencia
            LEFT JOIN items i
                ON e.idItem_FK = i.idItems
            LEFT JOIN rolsena r1
                ON a.idAsigCf_FK1 = r1.idrolsena
            LEFT JOIN rolsena r2
                ON a.idAsigCf_FK2 = r2.idrolsena
            LEFT JOIN rolsena r3
                ON a.idAsigCf_FK3 = r3.idrolsena
            LEFT JOIN rolsena r4
                ON a.idAsigCf_FK4 = r4.idrolsena
            WHERE e.idRegistro_FK = %s
            AND e.idItem_FK = %s
        """

        cursor.execute(sql, (idRegistro, idItem))
        return cursor.fetchall()

class Calificacion:

    def consultarEvidencias(self, idRol):

        sql = """
            SELECT
                e.idEvidencia,
                i.idItems,
                i.nombreItem,
                e.evidencia1,
                e.evidencia2,
                e.evidencia3,
                e.evidencia4,
                e.evidencia5
            FROM asignacionusuarios a
            INNER JOIN evidencias e
                ON a.idEvidencia_FK = e.idEvidencia
            INNER JOIN items i
                ON e.idItem_FK = i.idItems
            WHERE
                (
                    a.idAsigCf_FK1 = %s
                    OR a.idAsigCf_FK2 = %s
                    OR a.idAsigCf_FK3 = %s
                    OR a.idAsigCf_FK4 = %s
                )
                AND (
                    e.evidencia1 IS NOT NULL
                    OR e.evidencia2 IS NOT NULL
                    OR e.evidencia3 IS NOT NULL
                    OR e.evidencia4 IS NOT NULL
                    OR e.evidencia5 IS NOT NULL
                )
        """

        cursor.execute(sql, (idRol, idRol, idRol, idRol))
        return cursor.fetchall()

    def consultarCalificaciones(self):
        sql = """
            SELECT
                c.idCondicion,
                c.nombreCondicion,
                i.idItems,
                i.nombreItem,
                e.idEvidencia,
                a.calificacion1,
                a.calificacion2,
                a.calificacion3,
                a.calificacion4
            FROM autoevaluacion a
            INNER JOIN evidencias e
                ON a.idEvidencia_FK = e.idEvidencia
            INNER JOIN items i
                ON e.idItem_FK = i.idItems
            INNER JOIN condicion c
                ON i.idcondicion_FK = c.idCondicion
            ORDER BY c.idCondicion, i.idItems
        """

        cursor.execute(sql)
        return cursor.fetchall()
    
    def guardarCalificacion(self, idEvidencia, idRol, nota):
        try:
            sql = """
                SELECT
                    idAsigCf_FK1,
                    idAsigCf_FK2,
                    idAsigCf_FK3,
                    idAsigCf_FK4
                FROM asignacionusuarios
                WHERE idEvidencia_FK = %s
            """

            cursor.execute(sql, (idEvidencia,))
            asignacion = cursor.fetchone()

            if not asignacion:
                return [False, "No existe una asignación para esta evidencia."]

            campos = [
                "calificacion1",
                "calificacion2",
                "calificacion3",
                "calificacion4"
            ]

            campo = None

            for i, rol in enumerate(asignacion):
                if rol == idRol:
                    campo = campos[i]
                    break

            if campo is None:
                return [False, "No tienes permiso para calificar esta evidencia."]

            sql = f"""
                    SELECT {campo}
                    FROM autoevaluacion
                    WHERE idEvidencia_FK = %s
                """

            cursor.execute(sql, (idEvidencia,))
            calificacionActual = cursor.fetchone()

            if not calificacionActual:
                return [False, "No existe el registro de autoevaluación."]

            sql = f"""
                UPDATE autoevaluacion
                SET {campo} = %s
                WHERE idEvidencia_FK = %s
            """

            cursor.execute(sql, (nota, idEvidencia))

            if cursor.rowcount == 0:
                database.rollback()
                return [False, "No se encontró el registro de autoevaluación."]

            database.commit()

            return [True, "Calificación guardada correctamente."]

        except Exception as error:
            database.rollback()
            print("Error:", error)
            return [False, "Ocurrió un error al guardar la calificación."]

class Renovacion:
    def crearRenovacion(self, idRegistro, tipoAutoevaluacion, fechaInicio):

        renovaciones = self.consultarRenovaciones(idRegistro)

        existentes = [r[0] for r in renovaciones]

        if tipoAutoevaluacion in existentes:
            print("\nEsta autoevaluación ya fue creada.")
            return False

        sql = """
            INSERT INTO renovacion
            (idRegistro_FK, tipoAutoevaluacion, fechaInicio)
            VALUES (%s, %s, %s)
        """

        try:
            cursor.execute(sql, (idRegistro, tipoAutoevaluacion, fechaInicio))
            database.commit()

            print("\n¡Espacio de autoevaluación creado correctamente!")
            return True

        except Exception as e:
            database.rollback()
            print(f"\nError al crear la autoevaluación: {e}")
            return False

    
    def consultarRenovaciones(self, idRegistro):
        sql = """
            SELECT tipoAutoevaluacion
            FROM renovacion
            WHERE idRegistro_FK = %s
        """

        cursor.execute(sql, (idRegistro,))
        return cursor.fetchall()

