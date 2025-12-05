
USE ejemplo_db;


INSERT INTO categorias (nombre, descripcion, created_by)
VALUES
 ('Cables', 'Cables de conexión', 1),
 ('Adaptadores', 'Adaptadores eléctricos', 1),
 ('Fuentes de poder', 'Cargadores y fuentes', 1),
 ('Componentes', 'Componentes electrónicos', 1),
 ('Accesorios', 'Accesorios varios', 1);


INSERT INTO proveedores (nombre, telefono, email, direccion, created_by)
VALUES
 ('TecnoProveedor SA', '9991112233', 'contacto@tecnoproveedor.com', 'Calle 10 #123, Mérida', 1),
 ('Electronix MX', '9992223344', 'ventas@electronix.com', 'Av. Principal 45, CDMX', 1),
 ('Distribuidora Maya', '9993334455', 'info@maya.com', 'Col. Centro, Mérida', 1),
 ('Refacciones del Sur', '9994445566', 'ventas@sur.com', 'Av. Sur 150, Cancún', 1),
 ('Conectores Yucatán', '9995556677', 'contacto@conectores.com', 'Calle 21 #56, Progreso', 1);


INSERT INTO clientes (nombre, telefono, email, direccion, created_by)
VALUES
 ('Tienda El Cable Feliz', '9996667788', 'compras@cablefeliz.com', 'Mérida, Yucatán', 1),
 ('Electro Hogar', '9997778899', 'ventas@electrohogar.com', 'Cancún, Q.Roo', 1),
 ('RefaCenter Norte', '9998889900', 'contacto@refanorte.com', 'Monterrey, NL', 1),
 ('TecnoExpress', '9999990000', 'compras@tecnoexpress.com', 'CDMX', 1),
 ('MegaElectron', '9981112233', 'ordenes@megaelectron.com', 'Guadalajara, Jal.', 1);


INSERT INTO empleados (nombre, puesto, created_by)
VALUES
 ('Juan Pérez', 'Almacenista', 1),
 ('Ana López', 'Auxiliar de almacén', 1),
 ('Carlos Ramírez', 'Administrador', 1),
 ('Lucía Torres', 'Almacenista', 1),
 ('Miguel Sánchez', 'Auxiliar de almacén', 1);


INSERT INTO almacenes (nombre, ciudad, direccion, created_by)
VALUES
 ('Almacén Mérida', 'Mérida', 'Calle 50 #200', 1),
 ('Almacén CDMX', 'Ciudad de México', 'Av. Reforma 100', 1),
 ('Almacén Monterrey', 'Monterrey', 'Av. Industriales 45', 1),
 ('Almacén Cancún', 'Cancún', 'Blvd. Kukulkán Km 5', 1),
 ('Almacén Guadalajara', 'Guadalajara', 'Av. Vallarta 300', 1);


INSERT INTO productos (nombre, descripcion, codigo, precio, id_categoria, id_proveedor, created_by)
VALUES
 ('Cable USB-C 1m', 'Cable USB tipo C de 1 metro', 'CAB-USB-C-1', 120.00, 1, 1, 1),
 ('Cable USB-C 2m', 'Cable USB tipo C de 2 metros', 'CAB-USB-C-2', 150.00, 1, 1, 1),
 ('Adaptador HDMI a VGA', 'Adaptador de video HDMI-VGA', 'ADP-HDMIVGA', 220.00, 2, 2, 1),
 ('Cargador 65W', 'Cargador universal 65W', 'CHG-65W', 550.00, 3, 3, 1),
 ('Kit resistencias', 'Kit de resistencias surtidas', 'KIT-RES-01', 80.00, 4, 4, 1),
 ('Mouse óptico', 'Mouse USB óptico', 'ACC-MOUSE', 180.00, 5, 5, 1),
 ('Teclado mecánico', 'Teclado mecánico gamer', 'ACC-TECLADO', 950.00, 5, 5, 1),
 ('Multicontacto 6 salidas', 'Multicontacto con protección', 'ACC-MULTI6', 260.00, 2, 2, 1),
 ('Fuente ATX 500W', 'Fuente de poder ATX 500W', 'PWR-ATX500', 780.00, 3, 3, 1),
 ('Cable HDMI 3m', 'Cable HDMI de 3 metros', 'CAB-HDMI-3', 200.00, 1, 1, 1);


INSERT INTO pedidos (id_cliente, id_almacen, fecha, created_by)
VALUES
 (1, 1, '2025-11-03 10:15:00', 3),
 (2, 2, '2025-11-05 09:30:00', 3),
 (3, 1, '2025-11-10 16:45:00', 3),
 (4, 3, '2025-11-20 11:20:00', 3),
 (5, 4, '2025-11-28 18:05:00', 3);


INSERT INTO pedidos_detalle (id_pedido, id_producto, cantidad, precio_unitario, created_by)
VALUES
 (1, 1, 10, 120.00, 3),
 (1, 3, 5, 220.00, 3),
 (2, 1, 15, 115.00, 3),
 (2, 4, 3, 550.00, 3),
 (3, 2, 20, 145.00, 3),
 (3, 10, 8, 190.00, 3),
 (4, 6, 12, 170.00, 3),
 (4, 7, 4, 900.00, 3),
 (5, 1, 25, 110.00, 3),
 (5, 8, 6, 250.00, 3);


INSERT INTO inventario_movimientos (id_producto, id_almacen, id_empleado, tipo_movimiento, cantidad, fecha, created_by)
VALUES
 (1, 1, 1, 'ENTRADA', 100, '2025-10-30 09:00:00', 3),
 (1, 1, 1, 'SALIDA', 10,  '2025-11-03 10:00:00', 3),
 (2, 1, 4, 'ENTRADA', 150, '2025-11-01 08:30:00', 3),
 (3, 2, 1, 'ENTRADA', 50,  '2025-11-02 09:15:00', 3),
 (4, 2, 4, 'ENTRADA', 30,  '2025-11-03 11:00:00', 3),
 (6, 3, 2, 'ENTRADA', 80,  '2025-11-05 13:00:00', 3),
 (7, 3, 2, 'ENTRADA', 40,  '2025-11-10 14:30:00', 3),
 (8, 4, 1, 'ENTRADA', 60,  '2025-11-15 12:00:00', 3),
 (9, 1, 1, 'ENTRADA', 25,  '2025-11-18 09:45:00', 3),
 (10, 1, 4, 'ENTRADA', 90, '2025-11-20 10:10:00', 3);
