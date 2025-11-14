------------ Stored Procedure (SP) que registre una venta validando: cliente, producto,
------------ stock disponible y actualización del stock.
CREATE OR REPLACE PROCEDURE SP_INSERTAR_VENTA(
    v_id_cliente IN NUMBER,
    v_id_producto IN NUMBER,
    v_cantidad IN NUMBER,
    p_id_venta OUT NUMBER
)
IS
    v_stock_actual NUMBER;
    existe_cliente NUMBER;
    existe_producto NUMBER;
BEGIN
    -- Validar existencia del cliente
    SELECT COUNT(*)
    INTO existe_cliente
    FROM CLIENTE
    WHERE ID_CLIENTE = v_id_cliente;

    SELECT COUNT(*)
    INTO existe_producto
    FROM PRODUCTO
    WHERE ID_PRODUCTO = v_id_producto;

    IF existe_cliente < 1 THEN
        RAISE_APPLICATION_ERROR(-20001, 'El cliente no existe');
    end if;

    IF existe_producto < 1 THEN
        RAISE_APPLICATION_ERROR(-20001, 'El prducto no existe');
    end if;

    --Obtener stock del producto
    SELECT STOCK
    INTO v_stock_actual
    FROM PRODUCTO
    WHERE ID_PRODUCTO = v_id_producto;

    -- Validar stock disponible
    IF v_stock_actual < v_cantidad THEN
        RAISE_APPLICATION_ERROR(-20003, 'Stock insuficiente');
    END IF;

    INSERT INTO VENTA (ID_CLIENTE, ID_PRODUCTO, CANTIDAD)
    VALUES (v_id_cliente, v_id_producto, v_cantidad) RETURNING ID_VENTA INTO p_id_venta;

    --Actualizar stock
    UPDATE PRODUCTO
    SET STOCK = STOCK - v_cantidad
    WHERE ID_PRODUCTO = v_id_producto;
    COMMIT;

    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            RAISE;
END;


--Funcion que que calcule el total de la venta (cantidad × precio).
CREATE OR REPLACE FUNCTION FN_TOTAL_VENTA(v_id_venta NUMBER)
RETURN NUMBER
IS
    v_total NUMBER;
    v_cantidad NUMBER;
    v_precio NUMBER;
    v_id_producto NUMBER;
BEGIN
    SELECT CANTIDAD
    INTO v_cantidad
        FROM VENTA WHERE ID_VENTA = v_id_venta;

    SELECT ID_PRODUCTO
    INTO v_id_producto
        FROM VENTA WHERE ID_VENTA = v_id_venta;

    SELECT PRECIO
    INTO v_precio
        FROM PRODUCTO WHERE ID_PRODUCTO = v_id_producto;
    --CALCULAR el total de la venta

    v_total := v_cantidad * v_precio;
    return v_total;
END;

--Funcion que que devuelve la cantidad de stock disponible
CREATE OR REPLACE FUNCTION FN_EXISTE_STOCK(p_id_producto NUMBER)
RETURN NUMBER
IS
    p_stock NUMBER;
BEGIN
    SELECT STOCK
        INTO p_stock
    FROM PRODUCTO WHERE ID_PRODUCTO = p_id_producto;
    return p_stock;
END;
