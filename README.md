# Base de Datos - Perritos Mocarí 

Proyecto final de Ingeniería en Sistemas

## Descripción
Base de datos relacional diseñada para gestionar las ventas, pedidos, catálogo de productos, pagos y entregas a domicilio del local de comidas rápidas **Perritos Mocarí**.

## Autor y Docente
- **Integrante:** Victor Daniel Cano Chavarría
- **Profesor:** Alexander Fernández Arango

## Estructura de la Base de Datos
- `cliente`: Registro de clientes (`id_cliente`, `nombre`, `telefono`, `direccion`, `barrio`).
- `repartidor`: Datos de domiciliarios (`id_repartidor`, `nombre`, `telefono`, `placa_vehiculo`).
- `producto`: Catálogo del menú (`id_producto`, `nombre_producto`, `descripcion`, `precio`).
- `pedido`: Órdenes registradas (`id_pedido`, `fecha_pedido`, `estado`, `costo_domicilio`, `id_cliente`, `id_repartidor`).
- `pedido_producto`: Detalle de productos por pedido (`id`, `cantidad`, `subtotal`, `id_pedido`, `id_producto`).
- `pago`: Transacciones asociadas a cada orden (`id_pago`, `metodo_pago`, `monto_total`, `fecha_pago`, `id_pedido`).

## Contenido del Repositorio
- `perritos_mocari.sql`: Respaldo completo (estructura y datos de prueba) listo para importar en XAMPP / MariaDB.
- `Proyecto final - Base de Datos I --.pdf`: Informe completo con modelo entidad-relación, álgebra relacional, creación de tablas y consultas SQL.
