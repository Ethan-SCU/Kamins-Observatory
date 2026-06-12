class StudyGroupsController < ApplicationController
  before_action :require_login, except: [ :index, :show ]
  before_action :set_group, only: [ :show, :edit, :update, :destroy, :join, :leave ]
  before_action :require_group_owner, only: [ :edit, :update, :destroy ]

  def index
    @groups = StudyGroup.includes(:course, :owner, :memberships)
    if params[:course_id].present?
      @groups = @groups.where(course_id: params[:course_id])
    end
    if params[:search].present?
      @groups = @groups.where("name LIKE ?", "%#{params[:search]}%")
    end
    @groups = @groups.order(:name)
    @courses = Course.order(:code)
  end

  def show
    @messages  = @group.messages.includes(:user).order(:created_at)
    @message   = Message.new
    @members   = @group.members.order(:name)
    @quizzes   = @group.quizzes.includes(:user).order(:created_at)
    @pool_count = @group.questions.pool.count
  end

  def new
    @group   = StudyGroup.new
    @courses = Course.order(:code)
  end

  def create
    @group = StudyGroup.new(group_params)
    @group.owner = current_user
    if @group.save
      # Creator auto-joins
      @group.memberships.create!(user: current_user)
      flash[:notice] = "Study group created!"
      redirect_to @group
    else
      @courses = Course.order(:code)
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @courses = Course.order(:code)
  end

  def update
    if @group.update(group_params)
      flash[:notice] = "Group updated."
      redirect_to @group
    else
      @courses = Course.order(:code)
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @group.destroy
    flash[:notice] = "Group deleted."
    redirect_to study_groups_path
  end

  def join
    if @group.full?
      flash[:alert] = "This group is at capacity."
    elsif @group.member?(current_user)
      flash[:alert] = "You are already a member."
    else
      @group.memberships.create!(user: current_user)
      flash[:notice] = "You joined #{@group.name}!"
    end
    redirect_to @group
  end

  def leave
    membership = @group.memberships.find_by(user: current_user)
    if membership
      membership.destroy
      flash[:notice] = "You left #{@group.name}."
    end
    redirect_to study_groups_path
  end

  private

  def set_group
    @group = StudyGroup.find(params[:id])
  end

  def require_group_owner
    unless @group.owner == current_user || current_user&.admin?
      flash[:alert] = "Only the group owner can do that."
      redirect_to @group
    end
  end

  def group_params
    params.require(:study_group).permit(:name, :description, :course_id, :capacity, :image)
  end
end
