class SessionsController < ApplicationController
  allow_browser versions: :modern
  
  def new
  end

  def create
    user = User.find_by(email_address: params[:email_address])
    
    if user && user.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to root_path, notice: "¡Bienvenido de nuevo, Miguel!"
    else
      flash.now[:alert] = "Email o contraseña incorrectos"
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to root_path, notice: "Sesión cerrada. ¡Hasta pronto!"
  end
end