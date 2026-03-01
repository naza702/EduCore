CREATE DATABASE educore_saas;
USE educore_saas;

CREATE TABLE instituciones (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(150) NOT NULL,
  direccion VARCHAR(255),
  telefono VARCHAR(50),
  email VARCHAR(150),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE roles (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE usuarios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  institucion_id INT NOT NULL,
  rol_id INT NOT NULL,
  nombre_usuario VARCHAR(100) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  activo BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (institucion_id) REFERENCES instituciones(id)
    ON DELETE CASCADE,
  FOREIGN KEY (rol_id) REFERENCES roles(id)
);

CREATE TABLE cursos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  institucion_id INT NOT NULL,
  nombre VARCHAR(50) NOT NULL,
  año INT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (institucion_id) REFERENCES instituciones(id)
    ON DELETE CASCADE
);

CREATE TABLE alumnos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  usuario_id INT UNIQUE,
  curso_id INT NOT NULL,
  dni VARCHAR(20) NOT NULL,
  nombre VARCHAR(100) NOT NULL,
  estado ENUM('activo','egresado','baja') DEFAULT 'activo',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
    ON DELETE SET NULL,
  FOREIGN KEY (curso_id) REFERENCES cursos(id)
    ON DELETE CASCADE
);

CREATE TABLE preceptores (
  id INT AUTO_INCREMENT PRIMARY KEY,
  usuario_id INT NOT NULL UNIQUE,
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
    ON DELETE CASCADE
);

CREATE TABLE preceptor_curso (
  preceptor_id INT,
  curso_id INT,
  PRIMARY KEY (preceptor_id, curso_id),
  FOREIGN KEY (preceptor_id) REFERENCES preceptores(id)
    ON DELETE CASCADE,
  FOREIGN KEY (curso_id) REFERENCES cursos(id)
    ON DELETE CASCADE
);

CREATE TABLE asistencias (
  id INT AUTO_INCREMENT PRIMARY KEY,
  alumno_id INT NOT NULL,
  fecha DATE NOT NULL,
  estado ENUM('presente','ausente') NOT NULL,
  justificada BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (alumno_id) REFERENCES alumnos(id)
    ON DELETE CASCADE,
  UNIQUE (alumno_id, fecha),
  INDEX (fecha),
  INDEX (alumno_id)
);

CREATE TABLE novedades (
  id INT AUTO_INCREMENT PRIMARY KEY,
  curso_id INT NOT NULL,
  titulo VARCHAR(150),
  texto TEXT NOT NULL,
  fecha DATE NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (curso_id) REFERENCES cursos(id)
    ON DELETE CASCADE,
  INDEX (curso_id),
  INDEX (fecha)
);

CREATE TABLE logs (
  id INT AUTO_INCREMENT PRIMARY KEY,
  usuario_id INT,
  accion VARCHAR(255),
  fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
    ON DELETE SET NULL
);

INSERT INTO roles (nombre) VALUES
('admin'),
('secretaria'),
('preceptor'),
('alumno');

INSERT INTO instituciones (nombre, direccion, telefono, email)
VALUES (
  'Instituto Educativo EduCore',
  'Av. Siempre Viva 742, Córdoba, Argentina',
  '+54 351 1234567',
  'contacto@educore.com'
);

SELECT * FROM roles;
SELECT * FROM instituciones;

INSERT INTO usuarios (institucion_id, rol_id, nombre_usuario, password_hash)
VALUES (
  1,
  1,
  'admin',
  '$2b$10$EjemploHashTemporal1234567890'
);

INSERT INTO cursos (institucion_id, nombre, año)
VALUES (1, '6°B', 2026);

INSERT INTO usuarios (institucion_id, rol_id, nombre_usuario, password_hash)
VALUES (1, 3, 'preceptor1', '$2b$10$EjemploHashTemporal1234567890');

INSERT INTO preceptores (usuario_id)
VALUES (2);

INSERT INTO preceptor_curso (preceptor_id, curso_id)
VALUES (1, 1);

INSERT INTO usuarios (institucion_id, rol_id, nombre_usuario, password_hash)
VALUES (1, 4, 'alumno1', '$2b$10$EjemploHashTemporal1234567890');

INSERT INTO alumnos (usuario_id, curso_id, dni, nombre)
VALUES (3, 1, '40123456', 'Nazareno Manriquez');