#!/usr/bin/env bash
set -e

mkdir -p data/raw

curl -fL --retry 3 \
    "https://raw.githubusercontent.com/ElenaVillano/databases/refs/heads/main/db_falsas_alarmas.csv"\
    -o data/raw/emergencias.csv

