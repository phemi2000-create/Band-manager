# Mi Banda — Music Band Manager

Aplicación web estática para administrar el repertorio, los ensayos y los eventos de la banda.
Todo el código (HTML, CSS y JavaScript) vive en un solo archivo: `index.html`. No hay dependencias de compilación ni base de datos: los datos se guardan en el navegador (`localStorage`) y se pueden exportar/importar como JSON.

## Estado actual

- **69 canciones** con letra, acordes, tonalidad, género, estado, favoritas y transposición.
- Listas de canciones, eventos, integrantes, tareas, asistencia y notas.
- Afinador de referencia, metrónomo, círculo de quintas, buscador global y modo presentación.
- Código QR para compartir la app, roles (Admin / Director / Músico) y tema claro/oscuro.
- Los datos actualizados están incrustados en `demoData()` dentro de `index.html` y también en `mi_banda_cancionero-14.json`.

La versión anterior (<https://phemi2000-create.github.io/Band-manayer/>) tenía 53 canciones. Este repositorio publica la versión actualizada en <https://phemi2000-create.github.io/Band-manager/>.

## Cómo abrirla

Podés abrir `index.html` con doble clic. Para un entorno más parecido al de producción, usá el servidor local incluido:

```powershell
.\servir.ps1
```

Y entrá a <http://localhost:8000>.

Al abrirla aparece la pantalla de PIN. El PIN de la banda es `1234`.

## Archivos

| Archivo | Función |
|---|---|
| `index.html` | Aplicación completa: diseño, lógica y datos incrustados. |
| `mi_banda_cancionero-14.json` | Export de respaldo generado el 2026-12-03 (69 canciones + eventos, integrantes, tareas, listas y calendario). |
| `servir.ps1` | Servidor local opcional en `http://localhost:8000`. |
| `README.md` | Esta documentación. |

## Actualizar los datos del grupo

1. En la app, tocá **⬇️ Exportar** para descargar un JSON con los datos actuales.
2. Reemplazá `mi_banda_cancionero-14.json` por ese archivo.
3. Para que quien abra la app por primera vez vea los datos nuevos, hay que volver a incrustar el JSON en `demoData()` dentro de `index.html` y actualizar `SEED_VERSION`.

En los celulares que ya usan la app, el botón **🔄 Actualizar con la versión del grupo** agrega el contenido nuevo sin borrar lo que cada persona ya tenga.

## Publicar en GitHub Pages

1. Subir esta carpeta a un repositorio de GitHub.
2. En **Settings → Pages**, elegir `Deploy from a branch` → `main` → `/ (root)`.
3. La app quedará en `https://<usuario>.github.io/<repositorio>/`.
   - Ojo: si se publica en una subcarpeta, el botón de WhatsApp/QR usa `location.href`, así que funciona sin cambios.
4. Recordar actualizar el enlace del QR si cambia el dominio.

## Notas

- Los datos son locales por dispositivo. Para pasarlos de un celular a otro se usa **Exportar** / **Importar**.
- El PIN se guarda como hash SHA-256 en el código, no en texto plano.
- La app usa fuentes de Google Fonts y la librería `qrcodejs` desde CDN; para funcionalidad offline habría que alojarlas localmente.
