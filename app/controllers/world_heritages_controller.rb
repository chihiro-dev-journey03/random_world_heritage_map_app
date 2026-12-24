class WorldHeritagesController < ApplicationController
  def index
  end

  def roulette
    @world_heritage = WorldHeritage
                        .includes(:world_heritage_japanese_name)
                        .order("RANDOM()")
                        .first
  end
end
