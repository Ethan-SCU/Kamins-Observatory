module StudyGroups
  class PoolController < ApplicationController
    before_action :require_login
    before_action :set_group
    before_action :require_member

    def index
      @questions = @group.questions.pool.includes(:user, :answer_choices).order(:created_at)
    end

    def new
      @question = Question.new
      4.times { @question.answer_choices.build }
    end

    def create
      @question = @group.questions.new(question_params)
      @question.user   = current_user
      @question.quiz   = nil
      if @question.save
        flash[:notice] = "Question added to the pool!"
        redirect_to study_group_pool_path(@group)
      else
        4.times { @question.answer_choices.build } if @question.answer_choices.size < 4
        render :new, status: :unprocessable_entity
      end
    end

    def destroy
      @question = @group.questions.pool.find(params[:id])
      unless @question.user == current_user || current_user.admin?
        flash[:alert] = "You can only delete your own questions."
        return redirect_to study_group_pool_path(@group)
      end
      @question.destroy
      flash[:notice] = "Question removed from pool."
      redirect_to study_group_pool_path(@group)
    end

    def take
      @questions = @group.questions.pool.includes(:answer_choices).order("RANDOM()").limit(10)
      if @questions.empty?
        flash[:alert] = "The pool has no questions yet."
        redirect_to study_group_pool_path(@group)
      end
    end

    def submit
      question_ids = params[:answers]&.keys&.map(&:to_i) || []
      questions    = @group.questions.pool.where(id: question_ids).includes(:answer_choices)
      score = 0
      questions.each do |q|
        chosen_id  = params.dig(:answers, q.id.to_s).to_i
        correct_id = q.answer_choices.find_by(correct: true)&.id
        score += 1 if chosen_id == correct_id
      end
      QuizAttempt.create!(
        user: current_user,
        study_group: @group,
        quiz: nil,
        score: score,
        total: questions.count
      )
      flash[:notice] = "Pool quiz done! You scored #{score}/#{questions.count}."
      redirect_to study_group_path(@group)
    end

    private

    def set_group
      @group = StudyGroup.find(params[:study_group_id])
    end

    def require_member
      unless @group.member?(current_user) || @group.owner == current_user
        flash[:alert] = "You must be a member to access the quiz pool."
        redirect_to study_group_path(@group)
      end
    end

    def question_params
      params.require(:question).permit(
        :content,
        answer_choices_attributes: [ :id, :content, :correct, :_destroy ]
      )
    end
  end
end
