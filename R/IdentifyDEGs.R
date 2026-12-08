#' ImportCountData
#'
#' Imports an RNA-seq sample dataset and identifies groups within
#' @param path_to_dataset Path to the dataset on the computer
#' @param id_col Number of the column containing the gene IDs
#' @return Dataframe of the counts information, factored for healthy/diseased and male/female, partially paired samples.
#' @examples 
#' \dontrun{
#' ImportCountData("./data/E-MTAB-2523_sample table.txt")}
#' @export
ImportCountData <- function(path_to_dataset, id_col = 'sample'){
  samples = read.delim(path_to_dataset)
  rownames(samples) <- samples[[id_col]]
  samples$sex = factor(samples$sex)
  samples$disease = factor(samples$disease, levels = c("normal", "carcinoma"))
  samples$individual = factor(samples$individual)
  return(samples)
}

#' IdentifyDEGs
#'
#' Creates a dataframe of the top differentially expressed genes regarding logFC and FDR
#' @param path_to_samples Path to the dataset containing sample data on the computer
#' @param path_to_counts Path to the dataset containing counts on the computer
#' @param logFC_threshold logFC cutoff value for DEGs
#' @param FDR_threshold FDR cutoff value for DEGs
#' @return Dataframe of the DEGs before cutoff with their logFC, logCPM, F, PValue and FDR values.
#' @examples 
#' \dontrun{
#' IdentifyDEGs("./data/E-MTAB-2523_sample table.txt", "./data/E-MTAB-2523.counts.txt")}
#' @import edgeR
#' @import limma
#' @export
IdentifyDEGs <- function(path_to_samples, path_to_counts, logFC_threshold = 1, FDR_threshold = 0.05){
  samples = ImportCountData(path_to_samples)
  counts = ImportFilter(path_to_counts)
  stopifnot(ncol(counts) == nrow(samples))
  stopifnot(all(colnames(counts) == samples$sample))
  dge <- DGEList(counts)
  dge <- calcNormFactors(dge)
  designDF <- data.frame(Treatment = samples$disease, Pair = samples$individual)
  design <- model.matrix(~ 0 + Treatment + Pair, data = designDF)
  dge <- estimateDisp(dge, design, robust = TRUE)
  fit <- glmQLFit(dge, design, robust = TRUE)
  contrastMat <- makeContrasts(
    CarcinomaVsNormal = Treatmentcarcinoma - Treatmentnormal,
    levels = design
  )
  qlfRes <- glmQLFTest(fit, contrast = contrastMat)
  allRes <- topTags(qlfRes, n = Inf)$table
  allRes <- data.frame(symbol = rownames(allRes), allRes, row.names = NULL)
  topRes <- subset(allRes, abs(logFC) > logFC_threshold & FDR < FDR_threshold)
  rownames(topRes) <- NULL
  return(list(all = allRes, top = topRes))
  topRes <- subset(allRes, abs(logFC) > logFC_threshold & FDR < FDR_threshold)
  return(list(all = allRes, top = topRes))
}


#res <- IdentifyDEGs("./data/E-MTAB-2523_sample table.txt", "./data/E-MTAB-2523.counts.txt")
#allGenes <- res$all
#topGenes <- res$top
