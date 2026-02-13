class Request < ApplicationRecord
  after_create_commit :set_priority_score
  belongs_to :user

  private 
  def set_priority_score
    PriorityScoreJob.perform_later(self.id)
  end
end
