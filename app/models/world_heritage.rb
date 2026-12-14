class WorldHeritage < ApplicationRecord
  has_one :world_heritage_japanese_name, dependent: :destroy

  validates :id, presence: true, uniqueness: true
  validates :name_en, presence: true
  validates :registered_year, presence: true
  validates :category, presence: true
  validates :region, presence: true
  validates :latitude, presence: true
  validates :longitude, presence: true
end
