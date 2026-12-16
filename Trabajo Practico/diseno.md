---
title: "Diseño"
layout: default
---

[← Volver al inicio](index.md)

# Entrega 3 · Diseño

> *Cómo se construirá el sistema: arquitectura y detalle técnico.*



## 1. Arquitectura del sistema

*Estilo arquitectónico elegido:* Arquitectura monolítica en capas, con comunicación cliente-servidor y patrón MVC.

*Diagrama de arquitectura:*

![Diagrama de arquitectura](Diagrama/arquitectura.png)

El sistema StockMini estará organizado mediante los siguientes componentes:

| Capa o componente | Responsabilidad |
|---|---|
| Presentación | Proporcionar una interfaz web que permita consultar productos, registrar movimientos y visualizar alertas de inventario. |
| Seguridad | Gestionar la autenticación de usuarios y verificar los permisos correspondientes a cada rol. |
| Controladores | Recibir las solicitudes del usuario, validar los datos recibidos y comunicarse con los servicios. |
| Lógica de negocio | Aplicar las reglas del inventario, validar las operaciones y controlar las existencias. |
| Persistencia | Consultar, almacenar y actualizar la información mediante Spring Data JPA. |
| Base de datos | Almacenar los productos, categorías, movimientos, usuarios y roles mediante MySQL. |

*Justificación:*

Se eligió una arquitectura cliente-servidor organizada en capas debido a que permite separar las responsabilidades de los componentes del sistema, facilitando su desarrollo, mantenimiento y futura ampliación.

Esta arquitectura resulta adecuada para el Minisúper La Candelaria, considerando que se trata de un negocio pequeño con recursos tecnológicos limitados y que actualmente realiza el control de inventario de manera manual.

La aplicación podrá ejecutarse inicialmente en un único equipo, evitando los costos y la complejidad de una arquitectura distribuida o de microservicios.

La elección arquitectónica responde a los requisitos no funcionales establecidos durante el Análisis:

| Requisito no funcional | Decisión de diseño |
|---|---|
| RNF-01 — Rendimiento | Utilización de índices, consultas optimizadas y almacenamiento del stock actual para responder en menos de dos segundos con hasta 5.000 productos. |
| RNF-02 — Seguridad | Autenticación mediante Spring Security, almacenamiento de contraseñas con BCrypt y autorización según roles. |
| RNF-03 — Usabilidad | Formularios sencillos que permitan registrar movimientos en un máximo de tres pasos. |
| RNF-04 — Compatibilidad | Acceso mediante navegadores web, sin instalar aplicaciones adicionales. |
| RNF-05 — Integridad | Utilización de transacciones y bloqueo de registros durante la actualización del stock. |
| RNF-06 — Disponibilidad | Realización periódica de copias de seguridad de la base de datos. |
| RNF-07 — Infraestructura | Posibilidad de ejecutar la aplicación y la base de datos en un mismo equipo. |
| RNF-08 — Mantenibilidad | Separación de responsabilidades mediante controladores, servicios y repositorios. |


---

## 2. Diagrama de clases de diseño

![Diagrama de clases de diseño](Diagrama/clases-diseno.png)

El diagrama de clases de diseño representa la estructura interna del sistema StockMini, incluyendo las clases principales, sus atributos, métodos, tipos de datos, visibilidad y relaciones.

El diseño se basa en el modelo de dominio establecido durante la etapa de Análisis.

### Clases principales

| Clase | Responsabilidad |
|---|---|
| Producto | Representar los artículos registrados, almacenar sus características y controlar las existencias disponibles. |
| Categoria | Clasificar y organizar los productos del inventario. |
| Movimiento | Representar las entradas y salidas de productos, incluyendo cantidad, fecha, motivo y usuario responsable. |
| Usuario | Representar a las personas autorizadas para acceder al sistema. |
| Rol | Definir los permisos correspondientes al Administrador y al Encargado. |

### Clases técnicas de aplicación

