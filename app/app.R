# Bioinformatics Data Dashboard
# Author: Pranshu Jivnani
# Date: April 2026

library(shiny)
library(shinydashboard)
library(plotly)
library(DT)
library(ggplot2)
library(dplyr)

# ============================================
# DATA
# ============================================

# Gene expression data
gene_data <- data.frame(
  Gene = c("BRCA1","BRCA2","TP53","HER2","EGFR","MKI67","ESR1","VEGFA","MYC","PTEN"),
  Tumor_Mean = c(5.5, 4.8, 6.1, 13.2, 10.8, 11.2, 6.3, 12.1, 11.8, 5.2),
  Normal_Mean = c(8.2, 7.9, 8.4, 6.1, 5.9, 5.8, 8.1, 6.2, 6.0, 8.3),
  Log2FC = c(-2.7, -3.1, -2.3, 7.1, 4.9, 5.4, -1.8, 5.9, 5.8, -3.1),
  PValue = c(0.001, 0.002, 0.003, 0.0001, 0.0002, 0.0001, 0.01, 0.0001, 0.0001, 0.001)
)

# GC content data
gc_data <- data.frame(
  Sequence = c("BRCA1_Human","BRCA1_Mouse","BRCA1_Zebrafish",
               "BRCA2_Human","BRCA2_Mouse","BRCA2_Zebrafish"),
  GC_Content = c(41.77, 46.30, 59.80, 36.18, 42.46, 38.68),
  Length_bp = c(7088, 6648, 1475, 11954, 10940, 923),
  Species = c("Human","Mouse","Zebrafish","Human","Mouse","Zebrafish")
)

# Proteomics data
prot_data <- data.frame(
  Protein = c("VEGFA","HER2","MYC","EGFR","MKI67","MMP9","EPCAM","CD44","BRCA1","PTEN"),
  Fold_Change = c(5.98, 4.97, 5.63, 4.79, 4.72, 4.79, 4.38, 4.67, -2.50, -2.80),
  PValue = c(1.1e-16, 3.9e-15, 4.1e-15, 8.2e-14, 5.1e-13, 8.8e-13, 5.0e-10, 1.5e-11, 0.002, 0.003),
  Direction = c(rep("Upregulated", 8), rep("Downregulated", 2))
)

# ============================================
# UI
# ============================================

ui <- dashboardPage(
  skin = "blue",
  
  dashboardHeader(title = "Bioinformatics Dashboard"),
  
  dashboardSidebar(
    sidebarMenu(
      menuItem("Overview", tabName = "overview", icon = icon("home")),
      menuItem("Gene Expression", tabName = "gene_expression", icon = icon("dna")),
      menuItem("Sequence Analysis", tabName = "sequence", icon = icon("chart-bar")),
      menuItem("Proteomics", tabName = "proteomics", icon = icon("flask")),
      menuItem("Data Tables", tabName = "tables", icon = icon("table"))
    )
  ),
  
  dashboardBody(
    tabItems(
      
      # --- Overview Tab ---
      tabItem(tabName = "overview",
              fluidRow(
                valueBox(10, "Genes Analysed", icon = icon("dna"), color = "blue"),
                valueBox(6, "BRCA Sequences", icon = icon("chart-line"), color = "green"),
                valueBox(200, "Proteins Tested", icon = icon("flask"), color = "purple")
              ),
              fluidRow(
                box(title = "Project Overview", width = 12, status = "primary",
                    h4("Integrative Bioinformatics Analysis — Breast Cancer"),
                    p("This dashboard summarises three interconnected bioinformatics projects:"),
                    tags$ul(
                      tags$li(strong("RNA-seq Analysis:"), " Differential gene expression using DESeq2 on TCGA-BRCA data"),
                      tags$li(strong("Sequence Conservation:"), " BRCA1/2 conservation across Human, Mouse and Zebrafish"),
                      tags$li(strong("Proteomics:"), " Protein biomarker discovery using mass spectrometry data")
                    ),
                    p(strong("Author:"), " Pranshu Jivnani | MSc Bioinformatics, Teesside University")
                )
              )
      ),
      
      # --- Gene Expression Tab ---
      tabItem(tabName = "gene_expression",
              fluidRow(
                box(title = "Gene Expression Controls", width = 3, status = "primary",
                    selectInput("gene_plot_type", "Plot Type:",
                                choices = c("Bar Chart", "Scatter Plot")),
                    sliderInput("pval_threshold", "P-value Threshold:",
                                min = 0.001, max = 0.05, value = 0.05, step = 0.001)
                ),
                box(title = "Differential Gene Expression", width = 9, status = "primary",
                    plotlyOutput("gene_plot", height = "400px")
                )
              ),
              fluidRow(
                box(title = "Volcano Plot", width = 12, status = "info",
                    plotlyOutput("volcano_plot", height = "400px")
                )
              )
      ),
      
      # --- Sequence Analysis Tab ---
      tabItem(tabName = "sequence",
              fluidRow(
                box(title = "Species Filter", width = 3, status = "primary",
                    checkboxGroupInput("species_filter", "Select Species:",
                                       choices = c("Human", "Mouse", "Zebrafish"),
                                       selected = c("Human", "Mouse", "Zebrafish"))
                ),
                box(title = "GC Content Comparison", width = 9, status = "primary",
                    plotlyOutput("gc_plot", height = "350px")
                )
              ),
              fluidRow(
                box(title = "Sequence Length Comparison", width = 12, status = "info",
                    plotlyOutput("length_plot", height = "350px")
                )
              )
      ),
      
      # --- Proteomics Tab ---
      tabItem(tabName = "proteomics",
              fluidRow(
                box(title = "Direction Filter", width = 3, status = "primary",
                    checkboxGroupInput("direction_filter", "Show:",
                                       choices = c("Upregulated", "Downregulated"),
                                       selected = c("Upregulated", "Downregulated"))
                ),
                box(title = "Top Biomarker Candidates", width = 9, status = "primary",
                    plotlyOutput("prot_plot", height = "400px")
                )
              )
      ),
      
      # --- Data Tables Tab ---
      tabItem(tabName = "tables",
              fluidRow(
                box(title = "Gene Expression Data", width = 12, status = "primary",
                    DTOutput("gene_table")
                )
              ),
              fluidRow(
                box(title = "Proteomics Results", width = 12, status = "info",
                    DTOutput("prot_table")
                )
              )
      )
    )
  )
)

