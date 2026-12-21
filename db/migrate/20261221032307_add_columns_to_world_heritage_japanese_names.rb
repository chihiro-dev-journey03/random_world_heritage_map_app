class AddColumnsToWorldHeritageJapaneseNames < ActiveRecord::Migration[8.1]
  def change
    add_reference :world_heritage_japanese_names, :world_heritage,
                  null: false,
                  foreign_key: true,
                  index: { unique: true }
    add_column :world_heritage_japanese_names, :name_ja, :string, null: false
  end
end