![Diagrama de clases de aplicación](Diagrama/clases-aplicacion.png)

| Clase | Responsabilidad |
|---|---|
| AuthController | Gestionar las solicitudes relacionadas con el inicio de sesión. |
| ProductoController | Recibir las solicitudes de registro, modificación, búsqueda y desactivación de productos. |
| MovimientoController | Recibir las solicitudes de registro y consulta de entradas y salidas. |
| InventarioController | Gestionar las consultas del inventario y los productos con bajo stock. |
| UsuarioController | Recibir las solicitudes relacionadas con la gestión de usuarios. |
| AuthService | Consultar los datos del usuario necesarios para la autenticación. |
| ProductoService | Aplicar las validaciones y operaciones relacionadas con los productos. |
| MovimientoService | Validar y registrar los movimientos, garantizando la actualización correcta del stock. |
| InventarioService | Consultar las existencias e identificar los productos con bajo stock. |
| UsuarioService | Gestionar los usuarios, sus estados y roles. |
| ProductoRepository | Realizar operaciones de persistencia y consulta de productos. |
| MovimientoRepository | Almacenar y consultar los movimientos del inventario. |
| UsuarioRepository | Consultar y almacenar los usuarios del sistema. |
| CategoriaRepository | Consultar las categorías disponibles. |
| RolRepository | Consultar los roles y permisos asignados. |

### Relaciones principales

| Clases relacionadas | Multiplicidad | Descripción |
|---|---|---|
| Categoria — Producto | 1 a 0..* | Una categoría puede contener varios productos y cada producto pertenece a una categoría. |
| Producto — Movimiento | 1 a 0..* | Un producto puede tener varios movimientos de inventario. |
| Usuario — Movimiento | 1 a 0..* | Un usuario puede registrar varios movimientos. |
| Rol — Usuario | 1 a 0..* | Un rol puede estar asignado a varios usuarios. |

Los controladores dependerán de los servicios, mientras que los servicios utilizarán los repositorios para acceder a la información almacenada.

Las entradas y salidas se representarán mediante la clase Movimiento y su atributo tipo, manteniendo el comportamiento establecido en el modelo de dominio del Análisis.

Se aplicarán los patrones MVC, Repository y Service Layer, además de la inyección de dependencias, para reducir el acoplamiento entre las clases y facilitar el mantenimiento del sistema.

---

## 3. Diseño de base de datos

*Modelo entidad-relación / diagrama físico:*

![Modelo entidad-relación](Diagrama/modelo-er.png)

La base de datos será desarrollada utilizando MySQL y estará compuesta por cinco tablas principales: categorias, roles, productos, usuarios y movimientos.

*Nombre de la base de datos:* stockmini.

*Diccionario de datos (tablas principales):*

### Tabla: categorias

| Campo | Tipo | Restricciones | Descripción |
|---|---|---|---|
| id | BIGINT | PK, AUTO_INCREMENT | Identificador único de la categoría. |
| nombre | VARCHAR(80) | NOT NULL, UNIQUE | Nombre de la categoría. |

### Tabla: roles

| Campo | Tipo | Restricciones | Descripción |
|---|---|---|---|
| id | BIGINT | PK, AUTO_INCREMENT | Identificador único del rol. |
| nombre | VARCHAR(20) | NOT NULL, UNIQUE | Nombre del rol: ADMINISTRADOR o ENCARGADO. |

### Tabla: productos

| Campo | Tipo | Restricciones | Descripción |
|---|---|---|---|
| id | BIGINT | PK, AUTO_INCREMENT | Identificador único del producto. |
| codigo | VARCHAR(50) | NOT NULL, UNIQUE | Código único del producto. |
| nombre | VARCHAR(150) | NOT NULL | Nombre del producto. |
| categoria_id | BIGINT | FK → categorias.id, NOT NULL | Categoría a la que pertenece el producto. |
| unidad_medida | VARCHAR(30) | NOT NULL | Unidad de medida del producto. |
| stock_actual | DECIMAL(12,3) | NOT NULL, CHECK >= 0 | Cantidad disponible en el inventario. |
| stock_minimo | DECIMAL(12,3) | NOT NULL, CHECK >= 0 | Cantidad mínima establecida. |
| activo | BOOLEAN | NOT NULL, DEFAULT TRUE | Estado del producto. |

