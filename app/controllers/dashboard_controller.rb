class DashboardController < ApplicationController
  before_action :authenticate_user!  # Mejor ponerlo explícitamente aquí también

  def index
    @recent_products = Product.most_recent(5)
    @recent_sales = Sale.most_recent(5)
    @low_stock_products = Product.low_stock
    @total_products = Product.count
    @monthly_sales = Sale.this_month.sum(:total)
  end
end                                                               