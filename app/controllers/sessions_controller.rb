class SessionsController < ApplicationController
  skip_before_action :authenticate_user!, only: [:new, :create]

  def new
    redirect_to home_path if logged_in?
  end

  def create
    user = User.find_by(email: params[:email])
    if user && user.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to home_path, notice: "¡Inicio de sesión exitoso!"
    else
      flash.now[:alert] = "Email o contraseña inválidos"
      render :new
    end
  end

  def destroy
    reset_session
    redirect_to login_path, notice: "Has cerrado sesión correctamente."
  end
end