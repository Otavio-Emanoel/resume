# Resume — Otavio Emanoel de Lima Porto

Repositório pessoal para versionamento dos meus currículos em **LaTeX (`.tex`)** e suas versões compiladas em **PDF**, organizados por idioma e foco de stack.

## Estrutura do repositório

```text
.
├── resume-pt/          # Currículos em Português (.tex)
│   ├── curriculo.tex   # Versão geral
│   ├── go/             # Foco em Go
│   ├── java/           # Foco em Java
│   └── js/             # Foco em JavaScript / TypeScript
├── resume-en/          # Currículos em Inglês (.tex)
│   ├── go/
│   ├── java/
│   └── js/
└── pdf/                # PDFs compilados espelhando a estrutura acima
    ├── resume-pt/
    └── resume-en/
```

## Como compilar

### Usando Tectonic (recomendado)

O [Tectonic](https://tectonic-typesetting.github.io/) baixa os pacotes LaTeX necessários automaticamente na primeira execução:

```bash
tectonic resume-pt/curriculo.tex --outdir pdf/resume-pt
```

### Usando `pdflatex` (TeX Live)

```bash
pdflatex -output-directory=pdf/resume-pt resume-pt/curriculo.tex
```
