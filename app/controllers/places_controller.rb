class PlacesController < ApplicationController

  def index
    @places = Place.all
  end

  def show
    @place = Place.find_by({ "id" => params["id"] })
    
    # Check if a user is logged in
    if @current_user != nil
      # Query for entries that match both the place_id AND the logged-in user's id
      @entries = Entry.where({ "place_id" => @place["id"], "user_id" => @current_user["id"] })
    else
      # If the user is not logged in, they cannot see any entries
      @entries = []
    end
  end

  def new
  end

  def create
    @place = Place.new
    @place["name"] = params["name"]
    @place.save
    redirect_to "/places"
  end

  def destroy
    @place = Place.find_by({ "id" => params["id"] })
    if @place
      @place.destroy
    end
    redirect_to "/places"
  end

end