## Matriz de pruebas

| ID | Categoría | Escenario | Pasos | Resultado esperado | Estado | Evidencia / Observación |
|---|---|---|---|---|---|---|
| QA-01 | Red | Crear tarea sin conexión | 1. Desconectar internet o simular con menú QA: "ausencia de conexión" 2. Presionar botón "+" para crear tarea 3. Rellenar formulario (título y descripción) 4. Guardar | La tarea se crea **localmente** pero queda con estado **"Pendiente de sincronización"** (no se sincroniza con Firebase) | Pendiente | |
| QA-02 | Red | Sincronización manual posterior | 1. Ejecutar QA-01 2. Conectar internet 3. Presionar "Sincronizar pendientes" | La tarea se sincroniza exitosamente y cambia a estado **"Sincronizada"** | Pendiente | |
| QA-03 | Servicio | Error remoto en creación | 1. Presionar menú QA: "error del servicio remoto" 2. Presionar "+" y crear una tarea | La tarea se crea **localmente** pero falla en sincronización con **StateError** | Pendiente | |
| QA-04 | Validación | Crear con campos vacíos | 1. Presionar menú QA: "datos inválidos" 2. Observar | Se intenta crear tarea con **título y descripción vacíos** | Pendiente | |
| QA-05 | Validación | Estado pendiente | Ejecutar QA-04 | La tarea queda con estado **"Pendiente de sincronización"** (no se elimina) | Pendiente | |
| QA-06 | UI Extrema | Crear tarea con textos largos | Presionar menú QA: "textos demasiado largos" | Se crea tarea con **título y descripción extremadamente largos** | Pendiente | |