# Gerenciador de Versões — Assystente Pessoal

Esta pasta contém o manifesto `latest.json` consumido pelo aplicativo **Assystente Pessoal** para verificar se existe uma atualização disponível e apontar para o instalador em `dist/`.

## Endpoint consumido pelo aplicativo

```text
https://raw.githubusercontent.com/arielsardinha/assystente/main/versions/latest.json
```

## Formato do `latest.json`

```json
{
  "schemaVersion": 1,
  "appName": "Assystente Pessoal",
  "version": "1.0.0",
  "buildNumber": 1,
  "releasedAt": "2026-12-26",
  "mandatory": false,
  "releaseNotes": [
    "Descrição clara da novidade."
  ],
  "releasePageUrl": "https://github.com/arielsardinha/assystente",
  "downloadUrl": "https://github.com/arielsardinha/assystente/raw/main/dist/AssystentePessoal-Setup-1.0.0.exe",
  "platforms": {
    "windows": {
      "downloadUrl": "https://github.com/arielsardinha/assystente/raw/main/dist/AssystentePessoal-Setup-1.0.0.exe",
      "fileName": "AssystentePessoal-Setup-1.0.0.exe",
      "sizeBytes": 13363936,
      "sha256": "0257e6ff10b2d9012f9a0aa9a60a8959b5eb468a45c04dae9669484bd648c82e"
    }
  }
}
```

## Publicar uma nova versão

1. Coloque o instalador gerado em `dist\AssystentePessoal-Setup-X.Y.Z.exe`.
2. Rode:
   ```powershell
   powershell -ExecutionPolicy Bypass -File versions\publish_release.ps1 `
     -Version "1.1.0" `
     -Notes @("Descrição das novidades da versão 1.1.0")
   ```
3. Envie para o GitHub:
   ```powershell
   git add dist versions README.md
   git commit -m "release: v1.1.0"
   git push origin main
   ```
