# Scalesia on Galápagos – GBIF data in R and QGIS

A small project mapping occurrence records of the endemic genus *Scalesia*.

## Workflow
1. **Download** – occurrence data from GBIF using `rgbif` (1,419 records)
2. **Clean** – removed records without species name, outside the archipelago,
   with coordinate uncertainty > 1 km, and duplicates (1,029 records left)
3. **Visualize** – records per species and per year with `ggplot2`
4. **Map** – reprojected from WGS84 (EPSG:4326) to UTM 15S (EPSG:32715)
   with `sf`, styled by species in QGIS

## Observations
- Most species are restricted to one or a few islands, e.g. *S. stewartii*
  on Santiago and *S. divisa* on San Cristóbal.
- The increase in records after 2020 likely reflects more observers
  (e.g. citizen science), not population growth.
- Some records fall in the ocean and need further checking.

![Map](karta_scalesia.png)
![Records per species](diagram_arter.png)
![Records per year](diagram_ar.png)

## Tools
R (tidyverse, rgbif, sf), QGIS
