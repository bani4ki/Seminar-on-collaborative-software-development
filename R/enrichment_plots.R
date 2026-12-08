#' Visualization of enrichment results via dotplot and cnetplot
#' 
#' This function creates a dotplot and cnetplot from GO and KEGG enrichment results
#' 
#' @param enrich_results Output of run_go and run_kegg
#' @param prefix Naming the files so they dont override 
#' @return A list with two plots: dotplot and cnetplot
#' @export
#' @examples
#' \dontrun{
#' plots<-plot_enrichment(go, prefix="GO")
#' plots$dotplot}
plot_enrichment <-function(enrich_results, prefix = "enrichment"){
  dot<-enrichplot::dotplot(enrich_results)
  cnet<-enrichplot::cnetplot(enrich_results)
  dir.create("results", showWarnings = FALSE)
  ggplot2::ggsave(file.path("results", paste0(prefix,"_dotplot.png")),
                 dot)
  ggplot2::ggsave(file.path("results", paste0(prefix, "_cnetplot.png")),
                  cnet)
  list(dotplot=dot, cnetplot=cnet)
}