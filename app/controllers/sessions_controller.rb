class SessionsController < ApplicationController
  skip_before_action :require_login, only: [ :new, :create ]
  layout "login"

  def new
    @user = User.new
  end

  def create
    user = User.find_by("LOWER(email) = ?", params[:email].downcase.strip)

    if user
      # Existing user - verify name
      if user.name.downcase == params[:name].downcase.strip
        session[:user_id] = user.id
        redirect_to task_lists_path, notice: "Bem-vindo de volta, #{user.name}!"
      else
        flash.now[:alert] = "Nome de usuário não corresponde ao email cadastrado."
        @user = User.new(email: params[:email], name: params[:name])
        render :new, status: :unprocessable_entity
      end
    else
      # New user - create account
      new_user = User.new(name: params[:name].strip, email: params[:email].downcase.strip)
      if new_user.save
        session[:user_id] = new_user.id
        redirect_to task_lists_path, notice: "Conta criada com sucesso! Bem-vindo, #{new_user.name}!"
      else
        flash.now[:alert] = new_user.errors.full_messages.join(", ")
        @user = new_user
        render :new, status: :unprocessable_entity
      end
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to login_path, notice: "Você saiu da sua conta."
  end
end