### Tabla: usuarios

| Campo | Tipo | Restricciones | Descripción |
|---|---|---|---|
| id | BIGINT | PK, AUTO_INCREMENT | Identificador único del usuario. |
| nombre | VARCHAR(100) | NOT NULL | Nombre completo del usuario. |
| nombre_usuario | VARCHAR(50) | NOT NULL, UNIQUE | Nombre utilizado para iniciar sesión. |
| password_hash | VARCHAR(255) | NOT NULL | Hash seguro de la contraseña. |
| rol_id | BIGINT | FK → roles.id, NOT NULL | Rol asignado al usuario. |
| activo | BOOLEAN | NOT NULL, DEFAULT TRUE | Estado de la cuenta. |

### Tabla: movimientos

| Campo | Tipo | Restricciones | Descripción |
|---|---|---|---|
| id | BIGINT | PK, AUTO_INCREMENT | Identificador único del movimiento. |
| producto_id | BIGINT | FK → productos.id, NOT NULL | Producto afectado por el movimiento. |
| usuario_id | BIGINT | FK → usuarios.id, NOT NULL | Usuario responsable del movimiento. |
| tipo | ENUM('ENTRADA','SALIDA') | NOT NULL | Tipo de movimiento realizado. |
| cantidad | DECIMAL(12,3) | NOT NULL, CHECK > 0 | Cantidad ingresada o retirada. |
| fecha | DATETIME | NOT NULL | Fecha y hora del movimiento. |
| motivo | ENUM('VENTA','MERMA_VENCIMIENTO','AJUSTE') | Obligatorio para salidas; NULL para entradas | Motivo de la salida del producto. |
| observacion | VARCHAR(255) | NULL | Información adicional del movimiento. |

### Relaciones entre tablas

| Tabla principal | Tabla relacionada | Cardinalidad |
|---|---|---|
| categorias | productos | 1:N |
| roles | usuarios | 1:N |
| productos | movimientos | 1:N |
| usuarios | movimientos | 1:N |

*Nivel de normalización alcanzado:* Tercera Forma Normal (3FN).

La base de datos cumple con los principios de normalización debido a que:

- Primera Forma Normal (1FN): los campos contienen valores individuales y no existen grupos repetitivos.
- Segunda Forma Normal (2FN): los atributos dependen completamente de la clave primaria correspondiente.
- Tercera Forma Normal (3FN): se eliminan las dependencias transitivas entre atributos no clave, almacenando las categorías y los roles en tablas independientes.

El stock actual se almacenará como un saldo calculado y mantenido por el sistema para optimizar las consultas del inventario. Esta redundancia controlada se justifica por el requisito de rendimiento RNF-01.

El registro de movimientos y la actualización del stock se realizarán dentro de una misma transacción para garantizar la consistencia de la información.

Los productos y usuarios serán desactivados de manera lógica, evitando la eliminación de registros relacionados con el historial del inventario
---

## 4. Diagramas de secuencia de diseño

Los diagramas de secuencia representan la interacción entre los usuarios, la interfaz web, los controladores, los servicios, los repositorios y la base de datos.

### Iniciar sesión (CU-01) — versión técnica

![Diagrama de secuencia de inicio de sesión](Diagrama/secuencia-diseno-login.png)

1. El usuario ingresa su nombre de usuario y contraseña.
2. La interfaz envía las credenciales al componente de autenticación.
3. Spring Security solicita a AuthService los datos del usuario.
4. AuthService consulta a UsuarioRepository.
5. UsuarioRepository recupera la información almacenada en MySQL.
6. Spring Security verifica la contraseña mediante BCrypt y comprueba que la cuenta esté activa.
7. El sistema establece una sesión autenticada y habilita las funcionalidades correspondientes al rol.

