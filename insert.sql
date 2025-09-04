-- Insert de datos en la tabla de proveedores
INSERT INTO proveedores (nombre, tipo)
VALUES
  ('Proveedor A', 'Electrónica'),
  ('Proveedor B', 'Ropa'),
  ('Proveedor C', 'Alimentos'),
  ('Proveedor D', 'Juguetes'),
  ('Proveedor E', 'Farmacia'),
  ('Proveedor F', 'Muebles'),
  ('Proveedor G', 'Electrónica'),
  ('Proveedor H', 'Ropa'),
  ('Proveedor I', 'Alimentos'),
  ('Proveedor J', 'Juguetes'),
  ('Proveedor K', 'Farmacia'),
  ('Proveedor L', 'Muebles'),
  ('Proveedor M', 'Electrónica'),
  ('Proveedor N', 'Ropa'),
  ('Proveedor O', 'Alimentos');

-- Insert de datos en la tabla de clientes
INSERT INTO clientes (nombre, correo, telefono, estado)
VALUES
  ('Juan Pérez', 'juanperez@example.com', '555-1234', 'activo'),
  ('Ana Gómez', 'anagomez@example.com', '555-5678', 'activo'),
  ('Luis Martínez', 'luismartinez@example.com', '555-8765', 'inactivo'),
  ('Carlos López', 'carloslopez@example.com', '555-1357', 'activo'),
  ('Marta Sánchez', 'martasanchez@example.com', '555-2468', 'activo'),
  ('Javier Ruiz', 'javierruiz@example.com', '555-3579', 'activo'),
  ('Patricia García', 'patriciagarcia@example.com', '555-4680', 'activo'),
  ('David Fernández', 'davidfernandez@example.com', '555-5791', 'activo'),
  ('Carmen Díaz', 'carmentdiaz@example.com', '555-6802', 'inactivo'),
  ('José Martínez', 'josemartinez@example.com', '555-7913', 'activo'),
  ('Raquel Fernández', 'raquelfernandez@example.com', '555-8024', 'activo'),
  ('Eduardo Pérez', 'eduardoperez@example.com', '555-9135', 'activo'),
  ('Laura García', 'lauragarcia@example.com', '555-0246', 'activo'),
  ('Manuel Rodríguez', 'manuelrodriguez@example.com', '555-1357', 'inactivo'),
  ('Sandra González', 'sandragonzalez@example.com', '555-2468', 'activo');

-- Insert de datos en la tabla de ventas
INSERT INTO ventas (cliente_id, fecha)
VALUES
  (1, '2025-09-04 10:30:00'),
  (2, '2025-09-04 11:00:00'),
  (3, '2025-09-04 12:15:00'),
  (4, '2025-09-05 09:00:00'),
  (5, '2025-09-05 10:30:00'),
  (6, '2025-09-05 11:00:00'),
  (7, '2025-09-06 08:45:00'),
  (8, '2025-09-06 09:15:00'),
  (9, '2025-09-06 10:00:00'),
  (10, '2025-09-07 14:30:00'),
  (11, '2025-09-07 15:00:00'),
  (12, '2025-09-08 16:45:00'),
  (13, '2025-09-08 17:30:00'),
  (14, '2025-09-08 18:00:00'),
  (15, '2025-09-09 20:30:00');

-- Insert de datos en la tabla de productos
INSERT INTO productos (nombre, categoria, precio, stock, proveedor_id)
VALUES
  ('Televisor 50" UHD', 'Electrónica', 450.00, 10, 1),
  ('Camiseta Roja', 'Ropa', 15.50, 50, 2),
  ('Galletas Oreo', 'Alimentos', 2.99, 100, 3),
  ('Pelota de fútbol', 'Juguetes', 12.00, 30, 4),
  ('Aspirina', 'Farmacia', 5.00, 200, 5),
  ('Sofa 3 plazas', 'Muebles', 700.00, 15, 6),
  ('Smartphone X10', 'Electrónica', 600.00, 25, 7),
  ('Jeans Azul', 'Ropa', 25.00, 40, 8),
  ('Galletas Chips Ahoy', 'Alimentos', 3.50, 150, 9),
  ('Muñeca Barbie', 'Juguetes', 25.00, 60, 10),
  ('Paracetamol', 'Farmacia', 4.00, 180, 11),
  ('Mesa de comedor', 'Muebles', 400.00, 20, 12),
  ('Laptop Acer', 'Electrónica', 750.00, 18, 13),
  ('Chaqueta Cuero', 'Ropa', 55.00, 22, 14),
  ('Jugos Tropicana', 'Alimentos', 1.99, 200, 15);

