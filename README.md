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

## Configuración (.env)

Las credenciales se leen desde un archivo `.env` en la raíz del proyecto (no está en el repo). Copia el ejemplo y rellena tus valores:

```bash
cp .env.example .env
```

Variables disponibles:

| Variable | Descripción |
|---|---|
| `DB_HOST` `DB_NAME` `DB_USER` `DB_PASS` | Conexión a la base de datos |
| `API_APIKEY` | Llave del header `Authorization` que web/cms envían a la API |
| `JWT_SECRET` | Firma de los tokens de autenticación |
| `PAYPAL_CLIENT_ID` `PAYPAL_CLIENT_SECRET` | PayPal sandbox |
| `DLOCAL_API_KEY` `DLOCAL_SECRET_KEY` | D-Local sandbox |

> El token de OpenAI del CMS se guarda en la base de datos (`admins.chatgpt_admin`), no en el `.env`.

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

> Los archivos `docker/`, `docker-compose.yml` y `.env` están en `.gitignore`: son solo para correr el proyecto en local. El dump `raffledb.sql` sí va en el repo para tener la base de datos de demo.

## Credenciales de demo

El panel CMS y la tienda usan los datos del dump. Consulta la tabla `admins` en phpMyAdmin.

## Notas

- Las credenciales de **PayPal** y **D-Local** se configuran en el `.env` (vacías por defecto): hay que rellenarlas con las llaves del sandbox para probar pagos reales.
- El API usa la apikey del `.env` (header `Authorization`). Cambiarla en producción.
- La documentación de la API está en `api/Documentación-APIRESTFul.pdf` y las colecciones Postman en la raíz del repo.
- Los correos usan PHPMailer con el remitente `noreply@rifamania.com` (configurar SMTP real en producción).