*Flujo alternativo:* si las credenciales son incorrectas o el usuario está desactivado, el sistema deniega el acceso y muestra un mensaje de error.

### Registrar producto (CU-02) — versión técnica

![Diagrama de secuencia de registrar producto](Diagrama/secuencia-diseno-producto.png)

1. El Administrador completa el formulario de registro.
2. La interfaz envía los datos a ProductoController.
3. ProductoController solicita a ProductoService registrar el producto.
4. ProductoService valida los campos y verifica que el código sea único mediante ProductoRepository.
5. El servicio verifica la categoría seleccionada.
6. ProductoRepository almacena el nuevo producto en MySQL.
7. Si el stock inicial es mayor que cero, se registra una entrada inicial dentro de la misma transacción.
8. El sistema muestra un mensaje de confirmación.

*Flujo alternativo:* si el código ya existe o los datos ingresados son incorrectos, el sistema rechaza el registro sin guardar información inválida.

### Registrar entrada (CU-06) — versión técnica

![Diagrama de secuencia de registrar entrada](Diagrama/secuencia-diseno-entrada.png)

1. El usuario selecciona el producto e ingresa la cantidad recibida.
2. MovimientoController recibe la solicitud.
3. MovimientoController llama al método registrarEntrada() de MovimientoService.
4. MovimientoService consulta el producto mediante ProductoRepository y bloquea temporalmente su registro.
5. El servicio verifica que el producto esté activo y que la cantidad sea mayor que cero.
6. Se suma la cantidad ingresada al stock actual.
7. MovimientoRepository almacena el movimiento de entrada.
8. ProductoRepository actualiza el stock.
9. MySQL confirma ambas operaciones dentro de una misma transacción.
10. El sistema muestra el stock actualizado.

*Flujo alternativo:* si el producto está desactivado, la cantidad es inválida o se produce un error de persistencia, el sistema rechaza la operación y revierte los cambios.

### Registrar salida (CU-07) — versión técnica

![Diagrama de secuencia de registrar salida](Diagrama/secuencia-diseno-salida.png)

1. El usuario selecciona el producto, ingresa la cantidad y selecciona el motivo de salida.
2. MovimientoController recibe los datos.
3. MovimientoController llama al método registrarSalida() de MovimientoService.
4. MovimientoService consulta y bloquea temporalmente el producto mediante ProductoRepository.
5. El servicio verifica que el producto esté activo, que la cantidad sea mayor que cero y que exista un motivo de salida.
6. Se comprueba que el stock disponible sea suficiente.
7. MovimientoService calcula el nuevo stock.
8. MovimientoRepository registra la salida y ProductoRepository actualiza las existencias.
9. MySQL confirma ambas operaciones dentro de una misma transacción.
10. El sistema muestra una confirmación y el stock actualizado.
11. Si el stock resultante es inferior al mínimo, se muestra una alerta de bajo stock.

*Flujo alternativo:* si la cantidad solicitada supera el stock disponible, el sistema rechaza la operación y muestra un mensaje de error sin modificar el inventario.

### Consultar productos con bajo stock (CU-08) — versión técnica

![Diagrama de secuencia de consultar bajo stock](Diagrama/secuencia-diseno-bajo-stock.png)

1. El usuario selecciona la opción Bajo stock.
2. InventarioController recibe la solicitud.
3. InventarioController solicita a InventarioService consultar los productos con bajo stock.
4. InventarioService utiliza ProductoRepository para consultar los productos activos cuyas existencias sean inferiores al mínimo establecido.
5. MySQL devuelve los resultados.
6. El servicio calcula la cantidad faltante de cada producto.
7. La interfaz muestra el listado de productos que necesitan reposición.

*Flujo alternativo:* si no existen productos con stock inferior al mínimo, el sistema muestra un mensaje indicando que no hay productos pendientes de reposición

---

