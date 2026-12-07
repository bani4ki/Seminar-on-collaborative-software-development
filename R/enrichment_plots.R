#' Visualization of enrichment results via dotplot and cnetplot
#' 
#' This function creates a dotplot and cnetplot from GO and KEGG enrichment results
#' 
#' @param enrich_results Output of run_go and run_kegg
#' @return A list with two plots: dotplot and cnetplot
#' @export
#' @examples
#' plots<-plot_enrichment(go)
#' plots$dotplot
plot_enrichment <-function(enrich_results){
  dot<-enrichplot::dotplot(enrich_results)
  cnet<-enrichplot::cnetplot(enrich_results)
  list(dotplot=dot, cnetplot=cnet)
}