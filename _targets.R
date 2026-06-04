library(targets)

tar_option_set(
  
  packages = c(
    
    "tidyverse"
    
  )
  
)

list(
  
  tar_target(
    
    raw_data,
    
    readr::read_csv(
      
      "data/raw/data.csv"
      
    )
    
  )
  
)