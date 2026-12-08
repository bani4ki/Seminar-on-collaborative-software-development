# Seminar
R package for differential expression analysis of RNA-seq data, developed for Seminar on collaborative software development, 2026.
## Authors
Julia Hoffmann (b24julho@student.his.se) and Yana Atanasova (a24yanat@student.his.se)  
## Description
This R package provides tools for RNA-seq dataset analysis and visual representation. It provides functions to:
- Import and filter an E-MTAB RNA-seq dataset (`ImportFilter()`)
- Import sample data for an RNA-seq dataset (`ImportCountData()`)
- Identify differentially expressed genes (`IdentifyDEGs()`) with adjustable logFC and FDR thresholds
- Convert gene IDs to an Entrez format (`convert_ids()`) 
- Perform over-representation analysis (KEGG - `run_kegg()` and GO - `run_go()`)
- Visualize ORA via two different plots (`plot_enrichment()`) and export them
- Export DEGs into an Excel table (`export_degs()`)

---   

## Installation
This package has dependencies on Bioconductor packages. The easiest way to install it is via BiocManager:
```r
if (!requireNamespace("BiocManager", quietly = TRUE))
    install.packages("BiocManager")

BiocManager::install("bani4ki/Seminar-on-collaborative-software-development")
#Load the package into workspace
library("Seminar")
```
Alternatively, clone the repository by either:   
```bash
git clone git@github.com:bani4ki/Seminar-on-collaborative-software-development.git #If SSH keys are set up for GitHub
```
Or:
```
git clone https://github.com/bani4ki/Seminar-on-collaborative-software-development.git #Alternative
```
And install the package from the local folder in R:
```r
devtools::install("path/to/Seminar-on-collaborative-software-development")
```

### Dependencies
- R version: R 4.5.0 or later (developed and tested on R 4.5.1)   
  Check R version:   
    ```bash
    R --version #bash
    ```   
    ```r
    R.version.string #R
    ```
    And if needed, install the latest version from CRAN or with a helper package and version manager.    
- Bioconductor 3.22 or later    
  Install/update Bioconductor:
  ```r
  if (!require("BiocManager", quietly = TRUE))
    install.packages("BiocManager")
  BiocManager::install()
  ```
- Packages (All dependencies are installed automatically upon installing the Seminar package):
  - clusterProfiler
  - edgeR
  - enrichplot
  - ggplot2
  - limma
  - openxlsx
  - org.Hs.eg.db

---

## Usage   
To see an example usage of the package, check the [user manual](path_to_user_man).
To get help using the package, type in the R console:      
```r
help(package = "Seminar")
```
To get instructions on how to use the different functions, type "?" before the name of the function:
```r
?IdentifyDEGs 
```

---

## Documentation
A description of the package can be found in the [DESCRIPTION](./DESCRIPTION) file and documentation of the functions in the [man](./man/) folder. Alternatively, function documentation can be found in-line as roxygen comments within the [R](./R/) files.

## Testing
The package was developed and tested on the E-MTAB-2523 dataset (colorectal carcinoma
and normal tissue samples, partially paired).