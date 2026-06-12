class CoursesController < ApplicationController
  before_action :require_login, except: [ :index ]
  before_action :require_admin, only: [ :new, :create, :edit, :update, :destroy ]
  before_action :set_course, only: [ :edit, :update, :destroy ]

  def index
    @courses = Course.order(:code)
  end

  def new
    @course = Course.new
  end

  def create
    @course = Course.new(course_params)
    if @course.save
      flash[:notice] = "Course created."
      redirect_to courses_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @course.update(course_params)
      flash[:notice] = "Course updated."
      redirect_to courses_path
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @course.destroy
    flash[:notice] = "Course deleted."
    redirect_to courses_path
  end

  private

  def set_course
    @course = Course.find(params[:id])
  end

  def require_admin
    unless current_user&.admin?
      flash[:alert] = "Only admins can manage courses."
      redirect_to courses_path
    end
  end

  def course_params
    params.require(:course).permit(:code, :name)
  end
end
