# Biosphere 2 Research Reports Collection

Консолидированная коллекция научных отчётов, связанных с экспериментами и анализами в Biosphere 2. Включает 5 отчётов за период 2020-2025 годов.

## Структура проекта

```
├── biosphere2_master.tex          # Главный документ (все отчёты)
├── out/                           # Выходная директория для PDF
│   └── biosphere2_master.pdf      # Скомпилированный главный документ
├── Reports/                       # Исходные отчёты
│   ├── 2020/
│   │   ├── TroySepulvedaSolway/  # Ocean Heat Exchange
│   │   └── SalayOgrenLiu/        # Soil Thermodynamic Balance
│   └── 2025/
│       ├── DierdorffPoonawala/   # ENSO Variability
│       ├── LachMolina/           # CO₂ Emissions in Rainforest
│       └── NagireddyBhakta/      # CO₂ Uptake by Basalt
└── Sources/                       # Оригинальные PDF источники
```

## Компиляция

### Использование Makefile (рекомендуется)

```bash
# Скомпилировать главный документ
make

# Скомпилировать все отдельные отчёты
make individual

# Скомпилировать конкретный отчёт
make enso2025        # ENSO Variability
make basalt2025      # CO₂ Uptake by Basalt
make rainforest2025  # CO₂ Rainforest
make ocean2020       # Ocean Heat Exchange
make soil2020        # Soil Thermodynamic Balance

# Очистить временные файлы
make clean

# Показать все доступные команды
make help
```

### Ручная компиляция

```bash
# Главный документ (вывод в out/)
pdflatex -output-directory=out biosphere2_master.tex
pdflatex -output-directory=out biosphere2_master.tex

# Отдельный отчёт
cd Reports/2025/NagireddyBhakta
pdflatex standalone.tex
```

## Выходные файлы

**Важно:** Все PDF компилируются в директорию `out/` чтобы избежать дубликатов.

- Главный документ: `out/biosphere2_master.pdf` (74 страницы)
- Отдельные отчёты: `Reports/YEAR/NAME/standalone.pdf`

## Отчёты в коллекции

### 2020 год

1. **Optimization of Heat Exchange in Biosphere-2 Ocean**
   - Авторы: Lyra Troy, Sasha Sepulveda, Carl Solway
   - Дата: May 12, 2020

2. **Optimization of Thermodynamic Balance Control in LEO**
   - Авторы: Eli Salay, Joe Ogren, Parker Liu
   - Дата: May 2020

### 2025 год

3. **ENSO Variability in Reanalysis Products**
   - Авторы: Ruthie Marie Dierdorff, Kay Poonawala
   - Курс: MATH 485
   - Дата: May 12, 2025

4. **Modeling CO₂ Emissions in Tropical Rainforest Biome**
   - Авторы: Mekenzie Ireland Lach, Andrea Molina
   - Курс: MATH 485
   - Дата: May 12, 2025

5. **Modeling CO₂ Uptake by Basalt**
   - Авторы: Balaaji Nagireddy, AJ Bhakta
   - Курс: MATH 485/585
   - Дата: May 11, 2025

## Конфигурация

### .latexmkrc

Проект настроен на компиляцию в директорию `out/`:

```perl
$out_dir = 'out';
$pdf_mode = 1;
```

### .gitignore

Временные файлы LaTeX и директория `out/` исключены из Git.

## IDE Support

Проект совместим с:
- **PyCharm/IntelliJ** с TeXiFy плагином
- **VS Code** с LaTeX Workshop
- **Любой текстовый редактор** + командная строка

## Требования

- LaTeX distribution (TeX Live, MikTeX)
- pdflatex
- Стандартные пакеты: graphicx, amsmath, hyperref, geometry, float

## Примечания

- Все компиляции должны выполняться из корневой директории проекта
- Изображения находятся в `Reports/YEAR/NAME/images/`
- После изменения структуры запустите компиляцию дважды для обновления ссылок
