class QuizzesController < ApplicationController
  before_action :require_login
  before_action :set_group
  before_action :set_quiz, only: [ :show, :edit, :update, :destroy, :publish, :take, :submit ]
  before_action :require_quiz_owner, only: [ :edit, :update, :destroy, :publish ]
  before_action :require_member, only: [ :take, :submit ]

  def index
    @quizzes = @group.quizzes.includes(:user).order(:created_at)
  end

  def show
    @questions = @quiz.questions.includes(:answer_choices)
  end

  def new
    @quiz = @group.quizzes.new
  end

  def create
    @quiz = @group.quizzes.new(quiz_params)
    @quiz.user = current_user
    if @quiz.save
      flash[:notice] = "Quiz created. Add questions to it."
      redirect_to new_study_group_quiz_question_path(@group, @quiz)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @quiz.update(quiz_params)
      flash[:notice] = "Quiz updated."
      redirect_to study_group_quiz_path(@group, @quiz)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @quiz.destroy
    flash[:notice] = "Quiz deleted."
    redirect_to study_group_path(@group)
  end

  def publish
    @quiz.update!(published: !@quiz.published)
    status = @quiz.published? ? "published" : "unpublished"
    flash[:notice] = "Quiz #{status}."
    redirect_to study_group_quiz_path(@group, @quiz)
  end

  def take
    unless @quiz.published?
      flash[:alert] = "This quiz is not published yet."
      return redirect_to study_group_path(@group)
    end
    @questions = @quiz.questions.includes(:answer_choices).order(:id)
    if @questions.empty?
      flash[:alert] = "This quiz has no questions yet."
      redirect_to study_group_path(@group)
    end
  end

  def submit
    @questions = @quiz.questions.includes(:answer_choices)
    score = 0
    @questions.each do |q|
      chosen_id = params.dig(:answers, q.id.to_s).to_i
      correct_id = q.answer_choices.find_by(correct: true)&.id
      score += 1 if chosen_id == correct_id
    end
    attempt = QuizAttempt.create!(
      user: current_user,
      quiz: @quiz,
      study_group: @group,
      score: score,
      total: @questions.count
    )
    flash[:notice] = "Quiz submitted! You scored #{score}/#{@questions.count}."
    redirect_to study_group_path(@group)
  end

  private

  def set_group
    @group = StudyGroup.find(params[:study_group_id])
  end

  def set_quiz
    @quiz = @group.quizzes.find(params[:id])
  end

  def require_quiz_owner
    unless @quiz.user == current_user || current_user.admin?
      flash[:alert] = "Only the quiz creator can do that."
      redirect_to study_group_path(@group)
    end
  end

  def require_member
    unless @group.member?(current_user) || @group.owner == current_user
      flash[:alert] = "You must be a member to take quizzes."
      redirect_to study_group_path(@group)
    end
  end

  def quiz_params
    params.require(:quiz).permit(:title)
  end
end
