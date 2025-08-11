# lib/basket.rb
class Basket
  def initialize(products:, delivery_rules:, offers:)
    @products = products
    @delivery_rules = delivery_rules
    @offers = offers
    @items = []
  end

  def add(product_code)
    raise "Unknown product code: #{product_code}" unless @products.key?(product_code)
    @items << product_code
  end

  def total
    subtotal = apply_offers(@items.dup)
    subtotal += delivery_charge(subtotal)
    subtotal.round(2)
  end

  private

  def apply_offers(items)
    total = 0.0

    @offers.each do |offer|
      items, offer_total = offer.call(items, @products)
      total += offer_total
    end

    items.each { |code| total += @products[code][:price] }
    total
  end

  def delivery_charge(amount)
    rule = @delivery_rules.find { |r| amount < r[:threshold] }
    rule ? rule[:cost] : 0.0
  end
end
