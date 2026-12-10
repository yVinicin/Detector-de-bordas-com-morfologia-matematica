# Trabalho PID 2026 — Parte 01 (Morfologia Matemática)

Software em **C++** para análise de folhas em imagens BMP usando apenas algoritmos próprios de morfologia matemática e o seguidor de fronteiras de Moore (Gonzalez \& Woods, 4ª ed., p. 814–816).

## Layout

```
Trabalho 02/
  images/                              # BMPs de entrada
  resultados/                          # saídas (BMP anotadas, CSV)
  src/
    morfologia\_matematica.cpp          # código-fonte
    morfologia\_matematica.exe          # após compilar
    compilar.bat
  compilar.bat                         # gera o .exe em src\\
  README.md
```

## Compilar

Na raiz do Trabalho 02 (ou em `src\\`):

```bat
compilar.bat
```

Ou:

```bat
g++ -O2 -std=c++17 src\\morfologia\_matematica.cpp -o src\\morfologia\_matematica.exe -lcomdlg32 -lgdi32
```

O `.exe` fica em **`src\\`**. As saídas continuam em **`Trabalho 02\\resultados\\`** (raiz do projeto), não em `src\\resultados\\`.

## Executar

A partir da raiz do Trabalho 02:

```bat
cd /d "…\\Trabalho 02"
compilar.bat
src\\morfologia\_matematica.exe
```

```bat
src\\morfologia\_matematica.exe images\\IMG\_20230504\_090748.bmp
src\\morfologia\_matematica.exe --no-pause images\\IMG\_20230504\_090748.bmp
src\\morfologia\_matematica.exe --batch images
```

Flags: `--batch`, `--no-pause`.

## Funções principais (vocabulário dos PDFs)

|Etapa (PDF)|Função|
|-|-|
|Abrir/salvar BMP|`carregarBmp24` / `salvarBmp24`|
|Imagem binária|`paraCinza` / `imagemBinaria`|
|Elemento estruturante 3×3|`ElementoEstruturante::tresPorTres`|
|Erosão / dilatação / abertura / fechamento|`erosao` / `dilatacao` / `abertura` / `fechamento`|
|Extração de componentes conectados|`extracaoComponenteConectado` / `extracaoComponentesConectados`|
|Extração de contornos (\\beta(A))|`extracaoDeContornos`|
|Seguidor de fronteiras (Moore)|`seguidorDeFronteiras`|
|Assinalar fronteira em vermelho|`assinalarFronteiraVermelha`|



