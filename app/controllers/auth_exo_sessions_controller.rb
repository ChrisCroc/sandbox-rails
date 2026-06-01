class AuthExoSessionsController < ApplicationController
  skip_before_action :require_login, only: %i[new create]

  def new
  end

  def create
    user = AuthExoUser.find_by(email: params[:email]&.downcase)
    if user && user.authenticate(params[:password])
      session[:auth_exo_user_id] = user.id
      redirect_to auth_exo_secret_path, notice: "Logged in successfully."
    else
      flash.now[:alert] = "Invalid email or password."
      render :new, status: :unprocessable_content
    end
  end

  def destroy
    session[:auth_exo_user_id] = nil
    redirect_to auth_exo_login_path, status: :see_other, notice: "Logged out successfully."
  end
end
