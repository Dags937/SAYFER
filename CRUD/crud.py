from conexion import conectar

def crear_usuario(nombre, apellido, fecha_registro, rol, estado="activo"):
    conexion = conectar()
    cursor = conexion.cursor()

    sql = """
    INSERT INTO usuario (nombre, apellido, fecha_registro, rol, estado)
    VALUES (%s, %s, %s, %s, %s)
    """

    valores = (nombre, apellido, fecha_registro, rol, estado)

    cursor.execute(sql, valores)
    conexion.commit()

    print("Usuario creado correctamente")

    cursor.close()
    conexion.close()

crear_usuario("Zamir", "Perez", "2026-02-12", "Trabajador", "Activo")

