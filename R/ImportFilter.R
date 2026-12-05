#' ImportFilter
#'
#' Imports an RNA-seq dataset and filters low-expressed genes
#' @param path_to_dataset Path to the dataset on the computer 
#' @return Dataframe with filtered genes and counts
#' @examples 
#' ImportFilter("../data/E-MTAB-2523.counts.txt")
#' @export
ImportFilter <- function(path_to_dataset) {
  library(edgeR)
  counts = read.delim(path_to_dataset)
  keep <- rowMeans(cpm(counts[2:ncol(counts)])) >= 2
  counts = counts[keep,]
  dim(counts)
  return(counts)
}