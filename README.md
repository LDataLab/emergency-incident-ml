# Emergency Incident ML

## Objetivo del proyecto

Analizar los incidentes de emergencia reportados en la Ciudad de México y preparar los datos para modelos de machine learning. El análisis parte de una base DuckDB con dos capas:

- `raw.emergencias`: datos crudos del CSV, todas las columnas como texto.
- `clean.emergencias`: datos tipados y limpios (fechas, coordenadas y texto sin espacios sobrantes).

## Estructura del proyecto

```
├── pipelines/      Scripts shell para descargar datos y construir la base
├── sql/            Transformaciones SQL: raw y clean
├── data/
│   ├── raw/        CSV descargado (emergencias.csv)
│   └── db/         Base DuckDB (emergencias.duckdb)
├── notebooks/      Análisis exploratorio (nb02_analisis_grafico.ipynb)
├── src/            Código reutilizable
└── docs/           Documentación adicional
```

## Requisitos

- [uv](https://docs.astral.sh/uv/) para manejar Python y dependencias (Python 3.14, definido en `.python-version`).
- CLI de [DuckDB](https://duckdb.org/docs/installation/) disponible en el `PATH`. El script de construcción lo usa directamente.
- `direnv` (opcional, recomendado) para cargar el ambiente al entrar al proyecto.

## Configuración del ambiente

1. Instala las dependencias:

   ```
   uv sync
   ```

2. Define la variable `DB` en `.envrc` con la ruta de la base (por ejemplo `data/db/emergencias.duckdb`). El archivo también activa el ambiente virtual. Carga el ambiente con `direnv allow` o con `source .envrc`.

## Cómo correr el proyecto

Ejecuta los pasos en este orden desde la raíz del proyecto:

1. Descarga el CSV en `data/raw/emergencias.csv`:

   ```
   bash pipelines/t01_download_data.sh
   ```

2. Construye la base DuckDB (crea los esquemas `raw` y `clean`):

   ```
   bash pipelines/t02_build_db.sh
   ```

3. Abre el análisis gráfico:

   ```
   uv run jupyter lab notebooks/nb02_analisis_grafico.ipynb
   ```

## Funcionamiento de uv

Para agregar paquetes a uv:

```
uv add paquete
```

Para agregar paquetes en grupos:

```
uv add --group nombre_del_grupo paquete
```

Para actualizar un grupo:

```
uv sync --groups nombre_del_grupo
```

Para actualizar todos los grupos:

```
uv sync --all-groups
```
