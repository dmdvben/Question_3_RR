# Helper functions for fetch_orders.R

# The number of items in an order: the sum of qty over the order's lines
order_items <- function(order) {
  sum(sapply(order$lines, function(line) line$qty))
}

# The value of an order in DKK: the sum of qty * unit_price over the order's lines
order_total <- function(order) {
  sum(sapply(order$lines, function(line) line$qty * line$unit_price))
}
