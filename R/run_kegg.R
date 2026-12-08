#' KEGG enrichment analysis
#' 
#' Finds KEGG pathways that are over represented among a list of genes
#' Gene symbols are converted to Entrez Ids first because KEGG requires them
#' 
#' @param genes Genes to test - the differentially expressed genes
#' @param universe All genes that were tested
#' @return An enrichResult object with the enriched KEGG pathways
#' @export
#' @examples
#' \dontrun{
#' run_kegg(res$top$symbol, universe = res$all$symbol)}
run_kegg<- function(genes, universe) {
  gene_ids<- convert_ids(genes)$ENTREZID
  universe_ids<- convert_ids(universe)$ENTREZID
  clusterProfiler::enrichKEGG(gene = gene_ids, universe = universe_ids,
                              organism = "hsa")
}