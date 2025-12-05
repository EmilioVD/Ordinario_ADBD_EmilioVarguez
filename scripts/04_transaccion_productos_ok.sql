USE ejemplo_db;
SELECT COUNT(*) AS total_productos FROM productos;

START TRANSACTION;

INSERT INTO productos (nombre, descripcion, codigo, precio, id_categoria, id_proveedor, created_by)
VALUES
 ('Cable USB-C reforzado', 'Cable USB-C reforzado 1.5m', 'CAB-USB-C-REF', 180.00, 1, 1, 1),
 ('Base para laptop', 'Base metálica ajustable', 'ACC-BASE-LAP', 320.00, 5, 5, 1),
 ('Hub USB 4 puertos', 'Hub USB 3.0', 'ACC-HUB4', 250.00, 5, 2, 1),
 ('Extensión 10m', 'Extensión eléctrica 10m', 'ACC-EXT10', 190.00, 2, 4, 1),
 ('Memoria USB 64GB', 'Memoria USB 64GB 3.0', 'ACC-USB64', 300.00, 5, 3, 1),
 ('Teclado inalámbrico', 'Teclado inalámbrico básico', 'ACC-TECLA-WL', 400.00, 5, 5, 1),
 ('Adaptador USB-C a Jack', 'Adaptador para audio', 'ACC-ADP-AUD', 150.00, 2, 2, 1),
 ('Cable red 5m', 'Cable UTP 5m', 'CAB-UTP-5', 130.00, 1, 1, 1),
 ('Cargador 45W', 'Cargador 45W USB-C', 'CHG-45W', 480.00, 3, 3, 1),
 ('Regleta inteligente', 'Regleta con control WiFi', 'ACC-REG-WIFI', 650.00, 2, 4, 1);

COMMIT;


SELECT COUNT(*) AS total_productos FROM productos;
