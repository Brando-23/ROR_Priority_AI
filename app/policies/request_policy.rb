class RequestPolicy < ApplicationPolicy 
  class Scope < Scope 
    def resolve 
      if user.admin == true 
        scope.all 
      else  
        scope.where(user_id: user.id)
      end
    end
  end

  def accept?
    user.admin == true
  end

end