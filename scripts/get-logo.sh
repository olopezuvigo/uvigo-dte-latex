#!/usr/bin/env sh
set -e
URL="https://www.uvigo.gal/sites/uvigo.gal/files/contents/paragraph-file/2019-11/Logotipo_negro_Universidade_de_Vigo.pdf"
mkdir -p assets
curl -fL "$URL" -o assets/Logo_uvigo.pdf
echo "Logotipo gardado en assets/Logo_uvigo.pdf"
