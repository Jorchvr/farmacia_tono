class Product < ApplicationRecord
  validates :name, :detail, :public_price, :unit_price, :category, presence: true
  validates :public_price, :unit_price, :iva, :subtotal, numericality: { greater_than_or_equal_to: 0 }
  
  # Calcula el IVA automáticamente (21% por defecto)
  before_save :calculate_totals
  
  def calculate_totals
    self.iva ||= public_price * 0.21
    self.subtotal = public_price + iva
    # Si hay precio de oferta, usamos ese en lugar del precio público
    self.subtotal = offer_price + (offer_price * 0.21) if offer_price.present? && offer_price > 0
  end
end