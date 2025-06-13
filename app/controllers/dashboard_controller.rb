class DashboardController < ApplicationController
  before_action :require_login

  def index
    case current_user.role.name
    when 'admin'
      redirect_to admin_users_path
    when 'owner'
      redirect_to owner_homestays_path
    when 'guest'
      redirect_to homestays_path
    end
  end
end
