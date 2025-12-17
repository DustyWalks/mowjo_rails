class CreateSubscriptions < ActiveRecord::Migration[7.2]
  def change
    create_table :subscriptions do |t|
      t.references :customer, null: false, foreign_key: true
      t.string :plan
      t.decimal :price
      t.string :status
      t.string :stripe_id
      t.decimal :referral_credits

      t.timestamps
    end
  end
end
