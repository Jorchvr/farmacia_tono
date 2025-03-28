class ApplicationController < ActionController::Base
  # Añade estos métodos de autenticación
  before_action :authenticate_user!
  helper_method :current_user, :logged_in?

  private

  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  def logged_in?
    current_user.present?
  end

  def authenticate_user!
    unless logged_in?
      flash[:alert] = "Por favor inicia sesión para acceder a esta página"
      redirect_to login_path
    end
  end
end