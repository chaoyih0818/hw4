class SessionsController < ApplicationController
  def new
  end

  def create
    @user = User.find_by({ "email" => params["email"] })
    
    # Verify if the user exists AND if the encrypted password matches the input
    if @user && BCrypt::Password.new(@user["password"]) == params["password"]
      session["user_id"] = @user["id"]
      redirect_to "/places"
    else
      redirect_to "/login"
    end
  end

  def destroy
    session["user_id"] = nil
    redirect_to "/login"
  end
end