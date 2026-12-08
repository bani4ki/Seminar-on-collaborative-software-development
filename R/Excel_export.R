#' Export DEGS to Excel
#' 
#' This function saves the table of differentially expressed genes as an Excel file
#' 
#' @param degs The top table from IdentifyDEGs()
#' @param file Name of the Excel file to create
#' @return The file path
#' @export
#' @examples
#' \dontrun{
#' export_degs(res$top, "DEG_table.xlsx")}
export_degs<- function(degs, file="DEG_table.xlsx"){
  dir.create("results", showWarnings = FALSE)
  path<- file.path("results", file)
  openxlsx::write.xlsx(degs,path)
}
