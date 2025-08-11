# spec/basket_spec.rb
require_relative "../lib/basket"
require_relative "../lib/product_catalog"
require_relative "../lib/offers/buy_one_half_price"

RSpec.describe Basket do
  let(:offers) { [BuyOneSecondHalfPrice] }

  it "calculates totals correctly" do
    b = Basket.new(products: PRODUCTS, delivery_rules: DELIVERY_RULES, offers: offers)
    b.add("B01")
    b.add("G01")
    expect(b.total).to eq(37.85)

    b = Basket.new(products: PRODUCTS, delivery_rules: DELIVERY_RULES, offers: offers)
    b.add("R01")
    b.add("R01")
    expect(b.total).to eq(54.37)

    b = Basket.new(products: PRODUCTS, delivery_rules: DELIVERY_RULES, offers: offers)
    b.add("R01")
    b.add("G01")
    expect(b.total).to eq(60.85)

    b = Basket.new(products: PRODUCTS, delivery_rules: DELIVERY_RULES, offers: offers)
    b.add("B01")
    b.add("B01")
    b.add("R01")
    b.add("R01")
    b.add("R01")
    expect(b.total).to eq(98.27)
  end
end
