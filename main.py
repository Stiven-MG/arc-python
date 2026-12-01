"""
Proyecto python y Mysql por consola
- Abrir un asistente
- Login o registro
- Si elegimos registro, creara un usuario en la base de datos
- Si elegimos login, identifica al usuario y nos pregunta
- Dependiendo del rol logeado. 
    *Si somos administrador/Aseguramiento
        - Mostrar y subir registros calificados
        - Mostrar condiciones 
        - Mostrar items de una condicion
        - Mostrar y subir evidencia de un item
        - Mostrar roles evaluadores
        - Asignar evaluador
        - Calificar evidencias
            - Calificar o ver evidencia
    *Si somos otro rol
        - Mostrar condiciones
        - Mostrar evidencias
        - Calificar evidencias
            - Calificar o ver evidencia
    
"""


print("""
Acciones disponibles:
    - registro
    - login
""")