# Índice de evidencias del reporte final

Revisión documental del 15 de diciembre de 2026. Base 5b0a720ef99bcfa5d3c1a7c37bf99a05d155622f. La fecha del registro Linux procede del inicio UTC de la prueba. La fecha de la sesión Windows no se infiere del nombre de una imagen.

| Fase | Soporte | Qué permite comprobar |
|---|---|---|
| F1 | [Arquitectura](ARQUITECTURA.md) y propuesta de equipo | Diseño y costo histórico. No equivale a factura. |
| F2 | [Muestras originales](evidencias/carga.json.gz) y [resumen](evidencias/resumen.txt) | 11 814 lecturas, 100 resoluciones y 197 sondeos. Gráfica por minuto en figura 2. |
| F3 | [Registro nativo](evidencias/laboratorio.txt) y [SQL](../infra/check.sql) | Particiones 7/15, réplica asíncrona, reinicio y hashes iguales. Las 2/0 filas son de otra sesión. |
| F4 | [Balanceo](../tests/balance.py) y registro nativo | Distribución 10/10 y 20/0 de la figura 3. [HPA](../infra/k8s/hpa.yaml) documenta configuración. |
| F5 | [Permisos](../services/init.py), [redes](../compose.yaml) y [políticas](../infra/k8s/network.yaml) | Diseño y resultados de permisos de API en Linux. El operador comunicó las pruebas SQL, aislamiento, HTTPS y exclusión de secretos en Windows. |
| F6 | [Captura de Chromium](evidencias/reporte-final/movil.png) y [prueba](../tests/web.py) | Figura 4. Folio ES-7EE092427D83, Linux, 390 × 1103 píxeles. Copia binaria del original movil.png, sin retoques. |
| F7 | [Guía](EJECUCION_F3_F5_F7_WINDOWS.md), [script](../scripts/validar-laboratorio.ps1) y [manifiestos](../infra/k8s/) | Procedimiento y configuración de p5. El operador comunicó seis Deployments, nueve Services, PVC, Job y salud. Las métricas de cuatro destinos corresponden a Compose. |

Las figuras 1 y 5 son diagramas técnicos del diseño, no capturas. La única captura de la rama es la vista móvil. Las imágenes WebP de la sesión no pudieron inspeccionarse. Se excluyeron del PDF y de los anexos para evitar publicar contenido confidencial o atribuir una imagen a un entorno incorrecto. El [reporte previo](Reporte.pdf) y la [bitácora original](../bitacora/implementacion.md) permanecen disponibles.

## Comprobación independiente

Desde la raíz, ejecuta **python tests/audit.py docs/evidencias/carga.json.gz**. Para la gráfica, selecciona op=get y ok=true, agrupa por la parte entera de offset/60 y toma el rango superior de 0.95 por el número de aciertos en cada grupo. Los diez valores en ms son 25.56, 26.52, 20.72, 23.93, 23.56, 24.9, 24.65, 30.65, 29.97, 26.18.

### Fuentes consultables

- [Convocatoria y rúbrica de ESCOM](https://drive.google.com/file/d/1opdtZ1OERtummh9OQcRwmfAEksvAeT6T/view)
- [Proyecto original del equipo](https://github.com/erickvladd/SD/tree/main/proytecto)
- [Código de la revisión analizada](https://github.com/zxeus-gif/mesa-ayuda-sistemas-distribuidos/tree/5b0a720ef99bcfa5d3c1a7c37bf99a05d155622f)
- [PostgreSQL 16, particiones](https://www.postgresql.org/docs/16/ddl-partitioning.html) y [replicación](https://www.postgresql.org/docs/16/warm-standby.html)
- [Kubernetes, HPA](https://kubernetes.io/docs/concepts/workloads/autoscaling/horizontal-pod-autoscale/) y [volúmenes persistentes](https://kubernetes.io/docs/concepts/storage/persistent-volumes/)
- [Prometheus, histogramas](https://prometheus.io/docs/practices/histograms/)
- [Caddy, reverse_proxy](https://caddyserver.com/docs/caddyfile/directives/reverse_proxy)
