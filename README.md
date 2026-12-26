# Assystente Pessoal — Distribuição e Gerenciador de Versões

Repositório oficial de distribuição de instaladores e controle de versões do **Assystente Pessoal** (`v1.0.0`).

## Download da versão atual (1.0.0)

- **Windows (x64):** [AssystentePessoal-Setup-1.0.0.exe](https://github.com/arielsardinha/assystente/raw/main/dist/AssystentePessoal-Setup-1.0.0.exe)
- **Versão atual:** `1.0.0` (build `1`)
- **Data de lançamento:** `2026-12-26`
- **SHA-256:** `0257e6ff10b2d9012f9a0aa9a60a8959b5eb468a45c04dae9669484bd648c82e`

### Novidades da versão 1.0.0
- Versão inicial do Assystente Pessoal com IA local e na nuvem.
- Suporte a contextos pessoais, voz offline e avatar 3D flutuante.

---

## Estrutura do repositório

```text
assystente/
├── dist/
│   └── AssystentePessoal-Setup-1.0.0.exe   # Instalador oficial para Windows
├── versions/
│   ├── latest.json                         # Manifesto consumido automaticamente pelo app
│   ├── publish_release.ps1                 # Script para registrar novas versões no manifesto
│   └── README.md                           # Documentação detalhada do gerenciador de versões
└── README.md
```

## Como o aplicativo detecta atualizações

O aplicativo **Assystente Pessoal** consulta automaticamente o manifesto publicado neste repositório:

```text
https://raw.githubusercontent.com/arielsardinha/assystente/main/versions/latest.json
```

Quando uma versão mais recente é publicada em `versions/latest.json`, o usuário recebe o aviso diretamente no aplicativo e pode escolher entre **Baixar e atualizar** (com validação de integridade SHA-256) ou **Baixar pelo navegador**.

## Como publicar uma nova versão neste repositório

1. Copie o novo instalador compilado para `dist\AssystentePessoal-Setup-X.Y.Z.exe`.
2. Execute o script do gerenciador de versões:
   ```powershell
   powershell -ExecutionPolicy Bypass -File versions\publish_release.ps1 `
     -Version "1.1.0" `
     -Notes @("Melhorias de desempenho", "Correções de estabilidade")
   ```
3. Faça `git add .`, `git commit -m "release: v1.1.0"` e `git push origin main`.
