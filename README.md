# 🏪 Gestión de Inventario para Tienda de Tecnología - TechZone 
## **📌 Contexto del Problema**

TechZone es una tienda de tecnología que vende dispositivos electrónicos como laptops, teléfonos, accesorios y componentes electrónicos. Con el crecimiento del comercio digital y la alta demanda, la tienda enfrenta varios problemas relacionados con la gestión de inventario y ventas:

Errores en el control de stock: La tienda tiene dificultades para saber qué productos están agotados o por agotarse, lo que provoca desabastecimientos o exceso de inventario.

Dificultades en el seguimiento de ventas: No hay un sistema eficiente para saber qué productos se venden más ni para identificar patrones de compra.

Gestión manual de proveedores: Los pedidos a proveedores no tienen un historial claro, lo que dificulta la negociación y la planificación de compras.

Falta de automatización: Los registros de ventas se realizan de forma manual, lo que genera errores y es ineficiente.

Para resolver estos problemas, TechZone ha implementado una base de datos en PostgreSQL para gestionar de manera eficiente su inventario, ventas, clientes y proveedores.

## **📋 Especificaciones del Sistema**

El sistema tiene como objetivo:

**Registrar productos:** Con detalles como nombre, categoría, precio, stock disponible y proveedor.

**Registrar clientes:** Almacenar la información de cada cliente, incluyendo nombre, correo y teléfono.

**Registrar ventas:** Mantener un historial de las ventas realizadas, productos vendidos, cantidades y clientes.

**Registrar proveedores:** Llevar un registro de proveedores y los productos que suministran.

**Consultas avanzadas:** Permitir el análisis de datos, como productos más vendidos y clientes frecuentes.

**Procedimientos almacenados:** Validar que el stock sea suficiente antes de procesar una venta y garantizar que no se vendan productos agotados.

## **📂 Estructura del proyecto**
```code
📂 repo/
│
├── modelo_er.png               # Diagrama Entidad-Relación del sistema
├── db.sql                      # Script de creación de la base de datos y tablas
├── insert.sql                  # Script para insertar datos de prueba en la base de datos
├── queries.sql                 # Consultas avanzadas para análisis de datos
├── procedureAndFunctions.sql   # Procedimientos y funciones para gestionar ventas y transacciones
└── README.md                   # Documentación y guía de uso
```
## **Modelo_er**
![alt text](https://raw.githubusercontent.com/jmcc-137/Examen_PostgresSQL/refs/heads/develop/modelo_er.png)

## **¿Como instalar?**
```code
1.Abre tu terminal o powershell
2.Escribe: https://github.com/jmcc-137/Examen_PostgresSQL.git
3.Despues de eso escribe code .
4.Posterior a eso se abrirá vs code y podras ejecutar el proyecto
```

## Autores
- David Castillo
- Juan Crispin

## Año
- 2025