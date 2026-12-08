#' ImportFilter
#'
#' Imports an RNA-seq dataset and filters low-expressed genes
#' @param path_to_dataset Path to the dataset on the computer
#' @param cpm_threshold CPM minimal threshold of gene counts to keep from raw counts
#' @return Matrix with filtered genes and counts, with read IDs as rownames
#' @examples 
#' \dontrun{
#' ImportFilter("../data/E-MTAB-2523.counts.txt")}
#' @importFrom edgeR cpm
#' @export
ImportFilter <- function(path_to_dataset, cpm_threshold = 2) {
  counts_raw = read.delim(path_to_dataset, check.names = F)
  counts = as.matrix(counts_raw[,-1])
  rownames(counts) = counts_raw[,1]
  keep <- rowMeans(edgeR::cpm(counts)) >= cpm_threshold
  counts = counts[keep,]
  return(counts)
}
