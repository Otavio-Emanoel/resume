# Resume — Otavio Emanoel de Lima Porto

Repositório pessoal para versionamento dos meus currículos em **LaTeX (`.tex`)** e suas versões compiladas em **PDF** (A4, 1 página), organizados por idioma e foco de atuação.

## Variantes disponíveis

| Idioma | Foco | Fonte LaTeX | PDF compilado |
| :--- | :--- | :--- | :--- |
| EN | General (Backend-leaning Full-Stack) | `resume-en/resume.tex` | `pdf/resume-en/Otavio_Porto_Resume_General.pdf` |
| EN | Backend (Go, Node.js, Distributed Systems) | `resume-en/backend/resume.tex` | `pdf/resume-en/backend/Otavio_Porto_Resume_Backend.pdf` |
| EN | Full-Stack (TypeScript, Node.js, React, Next.js) | `resume-en/fullstack/resume.tex` | `pdf/resume-en/fullstack/Otavio_Porto_Resume_FullStack.pdf` |
| EN | Mobile & Full-Stack (React Native, Expo, Node.js) | `resume-en/mobile/resume.tex` | `pdf/resume-en/mobile/Otavio_Porto_Resume_Mobile.pdf` |
| PT-BR | Geral (Engenheiro de Software / Full-Stack) | `resume-pt/curriculo.tex` | `pdf/resume-pt/Otavio_Porto_Curriculo_Geral.pdf` |
| PT-BR | Back-end (Go, Node.js, Java, APIs) | `resume-pt/backend/curriculo.tex` | `pdf/resume-pt/backend/Otavio_Porto_Curriculo_Backend.pdf` |
| PT-BR | Full-Stack (TypeScript, Node.js, React, Next.js) | `resume-pt/fullstack/curriculo.tex` | `pdf/resume-pt/fullstack/Otavio_Porto_Curriculo_FullStack.pdf` |
| PT-BR | Júnior / Estágio (otimizado para ATS / Gupy) | `resume-pt/estagio-jr/curriculo.tex` | `pdf/resume-pt/estagio-jr/Otavio_Porto_Curriculo_Estagio_Jr.pdf` |

## Estrutura do repositório

```text
.
├── Makefile
├── master_profile.md
├── resume-en/
│   ├── resume.tex
│   ├── backend/resume.tex
│   ├── fullstack/resume.tex
│   └── mobile/resume.tex
├── resume-pt/
│   ├── curriculo.tex
│   ├── backend/curriculo.tex
│   ├── fullstack/curriculo.tex
│   └── estagio-jr/curriculo.tex
└── pdf/
    ├── resume-en/
    └── resume-pt/
```

## Como compilar e validar

### Usando `Makefile` + [Tectonic](https://tectonic-typesetting.github.io/) (recomendado)

```bash
# Compilar todos os 8 currículos em PDF
make

# Compilar e validar que todos têm exatamente 1 página A4
make check

# Remover arquivos auxiliares temporários, se houver
make clean
```

### Compilar um arquivo específico

```bash
tectonic resume-pt/backend/curriculo.tex --outdir pdf/resume-pt/backend
```
