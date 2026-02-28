class RequestsController < ApplicationController
  before_action :authenticate_user!
  #load_and_authorize_resource

  def index 
    @requests = policy_scope(Request).order(priority_score: :desc)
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
      redirect_to @request,notice: "Request created successfully."
    else 
      render :new 
    end
  end

  def accept
    @request = Request.find(params[:id])
    authorize @request, :accept?
    @request.update(status: "accepted")
    redirect_to requests_path, notice: "Request accepted successfully."
  end


  private 

  def request_params
    params.require(:request).permit(:urgency_level,:resource_type,:people_level,:vulnerability,:place)
  end
end
