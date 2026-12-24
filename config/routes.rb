Rails.application.routes.draw do
  root "world_heritages#index"
  get "roulette", to: "world_heritages#roulette", as: :roulette
end
