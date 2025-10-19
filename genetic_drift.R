#Genetic Drift Program based on Avise (1994), 126-128
drift = function(lines, N)
   { 
  #Initialize beginning generation
    lineages <- paste0('Name',1:lines)
        # Number of generations of progeny
       for (i in 1:N)
         # Generate either the number of daughters for mtDNA or number of sons for Y chromosome
       {progeny = rpois(length(lineages),lambda=1) 
       lineages <- rep(lineages,progeny)
       }
    
    return(lineages)
}



results <- replicate(5000, length(unique(drift(18,19))))
mean(results)
                   