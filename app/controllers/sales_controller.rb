class SalesController < ApplicationController
    # Hereda el before_action :authenticate_user! de ApplicationController
  
    def index
      @sales = Sale.all
    end
  
    def new
      @sale = Sale.new
    end
  
    def create
      @sale = Sale.new(sale_params)
      if @sale.save
        redirect_to sales_path, notice: 'Venta registrada exitosamente'
      else
        render :new
      end
    end
  
    def monthly
      @monthly_sales = Sale.where(created_at: Time.now.beginning_of_month..Time.now.end_of_month)
    end
  
    private
  
    def sale_params
      params.require(:sale).permit(:product_id, :quantity, :total, :date)
    end
  end