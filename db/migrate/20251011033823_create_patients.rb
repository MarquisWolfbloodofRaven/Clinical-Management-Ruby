class CreatePatients < ActiveRecord::Migration[8.0]
  def change
    create_table :patients do |t|
      t.string :name
      t.date :birth_date
      t.string :email
      t.string :phone
      t.text :address
      t.string :emergency_contact
      t.text :medical_notes

      t.timestamps
    end
  end
end
