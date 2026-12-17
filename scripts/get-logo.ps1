$ErrorActionPreference = 'Stop'
$Url = "https://www.uvigo.gal/sites/uvigo.gal/files/contents/paragraph-file/2019-11/Logotipo_negro_Universidade_de_Vigo.pdf"
New-Item -ItemType Directory -Force -Path assets | Out-Null
Invoke-WebRequest -Uri $Url -OutFile assets/Logo_uvigo.pdf
Write-Host "Logotipo gardado en assets/Logo_uvigo.pdf"
