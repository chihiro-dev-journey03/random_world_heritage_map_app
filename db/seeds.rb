require "csv"

# 1. 世界遺産本体データのインポート
# ※複数行（複数構成資産）がある場合、最初に出てきた行（最上位）だけを採用する
heritages_csv_path = Rails.root.join("db/seeds/world_heritages.csv")
imported_ids = {}

CSV.foreach(heritages_csv_path, headers: true, encoding: "bom|utf-8") do |row|
  heritage_id = row["id"].to_i

  # すでに同じIDの代表地点（最上位行）を処理済みならスキップ
  next if imported_ids[heritage_id]

  heritage = WorldHeritage.find_or_initialize_by(id: heritage_id)
  heritage.assign_attributes(
    name_en:         row["name_en"],
    country_name:    row["country_name"],
    country_code:    row["country_code"],
    registered_year: row["registered_year"].to_i,
    category:        row["category"],
    region:          row["region"],
    latitude:        row["latitude"],
    longitude:       row["longitude"]
  )
  heritage.save!
  imported_ids[heritage_id] = true
end

puts "WorldHeritage: #{WorldHeritage.count}件"

# 2. 日本語名データのインポート
ja_names_csv_path = Rails.root.join("db/seeds/world_heritage_japanese_names.csv")

CSV.foreach(ja_names_csv_path, headers: true, encoding: "bom|utf-8") do |row|
  heritage_id = row["world_heritage_id"].to_i

  # 親となる世界遺産が存在しない行は外部キー制約エラーになるためスキップ
  next unless WorldHeritage.exists?(id: heritage_id)

  ja_name = WorldHeritageJapaneseName.find_or_initialize_by(world_heritage_id: heritage_id)
  ja_name.name_ja = row["name_ja"]
  ja_name.save!
end

puts "WorldHeritageJapaneseName: #{WorldHeritageJapaneseName.count}件"
