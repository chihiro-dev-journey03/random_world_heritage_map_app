class CreateWorldHeritageJapaneseNames < ActiveRecord::Migration[8.1]
  def change
    create_table :world_heritage_japanese_names do |t|
      t.timestamps
    end
  end
end
