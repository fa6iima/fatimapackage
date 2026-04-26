
#' @export
setClass("Genome",
         slots = list(genome_name = "character",
           total_number_of_chromosomes = "numeric",
           total_number_of_proteins = "numeric"
         ))

#' @export
setGeneric("avgProteinPerCh", function(object) standardGeneric("avgProteinPerCh"))

#' @export
setMethod("avgProteinPerCh", "Genome",
          function(object) {
            avg = object@total_number_of_proteins / object@total_number_of_chromosomes
            return(round(avg))
          })

