class MembershipsController < ApplicationController
  before_action :require_login

  def create
    @group = StudyGroup.find(params[:study_group_id])
    if @group.full?
      flash[:alert] = "This group is at capacity."
    elsif @group.member?(current_user)
      flash[:alert] = "You are already a member."
    else
      @group.memberships.create!(user: current_user)
      flash[:notice] = "Joined #{@group.name}!"
    end
    redirect_to @group
  end

  def destroy
    @group      = StudyGroup.find(params[:study_group_id])
    membership  = @group.memberships.find_by(user: current_user)
    membership&.destroy
    flash[:notice] = "Left #{@group.name}."
    redirect_to study_groups_path
  end
end
