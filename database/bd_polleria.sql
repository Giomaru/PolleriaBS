-- Base de datos de Pollería Brasas y Sazón
-- Reconstruida a partir de las consultas del código (GestionProducto, GestionPedido, GestionUsuario...).

SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS bd_polleria CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci;
USE bd_polleria;

CREATE TABLE tb_categorias (
  id_categoria     INT PRIMARY KEY AUTO_INCREMENT,
  nombre_categoria VARCHAR(50) NOT NULL
);

CREATE TABLE tb_productos (
  idprod        INT PRIMARY KEY AUTO_INCREMENT,
  nombre_prod   VARCHAR(80)  NOT NULL,
  descripcion   VARCHAR(255) NOT NULL,
  id_categoria  INT          NOT NULL,
  precio        DECIMAL(8,2) NOT NULL CHECK (precio > 0),
  estado        INT          NOT NULL DEFAULT 1,  -- 1 = activo, 2 = eliminado (borrado lógico)
  FOREIGN KEY (id_categoria) REFERENCES tb_categorias (id_categoria)
);

CREATE TABLE tb_usuarios (
  codigo        INT PRIMARY KEY AUTO_INCREMENT,
  nombre        VARCHAR(50) NOT NULL,
  apellido_pat  VARCHAR(50) NOT NULL,
  apellido_mat  VARCHAR(50) NOT NULL,
  usuario       VARCHAR(30) NOT NULL UNIQUE,
  clave         VARCHAR(100) NOT NULL,
  tipo          INT NOT NULL DEFAULT 2,  -- 1 = administrador, 2 = cliente
  estado        INT NOT NULL DEFAULT 1
);

CREATE TABLE tb_pedidos (
  id_ped             INT PRIMARY KEY AUTO_INCREMENT,
  id_prod            INT           NOT NULL,
  cantidad           INT           NOT NULL CHECK (cantidad > 0),
  precio             DECIMAL(8,2)  NOT NULL,
  subtotal           DECIMAL(10,2) NOT NULL,
  nombre_cliente     VARCHAR(100)  NOT NULL,
  direccion_cliente  VARCHAR(200)  NOT NULL,
  estado_pedido      VARCHAR(20)   NOT NULL,  -- PENDIENTE / ENTREGADO
  fecha_registro     DATETIME      NOT NULL,
  estado             INT           NOT NULL DEFAULT 1,
  FOREIGN KEY (id_prod) REFERENCES tb_productos (idprod)
);

DELIMITER $$
CREATE PROCEDURE usp_validaAcceso (IN p_usuario VARCHAR(30), IN p_clave VARCHAR(100))
BEGIN
  SELECT * FROM tb_usuarios WHERE usuario = p_usuario AND clave = p_clave AND estado = 1;
END $$
DELIMITER ;

-- Datos de ejemplo -----------------------------------------------------------

INSERT INTO tb_categorias (nombre_categoria) VALUES
 ('Brasas'), ('Parrillas'), ('Fusión Criolla'), ('Broaster'), ('Hamburguesas'), ('Ensaladas'), ('Desayunos');

-- El ID de cada producto coincide con su foto en webapp/productos (PRO<id>.jpg).
INSERT INTO tb_productos (idprod, nombre_prod, descripcion, id_categoria, precio) VALUES
 (1,  '1/4 de Pollo a la Brasa', 'Nuestro tradicional 1/4 de pollo con abundantes papas fritas y ensalada personal', 1, 24.90),
 (2,  '1/4 a lo Pobre', '1/4 de pollo a la brasa + huevo frito + plátano frito + papas fritas + ensalada', 1, 28.90),
 (3,  '1/4 Salchibrasa', '1/4 de pollo a la brasa con salchipapa y ensalada', 1, 28.90),
 (4,  '1/4 Anticuchero', '1/4 de pollo a la brasa con un palito de anticucho y papas', 1, 30.90),
 (5,  '1/4 Choricero', '1/4 de pollo a la brasa con chorizo parrillero y papas', 1, 30.90),
 (6,  '1/4 Carretillero', '1/4 de pollo a la brasa con anticucho, mollejas y papas', 1, 32.90),
 (14, 'Anticuchos', 'Dos palitos de anticucho de corazón con papas doradas', 2, 28.90),
 (15, 'Pechuga a la Parrilla', 'Pechuga a la parrilla con papas fritas y ensalada', 2, 29.90),
 (18, 'Parrilla para 2', 'Pollo, chorizo, anticucho y chuleta con papas y ensalada', 2, 68.90),
 (19, 'Parrilla Familiar', 'Parrilla surtida para 4 personas con guarniciones', 2, 93.90),
 (22, 'Lomo Saltado', 'Lomo de res saltado al wok con papas fritas y arroz', 3, 33.90),
 (26, 'Chaufa de Pollo', 'Arroz chaufa con pollo, tortilla y cebollita china', 3, 29.90),
 (27, 'Chicharrón de Pollo', 'Trozos de pollo crocante con papas y salsas', 4, 20.90),
 (29, '6 Wings + Papas Fritas', 'Seis alitas en salsa a elección con papas fritas', 4, 17.90),
 (34, 'Clásica + Papas + Gaseosa', 'Hamburguesa clásica con papas fritas y gaseosa personal', 5, 19.90),
 (35, 'Ensalada Delicia de Palta', 'Lechuga, palta, tomate, choclo y queso fresco', 6, 18.90),
 (39, 'Desayuno Americano', 'Huevos revueltos, pan, mantequilla, mermelada y café', 7, 11.90),
 (44, 'Sándwich Pollo a la Brasa', 'Pan ciabatta con pollo a la brasa deshilachado y cremas', 7, 11.90);

-- Usuarios de demostración (solo para pruebas locales)
INSERT INTO tb_usuarios (nombre, apellido_pat, apellido_mat, usuario, clave, tipo) VALUES
 ('Admin', 'Demo', 'Demo', 'admin', 'admin123', 1),
 ('Cliente', 'Demo', 'Demo', 'cliente', 'cliente123', 2);

INSERT INTO tb_pedidos (id_prod, cantidad, precio, subtotal, nombre_cliente, direccion_cliente, estado_pedido, fecha_registro) VALUES
 (1, 2, 24.90, 49.80, 'Ana Torres', 'Av. Los Olivos 123', 'PENDIENTE', NOW()),
 (18, 1, 68.90, 68.90, 'Luis Rojas', 'Jr. Las Flores 456', 'ENTREGADO', NOW());
