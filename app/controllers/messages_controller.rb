class MessagesController < ApplicationController
  before_action :require_login
  before_action :set_group

  def create
    @message = @group.messages.new(message_params)
    @message.user = current_user
    if @message.save
      flash[:notice] = "Message sent."
    else
      flash[:alert] = @message.errors.full_messages.to_sentence
    end
    redirect_to @group
  end

  def destroy
    @message = @group.messages.find(params[:id])
    unless @message.user == current_user || current_user.admin?
      flash[:alert] = "Not authorized."
      return redirect_to @group
    end
    @message.destroy
    flash[:notice] = "Message deleted."
    redirect_to @group
  end

  private

  def set_group
    @group = StudyGroup.find(params[:study_group_id])
  end

  def message_params
    params.require(:message).permit(:content, :font, :color, files: [])
  end
end
