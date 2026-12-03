# App Autos – Gestión Vehicular

Desarrollo con CodeIgniter 4.7, PHP 8.4, MySQL 8.4 y Docker Compose.
Migrado desde CodeIgniter 3; el código original queda en `_legacy_ci3/` solo como referencia (no entra en la imagen Docker).

## Desplegar después de cada cambio

Con Docker Desktop iniciado, ejecuta en **CMD** o **PowerShell**, desde la carpeta del proyecto:

```cmd
docker compose up -d --build --force-recreate
```

Reconstruye la imagen y crea o reemplaza los contenedores de la aplicación y MySQL. Conserva los datos de la base. `esquema_db.sql` se importa automáticamente solo en la primera creación del volumen; modificar ese archivo no actualiza una base existente. Para recrear la base desde cero (borra los datos): `.\rehacer-db.ps1`.

Abre http://localhost:8081/login y recarga con **Ctrl+F5** para ver los cambios.

Acceso inicial: usuario **admin**, contraseña **admin**.

## Migraciones

Después de desplegar, aplica las migraciones pendientes a una base existente (no hace daño si ya están aplicadas):

```cmd
docker compose exec app php spark migrate --all
```

CodeIgniter guarda su historial en `ci_migrations`; la tabla `migrations` pertenece al esquema heredado.

## Permisos sobre vehículos

Cada usuario solo puede ver (en el listado y en el modal de detalle) los vehículos activos que le corresponden. El detalle se pide por `POST /vehiculo/detalle` con token CSRF, así el ID no aparece en la URL; ocultar el ID no es la protección: la protección es este control de permisos. El mismo control lo aplica `VehiculoModel` en ambos casos:

- `users.acceso_total_vehiculos = 1`: ve toda la flota activa. Los usuarios que existían antes de la migración la tienen.
- `users.acceso_total_vehiculos = 0` (valor por defecto de los usuarios nuevos): solo ve los vehículos asignados en `usuario_vehiculos`.

```sql
-- Dar acceso al usuario 5 sobre el vehículo 28
INSERT INTO usuario_vehiculos (user_id, vehiculo_id, created_at) VALUES (5, 28, NOW());
```

Un vehículo no autorizado responde 404, igual que uno inexistente, y el intento queda registrado como `WARNING` en `writable/logs`.

## Configuración

| Variable          | Por defecto  | Uso                                   |
|-------------------|--------------|---------------------------------------|
| `APP_PORT`        | `8081`       | Puerto publicado de la aplicación     |
| `CI_ENVIRONMENT`  | `production` | Usa `development` para ver errores    |
| `DB_PASSWORD`     | `apiautos`   | Clave del usuario MySQL `apiautos`    |
| `DB_ROOT_PASSWORD`| `root`       | Clave de root de MySQL                |

Se pueden definir en un archivo `.env` junto a `docker-compose.yml`.

## Cambios respecto a la versión CI3

- Rutas explícitas (`app/Config/Routes.php`) sin `index.php` en la URL; las rutas de vehículos están protegidas por el filtro `auth`.
- Las claves MD5 se convierten a `password_hash()` automáticamente la primera vez que cada usuario inicia sesión.
- Login y cierre de sesión con protección CSRF; el cierre de sesión es por POST.
- Consultas con Query Builder (sin SQL concatenado) y salida escapada con `esc()`.
- Corregido el JOIN de mantenimientos (`md.mantenimiento_id = m.id`), que antes unía por `id`.
- Eliminados `Vehiculo::cargar_vista()` (cargaba cualquier vista por URL) y `Login::getflash()`, que no se usaban.
- El detalle del vehículo se abre en un modal desde el listado; ya no existe la página `/vehiculo/consultar_vehiculo/{id}`.
- Login sin el formulario "Olvidé mi contraseña" (no funcionaba) ni sus scripts; las librerías que solo usaba el login están en `_legacy_ci3/assets_sin_uso/`.
