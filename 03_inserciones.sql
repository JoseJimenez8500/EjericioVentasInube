--1. Insertar categorias(Los ID se generean por trigger)
INSERT INTO CATEGORIA (NOMBRE, DESCRIPCION, FECHA_MODIFICACION) VALUES ('Bebidas', 'hidratar y acompañar alimentos', DATE '2025-11-14');
INSERT INTO CATEGORIA (NOMBRE, DESCRIPCION, FECHA_MODIFICACION) VALUES ('Condimentos', 'complementar los alimentos', DATE '2025-11-14');
INSERT INTO CATEGORIA (NOMBRE, DESCRIPCION, FECHA_MODIFICACION) VALUES ('Frutas', 'alimentos naturales', DATE '2025-11-14');
commit;
--2. Insertar clientes(Los ID se generean por trigger)
INSERT INTO CLIENTE (NOMBRE, APELLIDOS, CORREO, TELEFONO) VALUES ('Ana', 'Hernandez Flores',  'sek3@gmail.com', 5576889910);
INSERT INTO CLIENTE (NOMBRE, APELLIDOS, CORREO, TELEFONO) VALUES ('Diana', 'Valle Ruiz',  'sekol63@gmail.com', 5576889911);
INSERT INTO CLIENTE (NOMBRE, APELLIDOS, CORREO, TELEFONO) VALUES ('Erick', 'Rivas Salas',  's163@gmail.com', 5576889912);
commit;
--3. Insertar venta(Los ID se generean por trigger)
INSERT INTO PRODUCTO (NOMBRE, PRECIO, STOCK, ID_CATEGORIA, DESCRIPCION) VALUES ('Cafe', 50, 15, 5, 'bebida estimulante');
INSERT INTO PRODUCTO (NOMBRE, PRECIO, STOCK, ID_CATEGORIA, DESCRIPCION) VALUES ('Azucar', 30, 20, 6, 'endulzar alimentos y bebidas');
INSERT INTO PRODUCTO (NOMBRE, PRECIO, STOCK, ID_CATEGORIA, DESCRIPCION) VALUES ('Manzana', 10, 50, 7, 'frutas de clima templado');
commit;
--4. Insertar venta(Los ID se generean por trigger)
INSERT INTO VENTA (ID_CLIENTE, ID_PRODUCTO, CANTIDAD) VALUES (1, 1, 5);
INSERT INTO VENTA (ID_CLIENTE, ID_PRODUCTO, CANTIDAD) VALUES (2, 2, 10);
commit;