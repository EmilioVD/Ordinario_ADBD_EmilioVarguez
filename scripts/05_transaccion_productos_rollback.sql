USE ejemplo_db;

START TRANSACTION;

INSERT INTO productos (nombre, descripcion, codigo, precio, id_categoria, id_proveedor, created_by)
VALUES
 ('Producto de prueba 1', 'Debe guardarse si no hubiera error', 'TEST-PROD-1', 100.00, 1, 1, 1);


INSERT INTO productos (nombre, descripcion, codigo, precio, id_categoria, id_proveedor, created_by)
VALUES
 ('Producto con codigo repetido', 'Este causará error', 'TEST-PROD-1', 120.00, 1, 1, 1);


ROLLBACK;


SELECT * FROM productos WHERE codigo = 'TEST-PROD-1';