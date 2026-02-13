class RequestsController < ApplicationController
  before_action :authenticate_user!

  def index 
    @requests = current_user.admin? ? Request.all : current_user.requests
  end

  def show 
    @request = Request.find(params[:id])
  end
  def new 
    @request = current_user.requests.build
  end

  def create 
    @request = current_user.requests.build(request_params)
    if @request.save 
      redirect_to root_path,notice: "Request created successfully."
    else 
      render :new 
    end
  end

  private 

  def request_params
    params.require(:request).permit(:urgency_level,:resource_type,:people_level,:vulnerability,:place)
  end
end
