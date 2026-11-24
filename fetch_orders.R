library(tidyverse)
library(httr2)
library(lubridate)
# Load the API key (see README.md)
source(".credentials_Q3.R")
# Load the helper functions
source("functions/orders_functions.R")

# The bakery and the day to collect
bakery <- "B02"
day <- "2026-12-09"

# One request to the API: all the bakery's orders on the day
dat <- request("http://165.22.92.178:8080") %>%
  req_url_path("orders") %>%
  req_url_query(bakery = bakery, date = day) %>%
  # TODO: THE API WANTS THE KEY IN A HEADER
  req_perform() %>%
  resp_body_json()

# TODO: READ THE BAKERY'S TIME ZONE FROM THE RESPONSE (bakery IN dat)
local_tz <- "WHICH TIME ZONE?"

# Prepare a data.frame to hold the orders
df <- tibble(
  order_no   = character(),
  placed_utc = character(),
  pickup_utc = character(),
  items      = numeric(),
  total_dkk  = numeric(),
  fetch_time = character()
)

# Go through the orders
for (i in 1:length(dat$orders)) {
  order <- dat$orders[[i]]
  tmp_df <- tibble(
    order_no   = order$order_no,
    # TODO: THE TIMES ARE IN THE BAKERY'S LOCAL TIME. THE DATABASE TEAM WANTS THEM IN UTC
    placed_utc = order$placed_local,
    pickup_utc = order$pickup_local,
    items      = order_items(order),
    total_dkk  = order_total(order),
    fetch_time = as.character(Sys.time())
  )
  df <- bind_rows(df, tmp_df)
}

# Save the orders for the database team
write.csv(df, paste0("orders_", bakery, "_", day, ".csv"), row.names = FALSE)
