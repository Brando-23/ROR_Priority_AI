class PriorityScoreJob < ApplicationJob
  queue_as :default
  def perform(request_id)
    # Do something later
    request = Request.find(request_id)
    
    people_weight =
      case request.people_level
      when 1..10
        1
      when 10..50
        2
      when 50..100
        3
      else 
        4
      end

    resource_types=request.resource_type.downcase

    resource_weight =
    case resource_types
    when "food"
      1
    when "shelter"
      2
    when "water"
      3
    when "bedsheets"
      4
    else  
      5
    end

    if request.vulnerability
      vulnerability_score = 10
    else  
      vulnerability_score = 0
    end

    score = (request.urgency_level*5)+(people_weight*3)+(vulnerability_score)+(resource_weight*2)
    level = 
    case score 
    when 0..20
      level = "Low"
    when 21..40
      level = "Medium"
    when 41..60
      level = "High"
    else
      level = "Critical"
    end

    request.update(priority_score: score, priority_level: level)
  end
end
