# Como contribuír

Agradecemos calquera achega para mellorar estes modelos LaTeX.

## Antes de empezar
- Revisa os *issues* abertos antes de realizar cambios grandes e abre un novo para discutir a proposta.
- Asegúrate de seguir os criterios visuais recollidos en [SPEC.md](SPEC.md) e no *Manual de identidade corporativa gráfica* da Universidade de Vigo.

## Probas locais
Antes de enviar un *pull request*, comproba que os 9 exemplos compilan sen erros:

- **Linux / macOS**: `make` (e `make clean` ao rematar).
- **Windows (PowerShell)**: `./scripts/build-all.ps1` (ou `powershell -ExecutionPolicy Bypass -File .\scripts\build-all.ps1` se a política local restrinxe scripts sen sinatura).

## Normas do repositorio
- **Non subas** o logotipo oficial (`assets/Logo_uvigo.pdf`) nin fontes comerciais (*New Baskerville*, *Campus*).
- **Non subas** ficheiros auxiliares nin PDFs compilados (`examples/**/main.pdf`).
- Mantén os textos en galego acordes á normativa vixente da Real Academia Galega (RAG).
- A túa participación réxese polo [Código de conduta](CODE_OF_CONDUCT.md).
