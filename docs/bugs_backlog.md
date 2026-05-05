## Backlog de bugs

| ID | Título | Pasos para reproducir | Prioridad | Estado | Prueba asociada |
|---|---|---|---|---|---|
| BUG-01 | Tarea sin conexión no muestra estado "Pendiente" visualmente | 1. Usar menú QA: "ausencia de conexión" 2. Crear tarea 3. Verificar si aparece indicador visual de estado pendiente | P1 | Abierto | QA-01 |
| BUG-02 | Sincronización manual no recupera tareas después de error de conexión | 1. Ejecutar QA-01: crear tarea sin conexión 2. Usar menú QA: "Sincronizar pendientes" 3. Observar que la tarea sigue sin sincronizar | P1 | Abierto | QA-02 |
| BUG-03 | Error del servicio remoto no muestra mensaje específico al usuario | 1. Usar menú QA: "error del servicio remoto" 2. Crear tarea 3. El Snackbar dice "Error simulado registrado en logs" en lugar de describir el error real | P2 | Abierto | QA-03 |
| BUG-04 | Tarea con campos vacíos se crea localmente sin validación previa | 1. Usar menú QA: "datos inválidos (validación backend)" 2. Observar que se crea tarea con título y descripción vacíos | P2 | Abierto | QA-04 |
| BUG-05 | Tarea con datos inválidos no se marca como "Pendiente" tras error | 1. Usar menú QA: "datos inválidos" 2. Ver que la tarea desaparece en lugar de quedar como pendiente de corrección | P2 | Abierto | QA-05 |
| BUG-06 | Textos extremadamente largos generan overflow | 1. Usar menú QA: "textos demasiado largos" 2. Observar que la tarjeta se deforma o el texto se sale del contenedor | P2 | Abierto | QA-06 |
| BUG-07 | Snackbar no persiste suficientemente en pantalla durante errores de red | 1. Crear múltiples tareas sin conexión 2. El Snackbar desaparece antes de que el usuario lo lea | P3 | Pendiente | QA-01, QA-02 |
| BUG-08 | Logs de error no incluyen detalles suficientes para debugging | 1. Provocar error de conexión o servicio 2. Revisar `flutter run` output | P3 | Pendiente | QA-01, QA-03 |