## 5. Diseño de interfaz de usuario

Las interfaces de alta fidelidad del sistema StockMini estarán orientadas a facilitar el uso por parte de la propietaria y los encargados del Minisúper La Candelaria.

El diseño utilizará una interfaz web sencilla, con colores uniformes, formularios claros, mensajes de validación y un menú de navegación que permita acceder a las funcionalidades principales.

Se mantendrán los campos, acciones y flujos establecidos en los casos de uso y wireframes de la etapa de Análisis.

### Pantallas principales — alta fidelidad

| Pantalla | Descripción | Caso de uso |
|---|---|---|
| Inicio de sesión | Formulario con nombre de usuario y contraseña. Permite acceder según el rol asignado. | CU-01 |
| Panel principal | Presenta un resumen del inventario, alertas de bajo stock y movimientos recientes. | CU-08, CU-09, CU-10 |
| Gestión de productos | Permite registrar, modificar, buscar y desactivar productos. | CU-02, CU-03, CU-04, CU-05 |
| Registrar entrada | Permite seleccionar un producto, ingresar la cantidad, fecha y observación opcional. | CU-06 |
| Registrar salida | Permite seleccionar un producto, cantidad, fecha y motivo de salida. Muestra el stock actual, mínimo y resultante. | CU-07 |
| Bajo stock | Muestra los productos con existencias inferiores al mínimo, cantidad disponible y faltante. Permite acceder al registro de una entrada. | CU-08 |
| Inventario actual | Permite consultar productos, categorías, unidades de medida, existencias y estados. | CU-09 |
| Historial de movimientos | Permite consultar entradas y salidas mediante filtros por producto y fecha. | CU-10 |
| Gestión de usuarios | Permite registrar usuarios, asignar roles y desactivar cuentas. | CU-11 |

### Permisos de navegación

| Funcionalidad | Administrador | Encargado |
|---|---|---|
| Iniciar sesión | Sí | Sí |
| Registrar productos | Sí | No |
| Modificar productos | Sí | No |
| Desactivar productos | Sí | No |
| Buscar productos | Sí | Sí |
| Registrar entradas | Sí | Sí |
| Registrar salidas | Sí | Sí |
| Consultar bajo stock | Sí | Sí |
| Consultar inventario | Sí | Sí |
| Consultar historial | Sí | Sí |
| Gestionar usuarios | Sí | No |

Los permisos serán verificados en el servidor, además de adaptar las opciones visibles en la interfaz según el rol del usuario.

*Prototipo navegable:*

[Acceder al prototipo de alta fidelidad de StockMini](StockMini_Prototipo.html)

El prototipo fue planteado mediante HTML, CSS y JavaScript como alternativa a Figma, permitiendo representar las principales pantallas y simular la navegación del sistema directamente desde GitHub Pages.

El prototipo utiliza datos de demostración y no está conectado a una base de datos real. Su finalidad es validar la interfaz y la experiencia de usuario antes de la implementación definitiva.


---

## 6. Patrones de diseño aplicados

| Patrón | Dónde se aplica | Por qué |
|---|---|---|
| MVC (Modelo-Vista-Controlador) | Entidades, interfaces web y clases ProductoController, MovimientoController, InventarioController y UsuarioController. | Permite separar los datos, la presentación y el procesamiento de las solicitudes, evitando incorporar lógica del negocio directamente en la interfaz. |
| Repository | ProductoRepository, MovimientoRepository, UsuarioRepository, CategoriaRepository y RolRepository. | Permite centralizar las operaciones de acceso a MySQL y evitar que los servicios dependan directamente de consultas SQL. |
| Service Layer | ProductoService, MovimientoService, InventarioService y UsuarioService. | Centraliza las reglas del negocio, como la validación de cantidades, la prevención de stock negativo y el registro transaccional de movimientos. |
| Dependency Injection | Controladores, servicios y repositorios gestionados mediante Spring Boot. | Reduce el acoplamiento entre componentes y permite sustituir dependencias durante las pruebas unitarias. |
| DTO (Data Transfer Object) | Comunicación entre formularios, controladores y servicios. | Permite transferir únicamente los datos necesarios y evitar la exposición de información sensible, como el hash de las contraseñas. |

