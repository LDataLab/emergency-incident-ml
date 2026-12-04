# Emergency Incident ML

Proyecto de machine learning sobre los incidentes de emergencia reportados en la Ciudad de México entre diciembre de 2021 y febrero de 2024. El flujo descarga los datos, los carga en DuckDB, los limpia, prepara una tabla para modelado y los analiza en notebooks. Los resultados se presentan en una presentación de Quarto.



[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/LDataLab/emergency-incident-ml)

[![Presentación del taller](https://img.shields.io/badge/Presentación_del_taller-2563EB?style=for-the-badge&logo=quarto&logoColor=white)](https://ldatalab.github.io/emergency-incident-ml/)


## Contenido del repositorio

```
.
├── pipelines/                 # Automatización de procesos
│   ├── t01_download_data.sh   # Descarga de datos
│   └── t02_build_db.sh        # Construcción de la base
│
├── sql/                       # Ingeniería de datos (DuckDB)
│   ├── t01_raw.sql            # Carga de datos originales
│   ├── t02_clean.sql          # Limpieza y transformación
│   └── t03_modelado.sql       # Datos para modelado
│
├── data/                      # Datos generados (no versionados)
│   ├── raw/                   # Archivos originales (CSV)
│   └── db/                    # Base de datos DuckDB
│
├── src/                       # Código Python reutilizable
│   └── emer_ml/
│       └── db/                # Consultas y acceso a datos
│
├── notebooks/                 # Análisis y experimentación
│   ├── nb01_perfilado_variables.ipynb
│   ├── nb02_analisis_grafico.ipynb
│   ├── nb03_aprendizaje_supervisado_cv.ipynb
│   └── nb04_aprendizaje_supervisado_temporal.ipynb
│
├── docs/                      # Documentación del proyecto
│   ├── imgs/                  # Recursos gráficos
│   └── reporte.qmd            # Reporte exploratorio
│
├── index.qmd                  # Presentación del taller
├── _quarto.yml                # Configuración del sitio web
│
├── Dockerfile                 # Entorno de ejecución (JupyterLab)
├── docker-compose.yml         # Orquestación de servicios
├── pyproject.toml             # Configuración y dependencias
├── uv.lock                    # Versiones exactas de dependencias
│
└── .github/
    └── workflows/
        └── pages.yml          # Publicación en GitHub Pages
```

## Requisitos

- [uv](https://docs.astral.sh/uv/) para manejar Python y dependencias. El proyecto requiere Python 3.12 o superior; localmente `.python-version` fija 3.14.
- CLI de [DuckDB](https://duckdb.org/docs/installation/) en el `PATH`. El script `t02_build_db.sh` la usa directamente.
- [Quarto](https://quarto.org/docs/get-started/) para renderizar la presentación.
- [direnv](https://direnv.net/) (opcional, recomendado) para cargar el ambiente al entrar a la carpeta.
- [Docker](https://docs.docker.com/get-docker/) (opcional) si prefieres correr todo en un contenedor.

## Implementación paso a paso

Ejecuta los pasos en este orden desde la raíz del proyecto.

### 1. Preparar el ambiente

Instala las dependencias. Esto crea `.venv/` a partir de `uv.lock`:

```
uv sync
```

Define la variable `DB` en `.envrc` con la ruta de la base, por ejemplo `export DB=data/db/emergencias.duckdb`. Ese archivo también activa el ambiente virtual. Cárgalo con `direnv allow` o con `source .envrc`.

### 2. Descargar los datos

```
bash pipelines/t01_download_data.sh
```

Guarda el CSV en `data/raw/emergencias.csv`.

### 3. Construir la base DuckDB

```
bash pipelines/t02_build_db.sh
```

El script requiere `DB` definida y ejecuta tres archivos SQL en orden:

| Archivo | Esquema.tabla | Qué hace |
|---|---|---|
| `sql/t01_raw.sql` | `raw.emergencias` | Carga el CSV con todas las columnas como texto. |
| `sql/t02_clean.sql` | `clean.emergencias` | Tipa las columnas (fechas, por ejemplo) y quita espacios sobrantes. |
| `sql/t03_modelado.sql` | `modelado.emergencias` | Conserva solo los predictores disponibles al momento de reportar la emergencia. Excluye variables que se conocen al cierre para evitar *data leakage*. |

### 4. Analizar y modelar en notebooks

Abre JupyterLab desde el ambiente del proyecto:

```
uv run jupyter lab
```

Los notebooks consultan la base mediante la variable `DB`, así que deben correrse después del paso 3. Son de trabajo local: no se renderizan ni se publican en el sitio. Recórrelos en este orden:

1. `nb01_perfilado_variables.ipynb`: perfilado de variables.
2. `nb02_analisis_grafico.ipynb`: análisis gráfico.
3. `nb03_aprendizaje_supervisado_cv.ipynb`: validación cruzada y *data leakage*.
4. `nb04_aprendizaje_supervisado_temporal.ipynb`: aprendizaje supervisado con validación temporal.

### 5. Renderizar la presentación

```
quarto render
```

El resultado queda en `_site/`. El sitio contiene únicamente la presentación (`_site/index.html`). Para verla mientras editas, usa `quarto preview`.

Al hacer push a `main`, el workflow `.github/workflows/pages.yml` renderiza el sitio y lo publica en GitHub Pages.

## Alternativa: Docker

El contenedor instala las dependencias con `uv sync --locked` e incluye DuckDB CLI y JupyterLab:

```
docker compose up --build
```

Luego abre `http://127.0.0.1:8888`. El directorio del proyecto se monta en `/app`, así que los datos y la base que generes en los pasos 2 y 3 también estarán disponibles dentro del contenedor.

## Pipeline

![](docs/imgs/infra.svg)

## Dependencias con uv

Agregar un paquete:

```
uv add paquete
```

Agregar un paquete a un grupo:

```
uv add --group nombre_del_grupo paquete
```

Actualizar un grupo:

```
uv sync --groups nombre_del_grupo
```

Actualizar todos los grupos:

```
uv sync --all-groups
```


Este material fue adaptado para **La Escuela de Machine Learning - Honduras**: 

[https://machine-learning-honduras.org/](https://machine-learning-honduras.org/)
