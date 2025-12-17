class CreateRoutes < ActiveRecord::Migration[7.2]
  def change
    create_table :routes do |t|
      t.date :route_date
      t.text :optimized_path
      t.string :status

      t.timestamps
    end
  end
end