La aplicación de estos patrones permitirá desarrollar un sistema organizado, mantenible y coherente con la arquitectura en capas seleccionada.

---

## 7. Diagrama de despliegue

![Diagrama de despliegue](Diagrama/despliegue.png)

El diagrama de despliegue representa la infraestructura tecnológica necesaria para ejecutar el sistema StockMini.

Inicialmente, la aplicación y la base de datos podrán instalarse en una misma computadora, considerando los recursos limitados del Minisúper La Candelaria.

### Nodos y artefactos desplegados

| Nodo | Artefacto o componente desplegado | Responsabilidad |
|---|---|---|
| Dispositivo cliente | Navegador web | Permitir al usuario acceder a las interfaces del sistema. |
| Servidor de aplicaciones | stockmini.jar | Ejecutar la aplicación desarrollada en Java y Spring Boot. |
| Servidor web | Apache Tomcat integrado | Recibir y procesar las solicitudes HTTP o HTTPS. |
| Servidor de base de datos | MySQL y esquema stockmini | Almacenar los productos, usuarios, categorías, roles y movimientos. |
| Almacenamiento de respaldo | Archivos de copia de seguridad SQL | Conservar copias de seguridad de la información. |
| GitHub Pages | index.html, documentación, diagramas y prototipo HTML | Publicar las entregas académicas del proyecto. |

### Conexiones y protocolos

| Origen | Destino | Protocolo |
|---|---|---|
| Navegador web | Servidor de aplicaciones | HTTP local, puerto 8080; HTTPS si se habilita acceso mediante red. |
| Aplicación Spring Boot | MySQL | JDBC sobre TCP/IP, puerto 3306. |
| Navegador web | GitHub Pages | HTTPS. |

El usuario accederá al sistema mediante un navegador web. Spring Boot procesará las solicitudes y se comunicará con MySQL mediante Spring Data JPA y JDBC.

El acceso a la base de datos estará restringido a la aplicación, evitando que los usuarios se conecten directamente a MySQL.

Se realizarán copias de seguridad periódicas de la base de datos para reducir el riesgo de pérdida de información.

Debido a que el minisúper actualmente no cuenta con una computadora destinada al control de inventario, será necesario disponer de un equipo para la implementación definitiva.

GitHub Pages se utilizará exclusivamente para publicar la documentación y el prototipo estático. La aplicación definitiva deberá ejecutarse en un entorno compatible con Java y MySQL.

---

## 8. Plan de pruebas

El plan de pruebas tiene como finalidad verificar el cumplimiento de los requisitos funcionales, no funcionales y las reglas del negocio definidos durante la etapa de Análisis.

| Tipo de prueba | Alcance | Criterio de éxito |
|---|---|---|
| Pruebas unitarias | Métodos y servicios responsables de validar productos, cantidades y movimientos. | Cobertura mínima propuesta del 70% de la capa de servicios y aprobación de los casos críticos. |
| Pruebas de integración | Comunicación entre controladores, servicios, repositorios y MySQL. | Los datos se almacenan correctamente y las transacciones se revierten ante errores. |
| Pruebas funcionales | Registro de productos, entradas, salidas, búsquedas, inventario y gestión de usuarios. | Cumplimiento de los requisitos funcionales RF-01 a RF-12. |
| Pruebas de seguridad | Autenticación, contraseñas y permisos según roles. | Ningún usuario puede acceder a funcionalidades no autorizadas. |
| Pruebas de rendimiento | Consultas y operaciones con hasta 5.000 productos. | Tiempo de respuesta inferior a dos segundos en el entorno de prueba definido. |
| Pruebas de usabilidad | Navegación, formularios y registro de movimientos. | Registro de entradas y salidas en un máximo de tres pasos principales. |
| Pruebas de recuperación | Copias de seguridad y restauración de MySQL. | Recuperación íntegra de los datos almacenados. |
| Pruebas de aceptación | Validación de los casos de uso principales con la propietaria y los encargados del minisúper. | Los usuarios validan los flujos principales y confirman que responden a las necesidades identificadas. |

