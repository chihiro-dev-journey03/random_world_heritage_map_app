class WorldHeritageJapaneseName < ApplicationRecord
  belongs_to :world_heritage

  validates :world_heritage_id, uniqueness: true
  validates :name_ja, presence: true
end
