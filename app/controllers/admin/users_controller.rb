class Admin::UsersController < ApplicationController
  before_action :require_admin

  def index
    @users = User.includes(:role).all
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    @user.role = Role.find_by(name: 'owner')

    if @user.save
      redirect_to admin_users_path, notice: 'Owner account created successfully!'
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:full_name, :email, :password, :password_confirmation)
  end
end
