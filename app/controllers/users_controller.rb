class UsersController < ApplicationController
  def new
  end

  def create
    @user = User.new
    @user["username"] = params["username"]
    @user["email"] = params["email"]
    
    # Encrypt the password using BCrypt before saving
    @user["password"] = BCrypt::Password.create(params["password"]) 
    
    @user.save
    
    redirect_to "/login"
  end
end