class CreateDoctors < ActiveRecord::Migration[8.0]
  def change
    create_table :doctors do |t|
      t.string :name
      t.string :specialty
      t.string :license_number
      t.string :email
      t.string :phone
      t.boolean :available

      t.timestamps
    end
  end
end
