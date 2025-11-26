# RedFlowers Soluciones Audiovisuales 

Este proyecto es el MVP (Producto Mínimo Viable) de un E-commerce de servicios tecnológicos para cine y publicidad. Desarrollado para el Módulo 2 del Bootcamp.

##  Tecnologías Usadas
* **HTML5 Semántico**: Estructura optimizada.
* **Bootstrap 5.3**: Diseño responsivo (Mobile First) y componentes (Navbar, Cards, Modal).
* **JavaScript (ES6)**: 
    * Renderizado dinámico de productos desde Arrays de Objetos.
    * Manejo de `localStorage` para la página de detalle.
    * Lógica de carrito de compras (Cotizador).

# Red Flowers Soluciones - Base de Datos (Módulo 3)

Proyecto de Backend para el diseño e implementación de una base de datos relacional para **Red Flowers Soluciones**, una empresa de servicios audiovisuales tecnológicos (DIT, Data Manager, Streaming, etc.).

Este repositorio contiene el modelado de datos, scripts SQL de creación y población, consultas de inteligencia de negocios y transacciones de compra.

## 📋 Tabla de Contenidos
1. [Diagrama ER](#-diagrama-entidad-relación-er)
2. [Estructura del Proyecto](#-estructura-del-proyecto)
3. [Instrucciones de Instalación](#-instrucciones-de-instalación)
4. [Consultas Clave (KPIs)](#-consultas-clave-kpis)
5. [Transacción](#-transacción-segura)

---

## 📐 Diagrama Entidad-Relación (ER)

El modelo de datos gestiona **Usuarios** (clientes), **Servicios** (catálogo), **Inventario** (disponibilidad), **Órdenes** (cotizaciones) y sus **Detalles**.

![Diagrama ER](docs/erDiagram.drawio.png)
*(Asegúrate de que la imagen exportada de Draw.io tenga este nombre o ajusta la ruta)*

---

## 📂 Estructura del Proyecto

El proyecto sigue una arquitectura ordenada para facilitar el despliegue:

```text
ecommerce-db-m3/
├── docs/
│   └── erDiagram.drawio.png  # Imagen del modelo relacional
├── sql/
│   ├── schema.sql            # DDL: Creación de tablas y restricciones
│   ├── seed.sql              # DML: Datos de prueba (Servicios reales y clientes)
│   ├── queries.sql           # Consultas analíticas de negocio
│   └── transaction.sql       # Script de simulación de compra con control de stock
└── README.md                 # Documentación del proyecto

##  Enlace al Repositorio
[Ver Repositorio en GitHub](https://github.com/FeloRF/ecommerce-frontend-m3)

##  Autor
Felipe Rojas (FeloRF)