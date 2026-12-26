# 🚀 ARA 4408 · Guia · Ficção científica literária

[![CI](https://github.com/allyxzs/ara4408/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4408/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4408/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4408/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4408/)

## Sobre
Agent local-first e trilíngue para **Ficção científica literária** no papel de **Guia**. Registre momentos e monte a retrospectiva.

- 🚀 Construção de mundo
- 🚀 Glossário tech
- 🚀 Notas de linha do tempo
- 🚀 Acompanhar sequências

## Print
![ARA 4408 screenshot](docs/screenshot.png)

## Demonstração
![ARA 4408 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Ferramenta educativa: não reproduz textos protegidos além de citações breves que você mesmo adicionar.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara4408.cr` with specs in `spec/ara4408_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
