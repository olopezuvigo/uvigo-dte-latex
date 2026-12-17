# uvigo-dte-latex

[![Build examples](https://github.com/olopez/uvigo-dte-latex/actions/workflows/build.yml/badge.svg)](https://github.com/olopez/uvigo-dte-latex/actions/workflows/build.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

Modelos LaTeX (carta, documento curto e informe longo) do Departamento de Tecnoloxía Electrónica da Universidade de Vigo, baseados no *Manual de identidade corporativa gráfica* da UVigo.
Idiomas: galego (RAG, por defecto), español (RAE) e inglés británico. Motor: **pdfLaTeX**.

> Este proxecto non é un produto oficial da Universidade de Vigo.

## Requisitos
- TeX Live (ou MiKTeX) con `pdflatex`, `latexmk` e `biber`.
- Paquetes: `Baskervaldx`, `newtxmath`, `babel` (`galician`, `spanish`, `british`), `biblatex`, `KOMA-Script` (`scrlttr2`, `scrartcl`, `scrreprt`, `scrlayer-scrpage`), `geometry`, `siunitx`, `csquotes`, `xkeyval`, `hyperref`.

## Estrutura
Todo o código LaTeX concéntrase nun único ficheiro autocontido: **`dte.sty`**.

```text
uvigo-dte-latex/
├── dte.sty          # Paquete único (tipografía, idiomas, cabeceiras, pés e portada)
├── SPEC.md          # Correspondencia co Manual de identidade corporativa gráfica
├── assets/          # Cartafol para o logotipo oficial (non incluído no repositorio)
├── scripts/         # Scripts de descarga do logotipo e compilación en Windows
└── examples/        # 9 exemplos compilables (letter / report-short / report-long en gl, es, en)
```

## Logotipo
O logotipo non se distribúe neste repositorio. Segue [assets/README.md](assets/README.md) para descargalo do sitio oficial ([Identidade corporativa](https://www.uvigo.gal/universidade/comunicacion/identidade-corporativa)):

- Linux / macOS / Git Bash:
  ```sh
  ./scripts/get-logo.sh
  ```
- Windows (PowerShell):
  ```powershell
  ./scripts/get-logo.ps1
  ```

Sen o ficheiro `assets/Logo_uvigo.pdf`, os documentos compilan igualmente cun marcador de posición.

## Compilación dos exemplos
```sh
git clone https://github.com/olopez/uvigo-dte-latex.git
cd uvigo-dte-latex
./scripts/get-logo.sh
```

- **Linux / macOS**:
  ```sh
  make          # compila os 9 exemplos
  make clean    # limpa ficheiros auxiliares
  ```
- **Windows (PowerShell)**:
  ```powershell
  ./scripts/build-all.ps1          # compila os 9 exemplos
  ./scripts/build-all.ps1 -Clean   # limpa ficheiros auxiliares
  ```
  *(Se a política local de PowerShell restrinxe scripts sen sinatura, usa `powershell -ExecutionPolicy Bypass -File .\scripts\build-all.ps1`.)*
- **Un exemplo concreto**:
  ```sh
  cd examples/letter-gl && latexmk -pdf main.tex
  ```

## Uso nos teus documentos
Copia `dte.sty` (e opcionalmente `assets/Logo_uvigo.pdf`) ao cartafol do teu proxecto ou instálao no teu `texmf` local, e escolle a clase de KOMA-Script correspondente:

```latex
% Carta (Folla A4, apartado 3.1.1)
\documentclass[a4paper,fontsize=10.5pt]{scrlttr2}
\usepackage[galego]{dte}

% Documento / informe curto (apartado 3.1.13)
\documentclass[a4paper,fontsize=10.5pt]{scrartcl}
\usepackage[galego]{dte}

% Informe longo con portada e capítulos (apartados 2.3.3 e 3.1.13)
\documentclass[a4paper,fontsize=10.5pt]{scrreprt}
\usepackage[galego]{dte}
```

### Opcións de `\usepackage[...]{dte}`
| Opción | Descrición |
|---|---|
| `galego` | Idioma galego por defecto (RAG, coma decimal, nomes do DTE en galego) |
| `espanol` | Español (RAE, coma decimal, nomes do DTE en español) |
| `english` | Inglés británico (punto decimal, nomes do DTE en inglés) |
| `corporatefont` | Tenta cargar `dte-corporatefont.sty` (p. ex. New Baskerville con licenza); se non existe, usa `Baskervaldx` |
| `nobiblatex` | Non carga `biblatex` nos informes |

### Configuración e macros principais
Podes sobrescribir calquera dato do departamento no preámbulo con `\dtesetup{...}` (chaves: `deptname`, `centre`, `address`, `postcode`, `city`, `country`, `phone`, `email`, `web`, `place`):

```latex
\dtesetup{
  email = {meu.correo@uvigo.gal},
  phone = {986 812 000},
}
```

- **En cartas (`scrlttr2`)**: `\dtereference{...}`, `\dtesubject{...}`, `\dtesignature[espazo]{Nome\\Cargo}`.
- **En informes (`scrartcl` / `scrreprt`)**: `\dtesubtitle{...}` e `\dteshorttitle{...}` (título abreviado para a cabeceira dereita en `scrreprt`).

## ES / EN
- **ES**: plantillas LaTeX (carta, documento corto e informe largo) del Departamento de Tecnología Electrónica (UVigo) unificadas en un único paquete `dte.sty`; ver instrucciones arriba.
- **EN**: LaTeX templates (letter, short document, and long report) for the Electronic Technology Department (UVigo) unified in a single `dte.sty` package; see instructions above.

## Contribucións e historial
Consulta [CONTRIBUTING.md](CONTRIBUTING.md), o [Código de conduta](CODE_OF_CONDUCT.md) e o [CHANGELOG.md](CHANGELOG.md).

## Licenza
Código: MIT (ver [LICENSE](LICENSE)). O logotipo e a identidade corporativa son propiedade da Universidade de Vigo e non están cubertos pola licenza.
