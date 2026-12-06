#' ImportCountData
#'
#' Imports an RNA-seq sample dataset and identifies groups within
#' @param path_to_dataset Path to the dataset on the computer
#' @param id_col Number of the column containing the gene IDs
#' @return Dataframe of the counts information, factored for healthy/diseased and male/female, partially paired samples.
#' @examples 
#' ImportCountData("./data/E-MTAB-2523_sample table.txt")
#' @export
ImportCountData <- function(path_to_dataset, id_col = 'sample'){
  rownames(samples) <- samples[[id_col]]
  samples = read.delim(path_to_dataset)
  samples$sex = factor(samples$sex)
  samples$disease = factor(samples$disease, levels = c("normal", "carcinoma"))
  samples$individual = factor(samples$individual)
  return(samples)
}

#' CreateDDS
#'
#' Creates a DESeq2 dataset from counts and counts data 
#' @param counts Counts matrix where row names are gene IDs
#' @param samples Dataframe containing sample data and groups
#' @return DESeq2 dataset where the groups are diseased vs healthy and the design uses paired samples
#' @examples 
#' CreateDDS(counts, samples)
#' @importFrom DESeq2 DESeqDataSetFromMatrix
#' @export
CreateDDS <- function(counts, samples){
  stopifnot(ncol(counts)==nrow(samples))
  dds <- DESeqDataSetFromMatrix(counts, samples, design = ~individual+disease )
  return(dds)
}

#' CreateDDS
#'
#' Creates a DESeq2 dataset from counts and counts data 
#' @param counts Counts matrix where row names are gene IDs
#' @param samples Dataframe containing sample data and groups
#' @return DESeq2 dataset where the groups are diseased vs healthy and the design uses paired samples
#' @examples 
#' CreateDDS(counts, samples)
#' @importFrom DESeq2 DESeqDataSetFromMatrix
#' @export
CreateDDS <- function(counts, samples){
  stopifnot(ncol(counts)==nrow(samples))
  dds <- DESeqDataSetFromMatrix(counts, samples, design = ~individual+disease )
  return(dds)
}

#' IdentifyDEGs
#'
#' Creates a dataframe of the top differentially expressed genes regarding logFC and FDR
#' @param path_to_samples Path to the dataset containing sample data on the computer
#' @param path_to_counts Path to the dataset containing counts on the computer
#' @param logFC_treshold logFC cutoff value for DEGs
#' @param FDR_treshold FDR cutoff value for DEGs
#' @return Dataframe of the DEGs before cutoff with their logFC, logCPM, F, PValue and FDR values.
#' @examples 
#' IdentifyDEGs("./data/E-MTAB-2523_sample table.txt", "./data/E-MTAB-2523.counts.txt")#' @importFrom DESeq2 DESeqDataSetFromMatrix
#' @export
IdentifyDEGs <- function(path_to_samples, path_to_counts, logFC_treshold = 1, FDR_treshold = 0.05){
  samples = ImportCountData(path_to_samples)
  counts = ImportFilter(path_to_counts)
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
  topRes <- topTags(qlfRes, n = nrow(fit$counts))
  topRes <- subset(topRes$table, abs(logFC) > logFC_treshold & FDR < FDR_treshold)
  return(topRes)
}


#topRes = IdentifyDEGs("./data/E-MTAB-2523_sample table.txt", "./data/E-MTAB-2523.counts.txt")
#topRes
