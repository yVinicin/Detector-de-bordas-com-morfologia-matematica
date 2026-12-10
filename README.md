# 🍃 Detector de Bordas com Morfologia Matemática

> Trabalho PID 2026 — Parte 01: análise de folhas em imagens BMP usando apenas algoritmos próprios de morfologia matemática e o seguidor de fronteiras de Moore.

![Badge Language](https://img.shields.io/badge/Language-C%2B%2B17-00599C?logo=cplusplus&logoColor=white)
![Badge Topic](https://img.shields.io/badge/Topic-Processamento%20de%20Imagens-orange)
![Badge Platform](https://img.shields.io/badge/Platform-Windows-0078D6?logo=windows&logoColor=white)
![Badge Academic](https://img.shields.io/badge/Type-Academic%20Project-blue)

## 📖 Sobre o Projeto

Software em **C++** desenvolvido para a disciplina de **Processamento de Imagens Digitais (PID)**, que realiza a análise de folhas em imagens BMP utilizando **somente algoritmos próprios** de morfologia matemática (sem bibliotecas de visão computacional) e o **seguidor de fronteiras de Moore**, conforme descrito em Gonzalez & Woods, *Processamento Digital de Imagens*, 4ª ed., p. 814–816.

O programa abre as imagens, binariza, aplica operações morfológicas, extrai componentes conectados e contornos, e assinala a fronteira detectada em vermelho. As saídas (BMPs anotadas e CSV) são gravadas na pasta `resultados/`.

## 📂 Estrutura do Projeto

```bash
Trabalho 02/
├── images/                              # BMPs de entrada
├── resultados/                          # Saídas (BMPs anotadas, CSV)
├── src/
│   ├── morfologia_matematica.cpp        # Código-fonte
│   ├── morfologia_matematica.exe        # Gerado após compilar
│   └── compilar.bat
├── compilar.bat                         # Gera o .exe em src\
└── README.md                            # Esta documentação
```

## 🛠️ Compilação

**Pré-requisito:** compilador `g++` (MinGW) com suporte a C++17, no Windows.

Na raiz do `Trabalho 02` (ou em `src\`):

```bat
compilar.bat
```

Ou manualmente:

```bat
g++ -O2 -std=c++17 src\morfologia_matematica.cpp -o src\morfologia_matematica.exe -lcomdlg32 -lgdi32
```

> O `.exe` fica em **`src\`**. As saídas continuam em **`Trabalho 02\resultados\`** (raiz do projeto), e não em `src\resultados\`.

## 🚀 Como Executar

A partir da raiz do `Trabalho 02`:

```bat
cd /d "…\Trabalho 02"
compilar.bat
src\morfologia_matematica.exe
```

**Exemplos de uso:**

```bat
:: Processa uma única imagem
src\morfologia_matematica.exe images\IMG_20230504_090748.bmp

:: Processa sem pausar ao final
src\morfologia_matematica.exe --no-pause images\IMG_20230504_090748.bmp

:: Processa todas as imagens de uma pasta
src\morfologia_matematica.exe --batch images
```

**Flags disponíveis:**

| Flag | Descrição |
|---|---|
| `--batch` | Processa todas as imagens BMP de uma pasta |
| `--no-pause` | Não pausa a execução ao final do processamento |

## 🧩 Funções Principais

Nomes das funções seguem o vocabulário dos PDFs da disciplina:

| Etapa (PDF) | Função |
|---|---|
| Abrir/salvar BMP | `carregarBmp24` / `salvarBmp24` |
| Imagem binária | `paraCinza` / `imagemBinaria` |
| Elemento estruturante 3×3 | `ElementoEstruturante::tresPorTres` |
| Erosão / dilatação / abertura / fechamento | `erosao` / `dilatacao` / `abertura` / `fechamento` |
| Extração de componentes conectados | `extracaoComponenteConectado` / `extracaoComponentesConectados` |
| Extração de contornos ($\beta(A)$) | `extracaoDeContornos` |
| Seguidor de fronteiras (Moore) | `seguidorDeFronteiras` |
| Assinalar fronteira em vermelho | `assinalarFronteiraVermelha` |

## 📚 Referência

* GONZALEZ, R. C.; WOODS, R. E. **Processamento Digital de Imagens**. 4ª ed., p. 814–816.
