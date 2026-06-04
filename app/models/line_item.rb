class LineItem < ApplicationRecord
  belongs_to :order, optional: true
  belongs_to :product
  belongs_to :cart, optional: true
  
  # LineItem'ın ürün fiyatını ürün tablosundan varsayılan olarak al
  before_save :set_price
  
  def total_price
    (price || product.price) * (quantity || 1)
  end
  
  private
  
  def set_price
    self.price ||= product.price if product
  end
end