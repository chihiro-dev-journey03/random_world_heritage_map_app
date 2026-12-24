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

class WorldHeritage < ApplicationRecord
  has_one :world_heritage_japanese_name, dependent: :destroy

  def display_name
    world_heritage_japanese_name&.name_ja.presence || name_en
  end

  def display_country_name
    return country_name if country_code.blank?

    codes = country_code.split(",").map(&:strip)
    names = codes.map do |code|
      country = ::ISO3166::Country.new(code)
      country&.translation("ja").presence || country&.common_name || code
    end
    names.join("・")
  end

  def google_maps_url
    "https://www.google.com/maps/search/?api=1&query=#{latitude},#{longitude}"
  end
end
