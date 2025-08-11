# main.rb
require_relative "lib/basket"
require_relative "lib/product_catalog"
require_relative "lib/offers/buy_one_half_price"

offers = [BuyOneSecondHalfPrice]

basket = Basket.new(products: PRODUCTS, delivery_rules: DELIVERY_RULES, offers: offers)
basket.add("B01")
basket.add("G01")
puts basket.total # => 37.85
