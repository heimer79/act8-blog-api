-- ============================================================
-- Actividad 8: Blog API - Esquema de base de datos MySQL
-- ============================================================

CREATE DATABASE IF NOT EXISTS blog_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE blog_db;

-- ------------------------------------------------------------
-- Tabla: autores
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS autores (
  id        INT          NOT NULL AUTO_INCREMENT,
  nombre    VARCHAR(100) NOT NULL,
  email     VARCHAR(150) NOT NULL UNIQUE,
  imagen    VARCHAR(255)     NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- Tabla: posts
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS posts (
  id             INT          NOT NULL AUTO_INCREMENT,
  titulo         VARCHAR(200) NOT NULL,
  descripcion    TEXT         NOT NULL,
  fecha_creacion DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  categoria      VARCHAR(100) NOT NULL,
  autor_id       INT          NOT NULL,
  PRIMARY KEY (id),
  CONSTRAINT fk_posts_autor
    FOREIGN KEY (autor_id)
    REFERENCES autores (id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- Datos de prueba
-- ------------------------------------------------------------
INSERT INTO autores (nombre, email, imagen) VALUES
  ('Ana García',   'ana.garcia@ejemplo.com',   'https://i.pravatar.cc/150?u=ana'),
  ('Carlos López', 'carlos.lopez@ejemplo.com', 'https://i.pravatar.cc/150?u=carlos');

INSERT INTO posts (titulo, descripcion, fecha_creacion, categoria, autor_id) VALUES
  ('Introducción a Node.js',
   'Guía completa para empezar con Node.js desde cero.',
   NOW(), 'Tecnología', 1),
  ('MySQL para principiantes',
   'Aprende los fundamentos de MySQL con ejemplos prácticos.',
   NOW(), 'Bases de datos', 2),
  ('APIs REST con Express',
   'Cómo diseñar y construir una API REST profesional con Express.',
   NOW(), 'Desarrollo web', 1);