# ============================================
# SERVER
# ============================================

server <- function(input, output) {
  
  # Gene expression plot
  output$gene_plot <- renderPlotly({
    filtered <- gene_data[gene_data$PValue <= input$pval_threshold, ]
    
    if(input$gene_plot_type == "Bar Chart") {
      plot_ly(filtered, x = ~Gene, y = ~Log2FC, type = "bar",
              color = ~ifelse(Log2FC > 0, "Upregulated", "Downregulated"),
              colors = c("Upregulated" = "#E74C3C", "Downregulated" = "#3498DB")) %>%
        layout(title = "Log2 Fold Change by Gene",
               xaxis = list(title = "Gene"),
               yaxis = list(title = "Log2 Fold Change"))
    } else {
      plot_ly(filtered, x = ~Normal_Mean, y = ~Tumor_Mean, 
              text = ~Gene, type = "scatter", mode = "markers+text",
              marker = list(size = 12, color = "#E74C3C"),
              textposition = "top center") %>%
        layout(title = "Tumour vs Normal Expression",
               xaxis = list(title = "Normal Mean Expression"),
               yaxis = list(title = "Tumour Mean Expression"))
    }
  })
  
  # Volcano plot
  output$volcano_plot <- renderPlotly({
    gene_data$neglog10p <- -log10(gene_data$PValue)
    plot_ly(gene_data, x = ~Log2FC, y = ~neglog10p,
            text = ~Gene, type = "scatter", mode = "markers+text",
            color = ~ifelse(Log2FC > 0, "Upregulated", "Downregulated"),
            colors = c("Upregulated" = "#E74C3C", "Downregulated" = "#3498DB"),
            marker = list(size = 10),
            textposition = "top center") %>%
      layout(title = "Volcano Plot — Gene Expression",
             xaxis = list(title = "Log2 Fold Change"),
             yaxis = list(title = "-log10(P-Value)"))
  })
  
  # GC content plot
  output$gc_plot <- renderPlotly({
    filtered <- gc_data[gc_data$Species %in% input$species_filter, ]
    plot_ly(filtered, x = ~Sequence, y = ~GC_Content, type = "bar",
            color = ~Species,
            colors = c("Human" = "#3498DB", "Mouse" = "#2ECC71", "Zebrafish" = "#E67E22")) %>%
      layout(title = "GC Content Across Species",
             xaxis = list(title = "Sequence", tickangle = 45),
             yaxis = list(title = "GC Content (%)"),
             shapes = list(list(type = "line", y0 = 50, y1 = 50,
                                x0 = 0, x1 = 1, xref = "paper",
                                line = list(color = "red", dash = "dash"))))
  })
  
  # Sequence length plot
  output$length_plot <- renderPlotly({
    filtered <- gc_data[gc_data$Species %in% input$species_filter, ]
    plot_ly(filtered, x = ~Sequence, y = ~Length_bp, type = "bar",
            color = ~Species,
            colors = c("Human" = "#3498DB", "Mouse" = "#2ECC71", "Zebrafish" = "#E67E22")) %>%
      layout(title = "Sequence Length Comparison",
             xaxis = list(title = "Sequence", tickangle = 45),
             yaxis = list(title = "Length (bp)"))
  })
  
  # Proteomics plot
  output$prot_plot <- renderPlotly({
    filtered <- prot_data[prot_data$Direction %in% input$direction_filter, ]
    plot_ly(filtered, x = ~Fold_Change, y = ~reorder(Protein, Fold_Change),
            type = "bar", orientation = "h",
            color = ~Direction,
            colors = c("Upregulated" = "#E74C3C", "Downregulated" = "#3498DB")) %>%
      layout(title = "Top Biomarker Candidates",
             xaxis = list(title = "Fold Change"),
             yaxis = list(title = "Protein"))
  })
  
  # Data tables
  output$gene_table <- renderDT({
    datatable(gene_data, options = list(pageLength = 10))
  })
  
  output$prot_table <- renderDT({
    datatable(prot_data, options = list(pageLength = 10))
  })
}

# ============================================
# RUN APP
# ============================================

shinyApp(ui = ui, server = server)
