---
title: "Diseño"
layout: default
---

[← Volver al inicio](index.md)

# Entrega 3 · Diseño

> *Cómo se construirá el sistema: arquitectura y detalle técnico.*

---

## 1. Arquitectura del sistema

**Estilo arquitectónico elegido:** [ej. Arquitectura en capas / Cliente-servidor / Microservicios]

**Diagrama de arquitectura:**

`[Insertar imagen: diagramas/arquitectura.png]`

**Justificación:** [por qué se eligió este estilo para este proyecto]

---

## 2. Diagrama de clases de diseño

`[Insertar imagen: diagramas/clases-diseno.png]`

[Breve descripción de las clases principales, sus responsabilidades y relaciones. Indicar patrones de diseño aplicados dentro de este modelo, si corresponde.]

---

## 3. Diseño de base de datos

**Modelo entidad-relación / diagrama físico:**

`[Insertar imagen: diagramas/modelo-er.png]`

**Diccionario de datos (tablas principales):**

### Tabla: [nombre_tabla]

| Campo | Tipo | Restricciones | Descripción |
|---|---|---|---|
| id | [tipo] | PK | [descripción] |
| [campo2] | [tipo] | [ej. NOT NULL] | [descripción] |
| [campo3] | [tipo] | [ej. FK → otra_tabla] | [descripción] |

*(Repetir para cada tabla principal.)*

**Nivel de normalización alcanzado:** [ej. 3FN — breve justificación]

---

## 4. Diagramas de secuencia de diseño

**[Nombre del flujo] — versión técnica:**

`[Insertar imagen: diagramas/secuencia-diseno-flujo1.png]`

[Detalle de clases, componentes y mensajes intercambiados.]

---

## 5. Diseño de interfaz de usuario

**[Nombre de la pantalla] — alta fidelidad:**

`[Insertar imagen o enlace a prototipo navegable: diagramas/ui-pantalla1.png]`

**Prototipo navegable (si aplica):** [enlace a Figma / similar]

---

## 6. Patrones de diseño aplicados

| Patrón | Dónde se aplica | Por qué |
|---|---|---|
| [ej. MVC] | [módulo o capa] | [beneficio que aporta] |
| [ej. Repository] | [módulo o capa] | [beneficio que aporta] |

---

## 7. Diagrama de despliegue

![Diagrama de despliegue](Diagrama/despliegue.png)

El sistema estará compuesto por un dispositivo cliente, un servidor de aplicaciones y una base de datos.

El usuario accederá al sistema mediante un navegador web desde una computadora.

El servidor de aplicaciones ejecutará el sistema desarrollado en Java y Spring Boot, utilizando el servidor web Apache Tomcat integrado. Este componente será responsable de procesar las solicitudes y ejecutar las operaciones del inventario.

La base de datos MySQL almacenará la información de los productos, categorías, usuarios, roles y movimientos.

La comunicación entre el navegador y el servidor se realizará mediante HTTP o HTTPS, mientras que la comunicación entre la aplicación y la base de datos se realizará mediante JDBC y Spring Data JPA.

Inicialmente, la aplicación y la base de datos podrán ejecutarse en un mismo equipo, reduciendo los costos de infraestructura. Para la implementación definitiva será necesario disponer de una computadora, debido a que actualmente el minisúper no cuenta con un equipo destinado al control del inventario.

GitHub Pages será utilizado para publicar la documentación y los prototipos del proyecto, mientras que la aplicación definitiva deberá ejecutarse en un entorno compatible con Java y MySQL.

---

## 8. Plan de pruebas

| Tipo de prueba | Alcance | Criterio de éxito |
|---|---|---|
| Pruebas unitarias | Validación de cantidades, actualización del stock, detección de bajo stock y reglas del negocio. | Cobertura mínima del 70% de la capa de servicios y aprobación de los casos críticos. |
| Pruebas de integración | Comunicación entre controladores, servicios, repositorios y base de datos MySQL. | Los datos se almacenan y recuperan correctamente, sin inconsistencias. |
| Pruebas funcionales | Registro de productos, entradas, salidas, búsquedas, inventario y gestión de usuarios. | Cumplimiento de los requisitos funcionales definidos durante el análisis. |
| Pruebas de seguridad | Inicio de sesión, almacenamiento de contraseñas y permisos según roles. | Los usuarios no autorizados no pueden acceder a funciones restringidas. |
| Pruebas de rendimiento | Consultas y registro de movimientos con hasta 5.000 productos. | Tiempo de respuesta inferior a 2 segundos. |
| Pruebas de usabilidad | Navegación, formularios y facilidad de utilización. | El usuario puede registrar un movimiento en un máximo de tres pasos principales. |
| Pruebas de recuperación | Copias de seguridad y restauración de la base de datos. | La información puede recuperarse correctamente. |
| Pruebas de aceptación | Validación de las funcionalidades principales con la propietaria del minisúper. | La cliente confirma que el sistema responde a las necesidades identificadas. |

---

## 9. Stack tecnológico final

| Componente | Tecnología confirmada | Justificación final |
|---|---|---|
| Lenguaje de programación | Java | Permite desarrollar aplicaciones utilizando programación orientada a objetos y organizar el sistema mediante clases y componentes. |
| Framework | Spring Boot | Facilita el desarrollo de aplicaciones web y la implementación de una arquitectura en capas. |
| Base de datos | MySQL | Permite almacenar información de manera organizada y garantizar la integridad de los movimientos del inventario. |
| Frontend | HTML, CSS y JavaScript | Permite desarrollar interfaces web sencillas, intuitivas y accesibles desde un navegador. |
| Acceso a datos | Spring Data JPA | Facilita la comunicación entre las entidades del sistema y la base de datos. |
| Seguridad | Spring Security y BCrypt | Permite gestionar la autenticación, los permisos y el almacenamiento seguro de contraseñas. |
| Gestión de dependencias | Maven | Facilita la administración de las dependencias y la compilación del proyecto. |
| Control de versiones | Git | Permite registrar y controlar los cambios realizados durante el desarrollo. |
| Repositorio | GitHub | Facilita el almacenamiento del proyecto y el trabajo colaborativo entre los integrantes. |
| Publicación | GitHub Pages | Permite publicar la documentación y los prototipos estáticos del proyecto. |
| Modelado de diagramas | Draw.io | Permite elaborar los diagramas UML y los modelos técnicos del sistema. |
| Diseño de interfaces | Figma | Permite diseñar prototipos de alta fidelidad de las interfaces. |
| Herramientas de pruebas | JUnit y Mockito | Permite verificar el funcionamiento de las clases y las reglas del negocio. |

---

[← Anterior: Análisis](analisis.md)
