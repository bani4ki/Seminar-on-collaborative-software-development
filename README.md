# Seminar
Seminar on collaborative software development - Julia Hoffmann and Yana Atanasova
## Authors
Julia Hoffmann and Yana Atanasova   
## Description
This R package provides tools for RNA seq dataset analysis and visual representation. It provides functions to:
- Import and filter an E-MTAB RNA seq dataset (`ImportFilter()`)
- Perform differential expression analysis (`IdentifyDEGs()`) with selectable parameters
- Convert gene ID's to an ENTREZ format (`convert_ids()`) 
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
```
Alternatively, clone the repository and navigate to the directory:   
```bash
git clone git@github.com:bani4ki/Seminar-on-collaborative-software-development.git
```
Install the package in R:
```r
devtools::install("path/to/Seminar-on-collaborative-software-development")
```
```   
### Dependencies
- R version: R ... or later (developed and tested on R 4.5.1) 
  Check R version:   
  ```
    R --version
    ```   
    
    And if needed, update via .   
  
- Libraries:       
  - Installation:   
    ```
   
    ```   
## Usage
      



 --help      
[supplementary materials](./classify/supplementary_materials) folder.
 
### Output 

---   

## Documentation
[supplementary materials](./classify/supplementary_materials).
## Testing
