class EntriesController < ApplicationController
  before_action :require_login

  def index
    @user = User.find_by({ "id" => session["user_id"] })
    @entries = Entry.where({ "user_id" => @user["id"] })
  end

  def new
  end

  def create
    @user = User.find_by({ "id" => session["user_id"] })
    if @user != nil
      @entry = Entry.new
      @entry["title"] = params["title"]
      @entry["description"] = params["description"]
      @entry["occurred_on"] = params["occurred_on"]
      @entry["place_id"] = params["place_id"]
      @entry["user_id"] = @user["id"]
      @entry.save
      if params["uploaded_image"].present?
        @entry.uploaded_image.attach(params["uploaded_image"])
      end
    else
      flash["notice"] = "Login first."
    end
    redirect_to "/places/#{params["place_id"]}"
  end

end
