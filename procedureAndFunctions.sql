-- procedimientos y funciones para la gestión de ventas

CREATE OR REPLACE FUNCTION registrar_venta(
    p_cliente_id INTEGER,
    p_productos JSONB
) RETURNS VOID AS $$
DECLARE
    producto RECORD;
    stock_actual INTEGER;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM clientes WHERE id = p_cliente_id) THEN
        RAISE EXCEPTION 'El cliente con ID % no existe', p_cliente_id;
    END IF;
    FOR producto IN SELECT * FROM jsonb_array_elements(p_productos) LOOP
        SELECT stock INTO stock_actual FROM productos WHERE id = producto->>'producto_id';
        IF stock_actual < (producto->>'cantidad')::INTEGER THEN
            RAISE NOTICE 'Stock insuficiente para el producto %', producto->>'producto_id';
            RETURN;
        END IF;
        INSERT INTO ventas_detalle (venta_id, producto_id, cantidad, precio_unitario)
        VALUES (CURRVAL('ventas_id_seq'), (producto->>'producto_id')::INTEGER, (producto->>'cantidad')::INTEGER, (producto->>'precio_unitario')::NUMERIC);
    END LOOP;
    INSERT INTO ventas (cliente_id) VALUES (p_cliente_id);
END;
$$ LANGUAGE plpgsql;

INSERT INTO clientes (nombre, correo, telefono, estado) 
VALUES ('Cliente Prueba', 'clienteprueba@example.com', '123456789', 'activo');
INSERT INTO productos (nombre, categoria, precio, stock, proveedor_id) 
VALUES 
('Producto A', 'Categoría 1', 100.00, 10, 1),
('Producto B', 'Categoría 2', 50.00, 5, 1);

SELECT registrar_venta(
999, 
    '[{"producto_id": "1", "cantidad": 2, "precio_unitario": 100.00}, {"producto_id": "2", "cantidad": 1, "precio_unitario": 50.00}]'::JSONB
);

SELECT registrar_venta(
    1, 
    '[{"producto_id": "1", "cantidad": 20, "precio_unitario": 100.00}]'::JSONB
);

SELECT registrar_venta(
    999, -- Cliente que no existe
    '[{"producto_id": "1", "cantidad": 1, "precio_unitario": 100.00}]'::JSONB
);

SELECT * FROM ventas;

SELECT * FROM ventas_detalle;

SELECT * FROM productos;


-- #1
CREATE OR REPLACE FUNCTION actualizar_stock() RETURNS TRIGGER AS $$
BEGIN
    IF NEW.cantidad > (SELECT stock FROM productos WHERE id = NEW.producto_id) THEN
        RAISE EXCEPTION 'stock insuficiente para el producto';
    END IF;
    UPDATE productos SET stock = stock - NEW.cantidad WHERE id = NEW.producto_id;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_actualizar_stock
AFTER INSERT ON ventas_detalle
FOR EACH ROW EXECUTE FUNCTION actualizar_stock();

-- #2
CREATE OR REPLACE FUNCTION registrar_auditoria() RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO auditoria_ventas (venta_id, usuario, registrado_en)
    VALUES (NEW.id, current_user, NOW());
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_registrar_auditoria
AFTER INSERT ON ventas
FOR EACH ROW EXECUTE FUNCTION registrar_auditoria();