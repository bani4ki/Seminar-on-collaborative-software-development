#' Gene Ontology Enrichment analysis
#' 
#' Used to find biological processes that are over represented among a list of genes
#' 
#' @param genes Gene symbols to test from the DEGs 
#' @param universe Uses all gene symbols that were tested (Background)
#' @return An enrichResult object with the enriched GO terms
#' @export
#' @examples
#' \dontrun{
#' run_go(res$top$symbol, universe = res$all$symbol)}
run_go<-function(genes, universe){
  if (!is.character(genes)) stop("genes must be gene names as text")
  clusterProfiler::enrichGO(gene = genes, universe = universe,
                            OrgDb = org.Hs.eg.db::org.Hs.eg.db,
                            keyType = "SYMBOL", ont = "BP")
}


