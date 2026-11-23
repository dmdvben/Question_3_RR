# Click-and-collect orders

Collects the click-and-collect orders of one Hvede bakery on one day from the endpoint `/orders` of the API, and
saves them in a CSV file for the database team.

## Set up

1. Open `Question_3_RR.Rproj` in RStudio.
2. Create the file `.credentials_Q3.R` in this folder with one line that holds the key of `/orders`:
   `cred_orders_api <- "THE KEY"`. The file is listed in `.gitignore`, so the key is never committed.
3. Run `fetch_orders.R`. It needs the R packages tidyverse, httr2 and lubridate.
