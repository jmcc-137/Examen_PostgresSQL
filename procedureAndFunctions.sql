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


--TRIGGERS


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


-- #3
CREATE OR REPLACE FUNCTION notificar_producto_agotado() RETURNS TRIGGER AS $$
BEGIN
    IF (SELECT stock FROM productos WHERE id = NEW.producto_id) = 0 THEN
        INSERT INTO alertas_stock (producto_id, nombre_producto, mensaje, generado_en)
        VALUES (NEW.producto_id, (SELECT nombre FROM productos WHERE id = NEW.producto_id), 'Producto agotado', NOW());
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_notificar_producto_agotado
AFTER UPDATE OF stock ON productos
FOR EACH ROW EXECUTE FUNCTION notificar_producto_agotado();


-- #4
CREATE OR REPLACE FUNCTION registrar_cambio_precio() RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO historial_precios (producto_id, precio_anterior, precio_nuevo, cambiado_en)
    VALUES (NEW.id, OLD.precio, NEW.precio, NOW());
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_registrar_cambio_precio
AFTER UPDATE OF precio ON productos
FOR EACH ROW EXECUTE FUNCTION registrar_cambio_precio();