class CreateCustomers < ActiveRecord::Migration[7.2]
  def change
    create_table :customers do |t|
      t.string :name
      t.string :address
      t.decimal :latitude
      t.decimal :longitude
      t.string :email
      t.string :phone
      t.string :sub_status
      t.date :last_service
      t.date :next_due
      t.text :notes
      t.string :referral_code

      t.timestamps
    end
  end
end
