# Plan maestro: plugin `workflow` + refactor integral de API REST (compatible con Codex)

## Objetivo

Usar el workflow del plugin de manera estricta para dirigir todo el refactor de la API REST, con decisiones trazables, specs verificables y gates de calidad.

## Estado de instalación en este entorno

- Intento de instalación del plugin vía `skill-installer`: bloqueado por red (`Tunnel connection failed: 403 Forbidden`).
- Intento de acceso a GitHub/Google Drive: bloqueado por red (`CONNECT tunnel failed, response 403`).
- Dejé un script de bootstrap para ejecutar en un entorno con salida real a internet:
  - `scripts/bootstrap_workflow_and_api.sh`

## Compatibilidad Claude Workflow -> Codex (sin salirnos del workflow)

Regla base: **cada acción en Codex debe mapearse a una etapa explícita del workflow**.

1. **Intake**
   - Entrada: problema de negocio + dolor actual + restricciones.
   - Salida: hipótesis priorizadas y criterios de éxito.
2. **Specs**
   - Entrada: baseline técnico + contratos actuales.
   - Salida: specs aprobadas por dominio (arquitectura, API, datos, seguridad, observabilidad, testing, delivery).
3. **Execution**
   - Entrada: specs aprobadas + backlog priorizado.
   - Salida: lotes de refactor pequeños, medibles y reversibles.
4. **Validation**
   - Entrada: cambios implementados.
   - Salida: evidencia (tests, métricas, contrato, performance).
5. **Review/Decision**
   - Entrada: evidencia y riesgos residuales.
   - Salida: go/no-go, rollback plan, ADR actualizado.

## Flujo operativo obligatorio

1. No codificar sin spec aprobada.
2. No mergear sin evidencia de contrato + regresión + seguridad.
3. No desplegar sin estrategia de rollback ya probada.
4. No tocar todo de golpe: siempre por módulos de bajo acoplamiento.

## Plan de refactor por fases

### Fase 0 — Bootstrap

- Ejecutar `scripts/bootstrap_workflow_and_api.sh`.
- Reiniciar Codex para cargar skill nuevo.
- Importar API a `third_party/rest-api-src`.

### Fase 1 — Baseline

- Inventario de endpoints, middlewares, modelos, dependencias, colas/jobs.
- Export OpenAPI actual.
- Medir p50/p95, errores, coverage, vulnerabilidades.

### Fase 2 — Specs "best in class"

Se crean primero en `docs/specs/` usando plantillas.

- `00-architecture.md`
- `01-api-contract.md`
- `02-data-evolution.md`
- `03-security.md`
- `04-observability.md`
- `05-testing-strategy.md`
- `06-delivery-rollout.md`

### Fase 3 — Ejecución incremental

- Seleccionar módulo #1 por alto impacto / bajo acoplamiento.
- Para cada módulo:
  1. tests de caracterización,
  2. refactor interno sin romper contrato,
  3. comparación antes/después,
  4. despliegue progresivo.

### Fase 4 — Cierre

- ADR final por decisión crítica.
- Deuda técnica remanente priorizada.
- Plan de deprecación de legado.

## Decisiones que debemos cuestionar (antes de arrancar)

1. ¿Refactor total en paralelo o por dominio/vertical?
2. ¿Se congela feature development durante 2–4 semanas?
3. ¿Compatibilidad backward obligatoria al 100% o versionado `/v2`?
4. ¿Qué se optimiza primero: latencia, estabilidad, costo o velocidad?
5. ¿Cuál es el SLA mínimo aceptable por endpoint crítico?

## Preguntas que necesito respondas para continuar

1. ¿Quieres que el plugin/workflow gobierne también PR templates y checklists de release?
2. ¿Qué stack exacto tiene la API (framework, versión, DB, colas)?
3. ¿Cuál es el módulo más crítico de negocio hoy?
4. ¿Tienen entorno de staging con datos realistas?
5. ¿Qué riesgo de breaking change es tolerable (alto/medio/bajo)?
