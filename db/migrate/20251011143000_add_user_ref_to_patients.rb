class AddUserRefToPatients < ActiveRecord::Migration[8.0]
  def change
    # Add a nullable user reference to patients so users can own patient profiles.
    # Keep null: true to avoid failing on existing records; backfill later if desired.
    add_reference :patients, :user, null: true, foreign_key: true, index: true
  end
end
