# StreamPlay — Semana 1 del Avance Final

## Pregunta de negocio

¿Qué contenidos de StreamPlay acumulan más reproducciones completadas por tipo de dispositivo y cuál es la duración promedio de esas reproducciones?

La unidad de análisis es una reproducción completada. Un registro de reproducción aporta el identificador, la fecha y el tiempo reproducido. Oracle aporta los usuarios y dispositivos registrados, y el catálogo de MongoDB aporta el contenido y sus atributos. Los cruces se validarán con los identificadores de la fuente de eventos.

## Arquitectura híbrida

```mermaid
flowchart LR
    O["Oracle local: usuarios, dispositivos, contenidos y licencias"] --> I
    M["MongoDB local: catálogo y reseñas"] --> I
    E["Eventos completados: exportación pendiente"] -.-> I
    I["Amazon RDS PostgreSQL: ingesta y control_ingesta"] --> L["Perfilado y limpieza"]
    L --> R["Rechazados"]
    L --> T["Tabla de etapa"]
    T --> C["REPRODUCCIONES_CURADA"]
```

Las fuentes se exportarán sin modificarlas. La instancia de RDS se verificará con cifrado de almacenamiento, acceso desde las IP autorizadas del equipo y alerta de presupuesto.

## E1 — Fuentes y estrategia de ingesta

| Fuente | Datos disponibles | Estrategia y marca de agua |
| --- | --- | --- |
| Oracle — `TABLA_USUARIOS` y `TABLA_DISPOSITIVOS` | Los scripts definen los dispositivos y permiten exportar su usuario con `DEREF(d.ref_usuario).id_usuario`. | Full por clave de origen. Exportar `id_usuario`, `id_dispositivo` y `tipo_dispositivo` según corresponda. Sin marca de agua. |
| Oracle — contenidos, licencias y suscripciones | La guía los identifica como fuentes transaccionales. Falta confirmar sus atributos con la exportación del esquema real. | Full por clave de origen. Sin marca de agua. |
| MongoDB — `catalogo_contenido` | 3 filas. Llave `_id`, título, tipo, categoría, año, activo e `id_licencia_oracle`. | Full por `_id`. Verificar el cruce de `id_licencia_oracle` con Oracle cuando llegue el CSV. |
| MongoDB — `resenas_usuarios` | 6 filas. Llave `_id`, `id_contenido`, alias, calificación, comentario y `fecha`. | Full inicial e incremental por `(fecha, _id)`. Se adopta como supuesto que `fecha` se actualiza al editar una reseña y que avanza con cada cambio. `_id` desempata fechas iguales y sirve para actualizar la fila existente. Validar el supuesto editando una reseña en el origen y comprobando que la siguiente carga actualiza su fila. |
| Eventos de reproducción | Falta una exportación con identificador, fecha, usuario, contenido, dispositivo y duración reproducida. | Si el origen confirmado es Redis Streams, usar el ID del stream como marca de agua y comparar numéricamente sus componentes de tiempo y secuencia. |

La carga incremental leerá del origen los registros posteriores a la marca y los escribirá por clave única. Se guardará la última marca procesada en `control_ingesta` después de una carga exitosa. La segunda ejecución sin cambios debe registrar cero filas extraídas y conservar el mismo conteo del destino.

### Perfilado comprobado en los CSV

- **Catálogo:** 3 filas, sin `_id` duplicados y sin campos generales vacíos. Los campos de `ficha.*` varían según el tipo de contenido. Los vacíos de esos campos se admiten cuando el atributo no aplica.
- **Reseñas:** 6 filas, sin `_id` duplicados ni campos vacíos. Las 6 referencias de `id_contenido` existen en el catálogo. Las calificaciones observadas van de 3 a 5 y las fechas tienen formato ISO 8601 en UTC.
- **Oracle:** el ZIP incluye el trigger `TRG_VALIDA_LIMITE_DISPOSITIVOS`. La sección por fila registra los usuarios afectados y `AFTER STATEMENT` valida el límite de dispositivos. El otro SQL contiene `PKG_GESTION_SUSCRIPCIONES` con `suscribir` y `activar_dispositivo`. El script de verificación todavía llama a `limite_dispositivos`, la función que el docente señaló como innecesaria. La exportación analítica utilizará consultas de lectura sobre las tablas.

## E2 — Transformación y reconciliación

La tabla `REPRODUCCIONES_CURADA` tendrá `id_reproduccion` como clave primaria y las columnas obligatorias `fecha`, `id_usuario`, `id_contenido`, `id_dispositivo` y `duracion_min`. Para responder por tipo de dispositivo, la consulta agrupará por `tipo_dispositivo` obtenido de Oracle o incorporado como atributo del destino.

Durante la limpieza se normalizará el tipo de evento y se convertirán las fechas y la duración a tipos consistentes. Se validará que el dispositivo pertenezca al usuario y que el contenido exista. La longitud de una película o episodio en el catálogo representa la duración del contenido. El cálculo de consumo requiere el tiempo reproducido que informe el evento.

Se guardará un motivo por fila rechazada, aplicando este orden: evento no completado o sin tipo, duplicado de una reproducción ya identificada, campo obligatorio ausente, formato inválido o duración no positiva, y referencia inexistente o dispositivo de otro usuario. Se mantendrá un identificador de fila de origen en los rechazos para poder rastrear incluso los duplicados.

**Prueba de aceptación:** filas de reproducción recibidas = filas curadas + filas rechazadas, para el mismo lote o corte. Los conteos de catálogo, reseñas y tablas de referencia se reportarán por separado en E1.

## Evidencia de ejecución pendiente

| Verificación | Estado |
| --- | --- |
| Conteos de origen de MongoDB | Verificados en los CSV: 3 contenidos y 6 reseñas. |
| Conteos de origen de Oracle y conteos de destino en RDS | Pendientes de exportación y ejecución. |
| Repetición de la incremental con cero filas extraídas | Pendiente de comprobar que editar una reseña actualiza su `fecha`, que la incremental actualiza la fila por `_id` y que repetirla sin cambios extrae cero filas. |
| Curada, rechazados y reconciliación | Pendientes de obtener los eventos reales y ejecutar la transformación. |
