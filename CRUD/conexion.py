import mysql.connector
def conectar(): 
    return mysql.connector.connect(
    host="localhost",
    user="root",
    password="1234",
    database="inventario_sayfer",
    port=3307  # o 3306 según tu servidor
)

print("Conectado correctamente")