### Casos de prueba y trazabilidad

| ID | Requisito o caso de uso | Caso de prueba | Resultado esperado |
|---|---|---|---|
| CP-01 | RF-01 / CU-02 | Registrar un producto con stock inicial de 10 unidades. | Se registra el producto y su entrada inicial. |
| CP-02 | RN-01 | Registrar un producto con código duplicado. | El sistema rechaza el registro. |
| CP-03 | RF-02 / CU-03 | Modificar el nombre y stock mínimo de un producto. | Se actualizan los datos sin modificar directamente el stock actual. |
| CP-04 | RF-03 / RN-06 | Desactivar un producto. | El producto queda inactivo, conserva su historial y no admite nuevos movimientos. |
| CP-05 | RF-04 / CU-05 | Buscar productos por nombre, código o categoría. | Se muestran los resultados correspondientes. |
| CP-06 | RF-05 / RF-07 | Registrar una entrada de 10 unidades con stock inicial de 20. | El stock aumenta a 30 unidades y se registra el movimiento. |
| CP-07 | RF-06 / RF-07 | Registrar una salida de 5 unidades con stock inicial de 20. | El stock disminuye a 15 unidades y se registra el movimiento. |
| CP-08 | RN-02 / RN-03 / RN-04 | Registrar cantidades inválidas, salidas superiores al stock o salidas sin motivo. | El sistema rechaza cada operación sin modificar las existencias. |
| CP-09 | RF-08 / RN-05 | Consultar un producto con stock de 3 y mínimo de 10; comprobar también un producto con stock igual al mínimo. | Se muestra un faltante de 7 unidades en el primer caso y no se genera alerta en el segundo. |
| CP-10 | RF-09 / CU-09 | Consultar el inventario actual. | Se muestran las cantidades y estados correctos. |
| CP-11 | RF-10 / RN-07 / RN-08 | Consultar el historial e intentar modificar un movimiento registrado. | Los filtros funcionan y el movimiento conserva su fecha, usuario y datos originales. |
| CP-12 | RF-11 / RNF-02 | Iniciar sesión con credenciales válidas, incorrectas y cuentas desactivadas. | Solo los usuarios activos con credenciales correctas acceden al sistema. |
| CP-13 | RF-12 / RN-09 / RN-10 | Crear un usuario y verificar los permisos del Encargado. | El usuario recibe el rol asignado y no accede a funciones restringidas. |
| CP-14 | RNF-05 | Simular un error de persistencia o dos salidas simultáneas. | Se mantiene la consistencia del inventario y no se generan existencias negativas. |
| CP-15 | RNF-01 / RNF-07 | Consultar el inventario con 5.000 productos en el equipo objetivo. | La consulta responde en menos de dos segundos. |
| CP-16 | RNF-03 / RNF-04 | Registrar un movimiento utilizando un navegador web. | La operación se completa en un máximo de tres pasos. |
| CP-17 | RNF-06 | Realizar y restaurar una copia de seguridad. | Se recuperan correctamente los productos, usuarios y movimientos. |
| CP-18 | RNF-08 | Modificar una regla de negocio en la capa de servicios. | El cambio no requiere modificaciones innecesarias en las demás capas y las pruebas de regresión se aprueban. |

### Herramientas previstas

| Herramienta | Utilización |
|---|---|
| JUnit 5 | Ejecución de pruebas unitarias. |
| Mockito | Simulación de dependencias y repositorios. |
| Spring Boot Test | Ejecución de pruebas de integración. |
| Spring Security Test | Verificación de autenticación y permisos. |
| MySQL de prueba | Validación de consultas, restricciones y transacciones. |
| Postman | Verificación de solicitudes y respuestas HTTP. |
| Navegadores web | Pruebas de interfaz, navegación y compatibilidad. |

