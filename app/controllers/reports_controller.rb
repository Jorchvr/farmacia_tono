class ReportsController < ApplicationController
  # Hereda el before_action :authenticate_user! de ApplicationController

  def top_products
    @products = Product.joins(:sales)
                       .select('products.*, SUM(sales.quantity) as total_sold')
                       .group('products.id')
                       .order('total_sold DESC')
                       .limit(10)
  end

  def metrics
    @start_date = 1.month.ago.beginning_of_month
    @end_date = Date.today.end_of_month
    @sales_data = Sale.where(created_at: @start_date..@end_date)
                      .group_by_day(:created_at)
                      .sum(:total_price)
  end
end