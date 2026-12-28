# ¿El iPhone vale tanta fama? Análisis de reseñas de Amazon

Análisis de opiniones de compradores de iPhone (septiembre 2021 a septiembre 2024) con **Excel, Python, SQL Server y Power BI**.

![Dashboard](dashboardPowerBI.png)

## Datos

Fuente: [Apple iPhone Customer Reviews (Kaggle)](https://www.kaggle.com/datasets/mrmars1010/iphone-customer-reviews-nlp). El archivo original tiene 3062 filas y 11 columnas: título, texto, estrellas, fecha, país, compra verificada, variante, códigos de producto y enlace.

## Conclusiones

1. **En general gusta:** 3,61 estrellas de promedio y 62,8 % de reseñas positivas.
2. **No convence a todos:** 28,7 % son negativas y el 22,5 % da solo 1 estrella.
3. **Por modelo, el iPhone 15 lidera:**

| Modelo | Reseñas | Promedio |
|---|---|---|
| iPhone 15 | 265 | 4,00 |
| iPhone 14 (reacondicionado) | 594 | 3,66 |
| iPhone 13 | 1028 | 3,56 |
| iPhone 14 | 431 | 3,50 |
| iPhone 13 (reacondicionado) | 158 | 3,31 |

4. **El calentamiento es la principal alerta:** el 50,7 % de las reseñas que lo mencionan son negativas.
5. **La satisfacción es estable:** entre 3,46 (2023) y 3,69 (2024).

**Respuesta:** el iPhone cumple para la mayoría, pero la fama no garantiza una buena experiencia.

## Flujo de trabajo

Excel (diagnóstico) → Python (limpieza y análisis) → SQL Server (consultas) → Power BI (dashboard)

## 1. Excel: diagnóstico inicial

**Proceso:** importé el CSV con Power Query (UTF-8, fechas día-mes-año), revisé vacíos, quité 586 duplicados y creé tablas dinámicas.

**Datos originales (3062 filas)**

![Datos originales (3062 filas)](excel_datosOriginales.png)

**Datos sin duplicados (2476 filas)**

![Datos sin duplicados (2476 filas)](excel_datosSinDuplicados.png)

**Reseñas por estrellas**

![Reseñas por estrellas](excel_TDestrellas.png)

**Reseñas por país**

![Reseñas por país](excel_TDpaises.png)

**Reseñas por año**

![Reseñas por año](excel_TDaños.png)

**Compras verificadas**

![Compras verificadas](excel_TDverificadas.png)

**Conclusiones**

- Las opiniones están polarizadas: 49,1 % da 5 estrellas y 22,5 % da 1.
- India y Estados Unidos concentran cerca del 90 % de las reseñas.
- La satisfacción se mantiene estable entre 2021 y 2024.
- Las compras no verificadas califican más bajo (3,07) que las verificadas (3,65).

## 2. Python: limpieza y análisis

**Proceso:** en Google Colab, con pandas, NumPy, Matplotlib y Seaborn, repetí la limpieza, clasifiqué el sentimiento según las estrellas (4-5 positivo, 3 neutral, 1-2 negativo), busqué características en el texto y exporté el CSV limpio. La clasificación se muestra de dos formas equivalentes: con una función y con NumPy.

**Carga sin limpiar**

![Carga sin limpiar](py_filasTotalesSinLimpiar.png)

**Limpieza**

![Limpieza](py_Limpieza.png)

**Clasificación con función**

![Clasificación con función](py_clasificacionEstrellasFuncion.png)

**Clasificación con NumPy**

![Clasificación con NumPy](py_clasificacionEstrellasNumpy.png)

**Cantidad de reseñas por sentimiento**

![Cantidad de reseñas por sentimiento](py_GraficoCantidadReseñas.png)

**Tabla de características**

![Tabla de características](python_tabla_caracteristicas.png)

**Gráfico de características**

![Gráfico de características](python_Graficocaracteristicas.png)

**Exportación del CSV limpio**

![Exportación del CSV limpio](python_exportar_csv.png)

**Conclusiones**

- 1555 reseñas positivas, 710 negativas y 211 neutrales.
- La batería (534) y la cámara (385) son las características más mencionadas.
- El calentamiento es la principal alerta: 2,59 estrellas y 50,7 % de reseñas negativas.

## 3. SQL Server: preguntas de negocio

**Proceso:** importé `iphone_limpio.csv` en SSMS, comprobé la carga, hice consultas con `GROUP BY`, `HAVING` y funciones de ventana, y uní los códigos con sus modelos mediante una tabla y una vista.

Script: [ConsultasApple.sql](ConsultasApple.sql)

**Comprobación de la carga**

![Comprobación de la carga](sql_filasTotales.png)

**Porcentaje por sentimiento**

![Porcentaje por sentimiento](sql_PorcentajeSentimiento.png)

**Satisfacción por país**

![Satisfacción por país](sql_satisfaccionPais.png)

**Evolución por año**

![Evolución por año](sql_evolucionAño.png)

**Ranking de productos**

![Ranking de productos](sql_rankingProductos.png)

**Vista de reseñas con modelo**

![Vista de reseñas con modelo](sql_vistaReseñas.png)

**Reseñas por modelo**

![Reseñas por modelo](sql_reseñasPorModelo.png)

**Conclusiones**

- 62,8 % de reseñas positivas, 28,7 % negativas y 8,5 % neutrales.
- Entre los países con al menos 30 reseñas, Emiratos Árabes lidera (3,91) y Japón es el más bajo (3,31).
- El iPhone 15 es el mejor calificado (4,00) y el iPhone 13 reacondicionado, el más bajo (3,31).
- El ranking por código debe leerse junto al agrupado por modelo, porque la limpieza de duplicados afecta a los códigos del iPhone 13.

## 4. Power BI: dashboard

**Proceso:** conecté Power BI a la vista `vw_resenas`, creé medidas DAX, tarjetas, gráficos y segmentadores por país y modelo.

![Dashboard](dashboardPowerBI.png)

```DAX
Total reseñas = COUNTROWS(vw_resenas)
Promedio estrellas = AVERAGE(vw_resenas[ratingScore])
% Positivas = DIVIDE(CALCULATE([Total reseñas], vw_resenas[sentimiento] = "Positivo"), [Total reseñas])
% Negativas = DIVIDE(CALCULATE([Total reseñas], vw_resenas[sentimiento] = "Negativo"), [Total reseñas])
```

**Conclusión:** el dashboard reúne los resultados (2476 reseñas, 3,61 estrellas, 62,8 % positivas) y permite filtrarlos por país y modelo.

## Archivos

| Archivo | Contenido |
|---|---|
| `iphone.csv` | Datos originales |
| `proyecto_iphone.xlsx` | Diagnóstico en Excel |
| `proyecto_iphone.ipynb` | Notebook de Python |
| `iphone_limpio.csv` | Datos limpios |
| `ConsultasApple.sql` | Consultas SQL |
| `dashboard_iphone.pbix` | Dashboard |

## Limitaciones

- El 66 % de las reseñas viene de India y solo refleja a quienes opinaron en Amazon.
- Los modelos no se venden en los mismos países, así que compararlos tiene sesgo.
- La búsqueda por palabras clave usa inglés y español; una mención en una reseña negativa no prueba que la queja sea sobre esa característica.
- Las reseñas repetidas entre dos códigos del iPhone 13 se conservaron una sola vez.
- Los modelos se identificaron a partir de los códigos, títulos y fichas de tiendas; no vienen en el dataset.
