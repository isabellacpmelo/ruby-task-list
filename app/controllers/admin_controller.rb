class AdminController < ApplicationController
  before_action :require_admin

  def users
    @users = User.order(:name)
  end

  private

  def require_admin
    unless current_user&.name&.downcase == "isamelo"
      redirect_to task_lists_path, alert: "Acesso não autorizado."
    end
  end
end
