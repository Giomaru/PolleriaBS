# 🍗 Pollería Brasas y Sazón

Aplicación web para una pollería: los clientes ven la carta, se registran y hacen pedidos; el administrador gestiona productos, atiende pedidos y genera reportes por fechas.

Proyecto académico del curso de Desarrollo de Entornos Web en **CIBERTEC** (2023), desarrollado en equipo y actualizado en 2026 para que cualquiera pueda ejecutarlo con un solo comando.

![Java](https://img.shields.io/badge/Java-17-orange) ![Jakarta EE](https://img.shields.io/badge/Jakarta%20Servlet-6.0-blue) ![Tomcat](https://img.shields.io/badge/Tomcat-10.1-yellow) ![MySQL](https://img.shields.io/badge/MySQL-8-4479A1) ![Docker](https://img.shields.io/badge/Docker-ready-2496ED)

## Funcionalidades

**Cliente**
- Carta por categorías: brasas, parrillas, fusión criolla, broaster, hamburguesas, ensaladas y desayunos
- Registro e inicio de sesión
- Detalle de producto con cálculo de subtotal y registro del pedido

**Administrador**
- CRUD de productos con borrado lógico (no se pierden datos históricos)
- Gestión de pedidos: listado y cambio de estado a *ENTREGADO*
- Reporte de pedidos por rango de fechas

## Arquitectura

Patrón **MVC** clásico de Jakarta EE:

```
PolleriaBS/src/main/
├── java/
│   ├── model/          → entidades (Producto, Pedido, Usuario, Categoria)
│   ├── interfaces/     → contratos de acceso a datos
│   ├── mantenimiento/  → DAOs con JDBC (PreparedStatement y procedimiento almacenado)
│   ├── servlets/       → controladores (login, productos, carta, pedidos)
│   ├── etiquetas/      → custom tags JSP (combos de categorías)
│   └── utils/          → conexión a MySQL por variables de entorno
└── webapp/             → vistas JSP, CSS, JS e imágenes
database/bd_polleria.sql → esquema, procedimiento almacenado y datos de ejemplo
```

- Las consultas usan **PreparedStatement** y el login un **procedimiento almacenado** (`usp_validaAcceso`), lo que evita inyección SQL.
- Las credenciales de la base de datos se leen de variables de entorno (`DB_URL`, `DB_USER`, `DB_PASSWORD`).

## Ejecutar

**Con Docker (recomendado):**

```bash
docker compose up --build
```

Abre http://localhost:8080. Docker levanta MySQL con el esquema y los datos de ejemplo, compila la aplicación con Maven y la despliega en Tomcat.

| Usuario | Clave | Rol |
|---|---|---|
| `admin` | `admin123` | Administrador |
| `cliente` | `cliente123` | Cliente |

**Sin Docker:** importa `database/bd_polleria.sql` en MySQL 8, define `DB_PASSWORD` con tu clave de MySQL y ejecuta el proyecto en Tomcat 10.1 desde Eclipse (*Import → Existing Projects*), o compílalo con `mvn package` dentro de la carpeta `PolleriaBS`.

### Publicarla

`render.yaml` la despliega en Render (plan gratuito, Docker). MySQL va aparte, por ejemplo en Aiven gratis: se carga `database/` en una base `bd_polleria` y en Render se completan `DB_URL`, `DB_USER` y `DB_PASSWORD`. La URL debe pedir SSL:

```
jdbc:mysql://HOST:PUERTO/bd_polleria?sslMode=REQUIRED&serverTimezone=America/Lima&characterEncoding=UTF-8
```

## Mejoras de 2026

- Script SQL de la base de datos, reconstruido a partir del código (antes no estaba en el repositorio).
- Credenciales fuera del código, en variables de entorno.
- Corregido `web.xml`, que referenciaba una clase inexistente e impedía el despliegue.
- **Diseño adaptable** a celular, tablet y PC (`css/responsive.css`): rejillas fluidas, imágenes que no se deforman, menús que se ajustan y formularios y tablas usables en pantallas chicas.
- Cada producto de la carta muestra su propia foto, con una imagen de respaldo si no tiene.
- Corregidos errores de JavaScript que detenían los scripts en algunas páginas.
- Datos con tildes y ñ guardados correctamente en UTF-8.
- Compilación con **Maven** y ejecución con **Docker Compose**.

## Limitaciones conocidas

Proyecto de aprendizaje, con decisiones que hoy haría distinto:

- Las contraseñas se guardan en texto plano; en producción usaría un hash como **BCrypt**.
- Las vistas JSP mezclan HTML y Java; hoy separaría el frontend y expondría una API REST.
- No tiene pruebas automatizadas.

## Equipo

- **Giomar Ramirez** — [GitHub](https://github.com/Giomaru) · [LinkedIn](https://www.linkedin.com/in/giomaru/)
- Jacky Garay — carta y pedidos con base de datos, reporte de pedidos
- Manuel León — mantenimiento de productos
