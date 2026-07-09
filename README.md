# Reproducible Analysis

## Overview

The project is built around **R Markdown** for transparent reporting and uses **Git/GitHub** for version control and collaboration.
It contains the building blocks for a reproducible projects, including:
- a clear project structure
- scripted analyses
- dynamic reporting
- version control best practices

---

## Reproducibility Principles

This project follows a few strict rules:

- No manual steps in Excel or external tools
- All analyses are scripted in R
- All results are generated from raw data
- Reports are dynamically created using R Markdown
- Version control tracks all changes

If you can’t reproduce it by running the code → it doesn’t exist.

---

## 📁 Project Structure

```
├── data/
│   ├── raw/            # original, immutable data
│   ├── processed/      # cleaned datasets used for analysis
│
├── R/
│   ├── functions.R     # reusable helper functions
│
├── reports/
│   ├── analysis.Rmd    # main reproducible report
│   ├── output/         # rendered HTML/PDF reports
│
├── figures/            # generated plots
├── .gitignore
├── README.md
├── renv.lock           # package versions (optional but recommended)
```

---

## 🚀 Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/kvongruenigen/reproducible_r_project_template.git
cd reproducible_r_project_template
```

### 2. Open in RStudio

Open the `.Rproj` file (recommended) or set working directory manually.

### 3. Install dependencies

```r
install.packages("renv")
renv::restore()
```

*(If `renv` is not used: install required packages manually.)*

### 4. Run the analysis

Render the main report:

```r
rmarkdown::render("reports/analysis.Rmd")
```

This will:

- load data
- clean data
- run analyses
- generate figures
- produce a final report

---

## Reporting with R Markdown

All results are generated via:

- `reports/analysis.Rmd`

This document combines:

- text (methods, interpretation)
- code (data + models)
- output (tables, figures)

This ensures results and documentation are always in sync.

---

## Data Workflow

1. Raw data stored in `data/raw/` (never modified)
2. Processed data saved to `data/processed/`
3. Analysis scripts use only processed data

---

## Version Control (Git)

Typical workflow:

```bash
git add .
git commit -m "Add mixed model for AMS outcome"
```

Good commit messages:

- ✅ "Fix missing values in BP dataset"
- ❌ "stuff", "update", "fix"

---

## Remote Repository (GitHub)

The GitHub repo serves as:

- backup
- collaboration hub
- version history

Main branches:

- `main` → stable results
- `dev` → active development

```
git pull # get latest changes
git push # share your changes
```

---

## ⚠️ Notes

- Do **not** edit files in `data/raw/`
- Always rerun the full pipeline after changes
- Keep scripts modular (no copy-paste chaos)

---

# README template

# Project Title

## Objective

Describe the project.

## Data

Data sources.

## Reproducibility

Restore packages:

```r
renv::restore()
```