Los casos de prueba corresponden a la planificación de la etapa de diseño. Su ejecución y validación se realizarán durante la implementación del sistema.

---

## 9. Stack tecnológico final

| Componente | Tecnología confirmada | Justificación final |
|---|---|---|
| Lenguaje de programación | Java 21 LTS | Permite desarrollar aplicaciones orientadas a objetos y mantener la coherencia con el modelado UML. |
| Framework backend | Spring Boot 3.5.x | Facilita el desarrollo de aplicaciones web y la implementación de una arquitectura en capas. |
| Framework de presentación | Spring MVC 6.2.x | Permite organizar la comunicación entre las vistas, los controladores y el modelo. |
| Base de datos | MySQL 8.4 LTS | Permite almacenar información relacional y garantizar la integridad mediante restricciones y transacciones. |
| Persistencia | Spring Data JPA 3.5.x | Facilita las operaciones de acceso a datos mediante repositorios. |
| Mapeo objeto-relacional | Hibernate 6.6.x | Permite relacionar las entidades Java con las tablas de la base de datos. |
| Seguridad | Spring Security 6.5.x | Permite gestionar la autenticación, las sesiones y los permisos según roles. |
| Protección de contraseñas | BCrypt | Permite almacenar contraseñas mediante un hash seguro con sal. |
| Frontend | HTML Living Standard, CSS y JavaScript ES2022 | Permite desarrollar interfaces web accesibles desde navegadores. |
| Motor de plantillas | Thymeleaf 3.1.x | Facilita la integración de las interfaces HTML con Spring Boot. |
| Validación | Jakarta Validation 3.0 | Permite validar los datos recibidos mediante formularios y solicitudes. |
| Servidor web | Apache Tomcat 10.1.x | Permite ejecutar la aplicación web mediante el servidor integrado de Spring Boot. |
| Gestión de dependencias | Maven 3.9.x | Facilita la administración de dependencias y la compilación del proyecto. |
| Control de versiones | Git 2.x | Permite registrar y controlar los cambios realizados durante el desarrollo. |
| Repositorio | GitHub, servicio web | Facilita el trabajo colaborativo y el almacenamiento de los archivos del proyecto. |
| Publicación | GitHub Pages, servicio web | Permite publicar la documentación y el prototipo estático de las entregas. |
| Modelado | UML 2.5.1 y Draw.io, servicio web | Permite elaborar los diagramas técnicos del sistema. |
| Prototipado | HTML, CSS y JavaScript ES2022 | Permite crear un prototipo navegable de alta fidelidad compatible con GitHub Pages. |
| Pruebas unitarias | JUnit 5.x y Mockito 5.x | Permite verificar las clases, métodos y reglas del negocio. |
| Pruebas de integración | Spring Boot Test 3.5.x | Permite comprobar la interacción entre los componentes del sistema. |

*Justificación respecto a la selección preliminar:*

Se mantienen las tecnologías principales seleccionadas durante la etapa de Conceptualización: Java, Spring Boot, MySQL, GitHub, GitHub Pages y Draw.io.

Durante la etapa de Diseño se establecen las versiones tecnológicas objetivo y se incorporan herramientas complementarias para la persistencia, seguridad, validación, gestión de dependencias y ejecución de pruebas.

El prototipo HTML sustituye a Figma como herramienta de presentación de las interfaces, debido a que permite integrar la navegación directamente en GitHub Pages y constituye una alternativa válida para la entrega.

Las versiones específicas de parche de las dependencias serán establecidas mediante Maven durante la implementación. Los servicios web gestionados no poseen una versión local fija.

La selección tecnológica mantiene el alcance original del proyecto, centrado en el control de inventario, sin incorporar módulos de ventas, facturación electrónica, pagos, contabilidad ni integración con proveedores.

---

[← Anterior: Análisis](analisis.md)
