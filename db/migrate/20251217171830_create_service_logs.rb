class CreateServiceLogs < ActiveRecord::Migration[7.2]
  def change
    create_table :service_logs do |t|
      t.references :customer, null: false, foreign_key: true
      t.date :service_date
      t.string :service_type
      t.text :notes
      t.integer :rating

      t.timestamps
    end
  end
end
