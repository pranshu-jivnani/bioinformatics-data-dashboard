# Bioinformatics Data Dashboard

![R](https://img.shields.io/badge/R-4.x-276DC3?style=flat&logo=r)
![Shiny](https://img.shields.io/badge/Shiny-Dashboard-blue)
![License](https://img.shields.io/badge/License-MIT-green)
![Status](https://img.shields.io/badge/Status-Complete-brightgreen)

## 📌 Project Overview

An interactive R Shiny dashboard integrating results from three bioinformatics analyses RNA-seq gene expression, BRCA sequence conservation, and proteomics biomarker discovery. Built to communicate complex bioinformatics results in an accessible, interactive format.

---

## 🎯 Dashboard Features

- **Overview Tab** — Project summary with key metrics
- **Gene Expression Tab** — Interactive bar chart and volcano plot with p-value filter
- **Sequence Analysis Tab** — GC content and sequence length comparison with species filter
- **Proteomics Tab** — Top biomarker candidates with direction filter
- **Data Tables Tab** — Searchable and sortable data tables

---

## 🛠️ Tools & Libraries

| Tool | Purpose |
|---|---|
| R Shiny | Interactive web application |
| shinydashboard | Dashboard layout |
| plotly | Interactive visualisations |
| DT | Interactive data tables |
| ggplot2 | Data visualisation |

---

## 🚀 How to Run

1. Clone this repository:
```r
git clone https://github.com/pranshu-jivnani/bioinformatics-data-dashboard.git
```

2. Install required packages:
```r
install.packages(c("shiny", "shinydashboard", "plotly", "DT", "ggplot2", "dplyr"))
```

3. Run the app:
```r
shiny::runApp("app/app.R")
```

---

## 🔗 Related Projects

👉 [Breast Cancer RNA-seq Analysis (R)](https://github.com/pranshu-jivnani/breast-cancer-rnaseq-tcga)
👉 [BRCA Sequence Conservation (Python)](https://github.com/pranshu-jivnani/brca-sequence-conservation-python)
👉 [NGS Variant Calling Pipeline (Linux)](https://github.com/pranshu-jivnani/ngs-variant-calling-pipeline)
👉 [Proteomics Biomarker Discovery (Python)](https://github.com/pranshu-jivnani/proteomics-biomarker-discovery)

---

## 👤 Author

**Pranshu Jivnani**
MSc Bioinformatics — Teesside University, Middlesbrough, UK
📧 connect.pranshu19@gmail.com
🔗 [LinkedIn](https://www.linkedin.com/in/pranshu-jivnani)

---

## 📄 License

This project is licensed under the MIT License.
