class QuestionsController < ApplicationController
  before_action :require_login
  before_action :set_group
  before_action :set_quiz
  before_action :set_question, only: [ :edit, :update, :destroy ]
  before_action :require_question_owner, only: [ :edit, :update, :destroy ]

  def new
    @question = Question.new
    4.times { @question.answer_choices.build }
  end

  def create
    @question = @group.questions.new(question_params)
    @question.user  = current_user
    @question.quiz  = @quiz
    if @question.save
      flash[:notice] = "Question added."
      redirect_to study_group_quiz_path(@group, @quiz)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    while @question.answer_choices.size < 4
      @question.answer_choices.build
    end
  end

  def update
    if @question.update(question_params)
      flash[:notice] = "Question updated."
      redirect_to study_group_quiz_path(@group, @quiz)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @question.destroy
    flash[:notice] = "Question removed."
    redirect_to study_group_quiz_path(@group, @quiz)
  end

  private

  def set_group
    @group = StudyGroup.find(params[:study_group_id])
  end

  def set_quiz
    @quiz = @group.quizzes.find(params[:quiz_id])
  end

  def set_question
    @question = @quiz.questions.find(params[:id])
  end

  def require_question_owner
    unless @question.user == current_user || current_user.admin?
      flash[:alert] = "Only the question creator can do that."
      redirect_to study_group_quiz_path(@group, @quiz)
    end
  end

  def question_params
    params.require(:question).permit(
      :content,
      answer_choices_attributes: [ :id, :content, :correct, :_destroy ]
    )
  end
end
