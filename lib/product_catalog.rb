# lib/product_catalog.rb
PRODUCTS = {
  "R01" => { name: "Red Widget", price: 32.95 },
  "G01" => { name: "Green Widget", price: 24.95 },
  "B01" => { name: "Blue Widget", price: 7.95 }
}

DELIVERY_RULES = [
  { threshold: 50, cost: 4.95 },
  { threshold: 90, cost: 2.95 }
  # free delivery for >= 90
]
