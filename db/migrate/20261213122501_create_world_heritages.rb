class CreateWorldHeritages < ActiveRecord::Migration[8.1]
  def change
    create_table :world_heritages, id: false do |t|
      t.integer :id, primary_key: true, null: false                 # 世界遺産コード（主キー）
      t.string :name_en, null: false                                # 世界遺産の名前（英語）
      t.string :country_name, null: false                           # 国名
      t.string :country_code, null: false                           # 国コード
      t.integer :registered_year, null: false                       # 登録年
      t.string :category, null: false                               # カテゴリー（文化・自然・複合）
      t.string :region, null: false                                 # 地域
      t.decimal :latitude, precision: 10, scale: 7, null: false     # 緯度
      t.decimal :longitude, precision: 10, scale: 7, null: false    # 経度

      t.timestamps
    end
  end
end
