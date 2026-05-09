# Calvín et al. — Cronología de las sepulturas en mampostería del Grupo Arqueológico de Los Millares

Este repositorio contiene el código y los datos necesarios para reproducir los análisis y resultados presentados en el siguiente artículo:

> Calvín Velasco, M. E., Rodríguez Rellán, C., Mederos Martín, A., Haro Navarro, M., Peña Romo, V., Molina González, F., & Cámara Serrano, J. A. (en revisión). *Aproximación a la cronología de las sepulturas en mampostería del Grupo Arqueológico de Los Millares (Almería): un análisis de su variabilidad a partir del estudio estadístico de las dataciones disponibles* Trabajos de Prehistoria.

## Descripción

Código para reproducir los resultados presentados en el artículo, tanto el análisis estadístico desarrollado en R como los modelos bayesianos elaborados en OxCal a partir de las dataciones radiocarbónicas disponibles.

## Estructura del repositorio

```
Calvin_et_al_TP/
├── Calvin_et_al_TP.Rproj   # Proyecto de R (fija el directorio de trabajo)
├── R/
│   └── Script_R.r          # Script principal en R
├── data/
│   └── dataciones.csv      # Dataciones radiocarbónicas (input)
├── oxcal/
│   └── *.oxcal             # modelos bayesianos OxCal
├── output/                 # Gráficos generados por el script de R
├── README.md
├── LICENSE                 # Licencia del código (MIT)
└── LICENSE-data.md         # Licencia de los datos y figuras (CC-BY 4.0)
```

## Requisitos

**Software**

- R (≥ 4.0, recomendable la versión estable más reciente)
- RStudio o Visual Studio Code con la extensión de R
- [OxCal 4.4](https://c14.arch.ox.ac.uk/oxcal.html) (versión local o web)

**Curva de calibración**

Todos los modelos OxCal utilizan la curva [IntCal20](http://intcal.org/curves/intcal20.14c) (Reimer et al., 2020).

**Paquetes de R**

El script utiliza los paquetes `rcarbon`, `readr` y `here`. Para instalarlos desde una sesión limpia:

```r
install.packages(c("rcarbon", "readr", "here"))
```

## Cómo reproducir el análisis

1. Descarga o clona este repositorio en tu equipo.
2. Abre el archivo `Calvin_et_al_TP.Rproj`. Esto fija automáticamente la carpeta del proyecto como directorio de trabajo, de manera que las rutas relativas funcionen en cualquier ordenador.
3. Abre `R/Script_R.r` y ejecútalo de principio a fin. Las figuras generadas se guardan automáticamente en la carpeta `output/`.
4. Para los modelos bayesianos, abre cada archivo `.oxcal` de la carpeta `oxcal/` con OxCal 4.4 y ejecútalo individualmente. Asegúrate de tener seleccionada la curva de calibración IntCal20.

## Cita

Si utilizas este código o los datos derivados, por favor cita tanto el artículo (referencia indicada arriba) como este repositorio. Tras la publicación en GitHub y el archivado en Zenodo, el repositorio dispondrá de un DOI permanente que aparecerá en esta sección.

## Autoría

- María Eugenia Calvín Velasco — [ORCID 0000-0002-0339-5023](https://orcid.org/0000-0002-0339-5023)
- Carlos Rodríguez Rellán
- Alfredo Mederos Martín
- Martín Haro Navarro
- Victoria Peña Romo
- Fernando Molina González
- Juan Antonio Cámara Serrano

Departamento de Prehistoria y Arqueología, Universidad de Granada.

## Licencia

- **Código** (scripts de R y modelos OxCal): [MIT License](LICENSE).
- **Datos, figuras y demás contenido no-código**: [Creative Commons Attribution 4.0 International (CC-BY 4.0)](LICENSE-data.md).

## Estado

Artículo en revisión. 