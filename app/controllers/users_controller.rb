class UsersController < ApplicationController
  before_action :require_login, only: [ :show, :edit, :update ]
  before_action :set_user, only: [ :show, :edit, :update ]
  before_action :authorize_user, only: [ :edit, :update ]

  def new
    redirect_to root_path if logged_in?
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
      session[:user_id] = @user.id
      flash[:notice] = "Account created! Welcome, #{@user.name}!"
      redirect_to root_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @owned_groups   = @user.owned_groups.includes(:course).order(:name)
    @joined_groups  = @user.study_groups.includes(:course).where.not(user_id: @user.id).order(:name)
  end

  def edit; end

  def update
    if @user.update(user_params)
      flash[:notice] = "Profile updated."
      redirect_to user_path(@user)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def authorize_user
    redirect_to root_path unless @user == current_user
  end

  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation)
  end
end
