class Order < ApplicationRecord
  has_many :line_items, dependent: :destroy
  
  enum :pay_type, {
    "Credit card" => 0,
    "PayPal" => 1,
    "Purchase order" => 2
  }
  
  validates :name, :address, :email, presence: true
  validates :pay_type, inclusion: pay_types.keys
  
  before_create :set_default_status
  
  def add_line_items_from_cart(cart)
    cart.line_items.each do |item|
      # Bu sefer her bir öğeyi kopyalayarak ekleyelim, daha güvenli olması için
      line_item = item.dup
      line_item.cart_id = nil
      line_item.order_id = nil  # Order_id'yi temizle, otomatik eklenecek
      line_items << line_item   # Bu, yeni line_item'ı sipariş nesnesine ekler
    end
  end
  
  private
  
  def set_default_status
    self.status ||= 'Processing'
  end
end