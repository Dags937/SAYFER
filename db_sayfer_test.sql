CREATE DATABASE inventario_sayfer_2025;
USE inventario_sayfer_2025;

-- Usuarios
CREATE TABLE usuario (
	id_usuario INT AUTO_INCREMENT PRIMARY KEY,
	nombre VARCHAR(100) NOT NULL,
	apellido VARCHAR(100) NOT NULL,
	fecha_registro DATE NOT NULL,
	rol VARCHAR(100) NOT NULL,
	estado ENUM('activo', 'inactivo') NOT NULL DEFAULT 'activo'
);

-- Galpones
CREATE TABLE galpon (
	id_galpon INT AUTO_INCREMENT PRIMARY KEY,
	nombre VARCHAR(50) NOT NULL,
	capacidad INT NOT NULL
);

-- Ciclos de Producción
CREATE TABLE ciclo_produccion (
	id_ciclo INT AUTO_INCREMENT PRIMARY KEY,
	nombre_ciclo VARCHAR(20) NOT NULL,
	fecha_inicio DATE NOT NULL,
	fecha_fin DATE DEFAULT NULL
);

-- Relación Galpón - Ciclo de Producción
CREATE TABLE galpon_ciclo_produccion (
	id_galpon INT NOT NULL,
	id_ciclo INT NOT NULL,
	fecha_inicio DATE NOT NULL,
	fecha_fin DATE,
	PRIMARY KEY (id_galpon, id_ciclo),
	FOREIGN KEY (id_galpon) REFERENCES galpon(id_galpon),
	FOREIGN KEY (id_ciclo) REFERENCES ciclo_produccion(id_ciclo)
);

-- Catálogo de Unidades de Medida
CREATE TABLE unidad_medida (
	id_unidad INT AUTO_INCREMENT PRIMARY KEY,
	nombre_unidad VARCHAR(50) NOT NULL
);

-- Catálogo de Tipos de Alimento
CREATE TABLE tipo_alimento (
	id_tipo_alimento INT AUTO_INCREMENT PRIMARY KEY,
	nombre VARCHAR(100) NOT NULL,
	descripcion VARCHAR(200)
);

-- Ingreso de Alimentos
CREATE TABLE ing_alimento (
	id_ing_alimento INT AUTO_INCREMENT PRIMARY KEY,
	id_tipo_alimento INT NOT NULL,
	cantidad INT NOT NULL,
	id_unidad INT NOT NULL,
	fecha_ingreso DATE NOT NULL,
	valor_unitario DECIMAL(10,2),
	valor_total DECIMAL(10,2),
	FOREIGN KEY (id_tipo_alimento) REFERENCES tipo_alimento(id_tipo_alimento),
	FOREIGN KEY (id_unidad) REFERENCES unidad_medida(id_unidad)
);

-- Tabla para control de stock de alimentos
CREATE TABLE stock_alimento (
	id_tipo_alimento INT PRIMARY KEY,
	cantidad_actual INT NOT NULL DEFAULT 0,
	id_unidad INT NOT NULL,
	FOREIGN KEY (id_tipo_alimento) REFERENCES tipo_alimento(id_tipo_alimento),
	FOREIGN KEY (id_unidad) REFERENCES unidad_medida(id_unidad)
);

-- Administración de Alimentos
CREATE TABLE admi_alimento (
	id_admi_alimento INT AUTO_INCREMENT PRIMARY KEY,
	id_tipo_alimento INT NOT NULL,
	id_galpon INT NOT NULL,
	id_ciclo INT NOT NULL,
	id_usuario INT NOT NULL,
	cantidad_utilizada INT NOT NULL,
	fecha_alimentacion DATE NOT NULL,
	FOREIGN KEY (id_tipo_alimento) REFERENCES tipo_alimento(id_tipo_alimento),
	FOREIGN KEY (id_ciclo) REFERENCES ciclo_produccion(id_ciclo),
	FOREIGN KEY (id_galpon) REFERENCES galpon(id_galpon),
	FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario)
);

-- Catálogo de Tipos de Medicamento
CREATE TABLE tipo_medicamento (
	id_tipo_medicamento INT AUTO_INCREMENT PRIMARY KEY,
	nombre VARCHAR(100) NOT NULL,
	descripcion VARCHAR(200)
);

-- Ingreso de Medicamentos
CREATE TABLE ing_medicamento (
	id_ing_medicamento INT AUTO_INCREMENT PRIMARY KEY,
	id_tipo_medicamento INT NOT NULL,
	cantidad INT NOT NULL,
	id_unidad INT NOT NULL,
	fecha_ingreso DATE NOT NULL,
	valor_unitario DECIMAL(10,2),
	valor_total DECIMAL(10,2),
	FOREIGN KEY (id_tipo_medicamento) REFERENCES tipo_medicamento(id_tipo_medicamento),
	FOREIGN KEY (id_unidad) REFERENCES unidad_medida(id_unidad)
);

-- Tabla para control de stock de medicamentos
CREATE TABLE stock_medicamento (
	id_tipo_medicamento INT PRIMARY KEY,
	cantidad_actual INT NOT NULL DEFAULT 0,
	id_unidad INT NOT NULL,
	FOREIGN KEY (id_tipo_medicamento) REFERENCES tipo_medicamento(id_tipo_medicamento),
	FOREIGN KEY (id_unidad) REFERENCES unidad_medida(id_unidad)
);

-- Administración de Medicamentos
CREATE TABLE admi_medicamento (
	id_admi_medicamento INT AUTO_INCREMENT PRIMARY KEY,
	id_tipo_medicamento INT NOT NULL,
	id_galpon INT NOT NULL,
	id_ciclo INT NOT NULL,
	id_usuario INT NOT NULL,
	dosis INT NOT NULL,
	id_unidad_dosis INT NOT NULL,
	fecha_administracion DATE NOT NULL,
	FOREIGN KEY (id_tipo_medicamento) REFERENCES tipo_medicamento(id_tipo_medicamento),
	FOREIGN KEY (id_ciclo) REFERENCES ciclo_produccion(id_ciclo),
	FOREIGN KEY (id_galpon) REFERENCES galpon(id_galpon),
	FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario),
	FOREIGN KEY (id_unidad_dosis) REFERENCES unidad_medida(id_unidad)
);

-- Tipos de Muerte
CREATE TABLE tipo_muerte (
	id_tipo_muerte INT AUTO_INCREMENT PRIMARY KEY,
	nombre VARCHAR(50) NOT NULL,
	descripcion VARCHAR(200) NOT NULL
);

-- Mortalidad
CREATE TABLE mortalidad (
	id_mortalidad INT AUTO_INCREMENT PRIMARY KEY,
	id_ciclo INT NOT NULL,
	id_galpon INT NOT NULL,
	id_tipo_muerte INT NOT NULL,
	fecha_muerte DATE NOT NULL,
	cantidad_muertos INT NOT NULL,
	causa VARCHAR(100) NOT NULL,
	FOREIGN KEY (id_ciclo) REFERENCES ciclo_produccion(id_ciclo) ON DELETE CASCADE,
	FOREIGN KEY (id_galpon) REFERENCES galpon(id_galpon) ON DELETE CASCADE,
	FOREIGN KEY (id_tipo_muerte) REFERENCES tipo_muerte(id_tipo_muerte) ON DELETE CASCADE
);
