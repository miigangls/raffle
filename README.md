# RifaManía — Sistema de Rifas Online

Plataforma web para la gestión y venta de rifas online: tienda pública, API REST propia y panel de administración (CMS) con gestor de archivos, páginas dinámicas y pasarelas de pago.

## Stack

- **PHP 8** (MVC propio, sin framework)
- **MySQL / MariaDB** (PDO)
- **API REST** propia con autenticación **JWT** (`firebase/php-jwt`)
- **AdminLTE-like / Bootstrap 5** en el CMS
- **PHPMailer** para correos transaccionales
- Pasarelas de pago: **PayPal** y **D-Local** (sandbox)

## Estructura

```
api/        API REST (endpoints GET/POST/PUT/DELETE, JWT)
web/        Tienda pública (home, checkout, confirmación)
cms/        Panel de administración (rifas, productos, páginas, FMS)
template/   Template HTML estático de referencia
raffledb.sql Dump de la base de datos (14 tablas, datos de demo)
```

## Ejecutar con Docker (recomendado)

Requisitos: Docker y Docker Compose.

```bash
docker compose up -d
```

Levanta tres servicios:

| Servicio | URL / Puerto |
|---|---|
| Tienda (web) | http://localhost:8084 |
| Panel CMS | http://localhost:8084/cms |
| API REST | http://localhost:8084/api |
| phpMyAdmin | http://localhost:8085 |
| MySQL | localhost:3312 |

El dump `raffledb.sql` se importa automáticamente en el primer arranque (base `raffledb`, usuario `root` sin contraseña).

> Los archivos `docker/`, `docker-compose.yml` y `raffledb.sql` están en `.gitignore`: son solo para correr el proyecto en local.

## Credenciales de demo

El panel CMS y la tienda usan los datos del dump. Consulta la tabla `admins` en phpMyAdmin.

## Notas

- Las credenciales de **PayPal** y **D-Local** en `web/controllers/curl.controller.php` están vacías (placeholders): hay que rellenarlas con las llaves del sandbox para probar pagos reales.
- El API usa una apikey de muestra en `api/models/connection.php` (header `Authorization`). Cambiarla en producción.
- La documentación de la API está en `api/Documentación-APIRESTFul.pdf` y las colecciones Postman en la raíz del repo.
- Los correos usan PHPMailer con el remitente `noreply@rifamania.com` (configurar SMTP real en producción).
