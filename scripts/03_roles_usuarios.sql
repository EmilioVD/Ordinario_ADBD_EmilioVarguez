
USE ejemplo_db;


CREATE ROLE IF NOT EXISTS rol_admin_inventarios;
CREATE ROLE IF NOT EXISTS rol_almacenista;
CREATE ROLE IF NOT EXISTS rol_aux_almacen;


GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, ALTER, INDEX
ON ejemplo_db.* TO rol_admin_inventarios;

GRANT SELECT, INSERT, UPDATE
ON ejemplo_db.* TO rol_almacenista;

GRANT SELECT
ON ejemplo_db.* TO rol_aux_almacen;


CREATE USER IF NOT EXISTS 'admin_app'@'%' IDENTIFIED BY 'Admin123!';
CREATE USER IF NOT EXISTS 'almacenista_app'@'%' IDENTIFIED BY 'Alma123!';
CREATE USER IF NOT EXISTS 'aux_almacen_app'@'%' IDENTIFIED BY 'Aux123!';

GRANT rol_admin_inventarios TO 'admin_app'@'%';
GRANT rol_almacenista TO 'almacenista_app'@'%';
GRANT rol_aux_almacen TO 'aux_almacen_app'@'%';

SET DEFAULT ROLE rol_admin_inventarios TO 'admin_app'@'%';
SET DEFAULT ROLE rol_almacenista TO 'almacenista_app'@'%';
SET DEFAULT ROLE rol_aux_almacen TO 'aux_almacen_app'@'%';
