#' First step - Converting gene symbols to Entrez IDs
#' 
#' It is necessary since the dataset uses gene symbols and KEGG analysis needs Entrez IDs
#' 
#' @param symbols Gene names to convert
#' @return A table of gene names and their Entrez IDs
#' @export 
#' @examples 
#' \dontrun{
#' convert_ids(c("A1BG","A1CF"))}
convert_ids<- function(symbols) {
  if (!is.character(symbols)) stop("Symbols must be gene names as text") #to ensure input is gene names, otherwise setting a clear error message
  clusterProfiler::bitr(symbols, fromType= "SYMBOL", toType = "ENTREZID", OrgDb = org.Hs.eg.db::org.Hs.eg.db)
  }