-- Insert de datos en la tabla de ventas_detalle
INSERT INTO ventas_detalle (venta_id, producto_id, cantidad, precio_unitario)
VALUES
  (1, 1, 1, 450.00),
  (2, 2, 3, 15.50),
  (3, 3, 5, 2.99),
  (4, 4, 2, 12.00),
  (5, 5, 1, 5.00),
  (6, 6, 1, 700.00),
  (7, 7, 1, 600.00),
  (8, 8, 2, 25.00),
  (9, 9, 4, 3.50),
  (10, 10, 3, 25.00),
  (11, 11, 3, 4.00),
  (12, 12, 1, 400.00),
  (13, 13, 1, 750.00),
  (14, 14, 2, 55.00),
  (15, 15, 6, 1.99);

-- Insert de datos en la tabla de historial_precios
INSERT INTO historial_precios (producto_id, precio_anterior, precio_nuevo)
VALUES
  (1, 500.00, 450.00),
  (2, 20.00, 15.50),
  (3, 3.50, 2.99),
  (4, 15.00, 12.00),
  (5, 6.00, 5.00),
  (6, 750.00, 700.00),
  (7, 650.00, 600.00),
  (8, 30.00, 25.00),
  (9, 4.00, 3.50),
  (10, 30.00, 25.00),
  (11, 5.50, 4.00),
  (12, 450.00, 400.00),
  (13, 800.00, 750.00),
  (14, 60.00, 55.00),
  (15, 2.50, 1.99);

-- Insert de datos en la tabla de auditoria_ventas
INSERT INTO auditoria_ventas (venta_id, usuario)
VALUES
  (1, 'admin'),
  (2, 'vendedor1'),
  (3, 'vendedor2'),
  (4, 'admin'),
  (5, 'vendedor1'),
  (6, 'vendedor2'),
  (7, 'admin'),
  (8, 'vendedor1'),
  (9, 'vendedor2'),
  (10, 'admin'),
  (11, 'vendedor1'),
  (12, 'vendedor2'),
  (13, 'admin'),
  (14, 'vendedor1'),
  (15, 'vendedor2');

-- Insert de datos en la tabla de alertas_stock
INSERT INTO alertas_stock (producto_id, nombre_producto, mensaje)
VALUES
  (1, 'Televisor 50" UHD', 'Stock bajo: solo quedan 10 unidades'),
  (2, 'Camiseta Roja', 'Stock bajo: solo quedan 50 unidades'),
  (3, 'Galletas Oreo', 'Stock bajo: solo quedan 100 unidades'),
  (4, 'Pelota de fútbol', 'Stock bajo: solo quedan 30 unidades'),
  (5, 'Aspirina', 'Stock bajo: solo quedan 200 unidades'),
  (6, 'Sofa 3 plazas', 'Stock bajo: solo quedan 15 unidades'),
  (7, 'Smartphone X10', 'Stock bajo: solo quedan 25 unidades'),
  (8, 'Jeans Azul', 'Stock bajo: solo quedan 40 unidades'),
  (9, 'Galletas Chips Ahoy', 'Stock bajo: solo quedan 150 unidades'),
  (10, 'Muñeca Barbie', 'Stock bajo: solo quedan 60 unidades'),
  (11, 'Paracetamol', 'Stock bajo: solo quedan 180 unidades'),
  (12, 'Mesa de comedor', 'Stock bajo: solo quedan 20 unidades'),
  (13, 'Laptop Acer', 'Stock bajo: solo quedan 18 unidades'),
  (14, 'Chaqueta Cuero', 'Stock bajo: solo quedan 22 unidades'),
  (15, 'Jugos Tropicana', 'Stock bajo: solo quedan 200 unidades');