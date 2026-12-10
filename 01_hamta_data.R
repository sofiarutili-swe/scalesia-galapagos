library(tidyverse)
library(rgbif)

# Hämta observationer av Scalesia från Ecuador som har koordinater
resultat <- occ_data(
  scientificName = "Scalesia",
  country = "EC",
  hasCoordinate = TRUE,
  limit = 5000
)

scalesia <- resultat$data

# Hur många observationer, och av vilka arter?
nrow(scalesia)
scalesia |> count(species, sort = TRUE)

# Spara en kopia av rådatan
write_csv(scalesia, "scalesia_raw.csv")