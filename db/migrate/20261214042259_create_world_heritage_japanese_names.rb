class CreateWorldHeritageJapaneseNames < ActiveRecord::Migration[8.1]
  def change
    create_table :world_heritage_japanese_names do |t|
      t.references :world_heritage, null: false, foreign_key: true, index: { unique: true }, type: :integer # 世界遺産コード（外部キー・1対1）
      t.string :name_ja, null: false                                                                       # 世界遺産の名前（日本語）

      t.timestamps
    end
  end
end
