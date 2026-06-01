class EntriesController < ApplicationController
  def new
    @place = Place.find_by({ "id" => params["place_id"] })
    
    # Security check: only logged-in users can see the form
    if @current_user == nil
      redirect_to "/login"
    end
  end

  def create
    @entry = Entry.new
    @entry["title"] = params["title"]
    @entry["description"] = params["description"]
    @entry["occurred_on"] = params["occurred_on"]
    @entry["place_id"] = params["place_id"]
    @entry["user_id"] = @current_user["id"]
    @entry.image.attach(params["image"]) if params["image"].present?

    @entry.save

    redirect_to "/places/#{@entry["place_id"]}"
  end

  def destroy
    @entry = Entry.find_by({ "id" => params["id"] })
    if @current_user && @entry && @entry["user_id"] == @current_user["id"]
      place_id = @entry["place_id"]
      @entry.destroy
      redirect_to "/places/#{place_id}"
    else
      redirect_to "/places"
    end
  end
end