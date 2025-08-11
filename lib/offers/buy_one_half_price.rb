# lib/offers/buy_one_half_price.rb
BuyOneSecondHalfPrice = lambda do |items, products|
  total = 0.0
  remaining = []

  red_items = items.select { |code| code == "R01" }
  other_items = items.reject { |code| code == "R01" }

  red_items.each_slice(2) do |pair|
    if pair.size == 2
      total += products["R01"][:price] + (products["R01"][:price] / 2.0)
    else
      total += products["R01"][:price]
    end
  end

  [other_items, total]
end
