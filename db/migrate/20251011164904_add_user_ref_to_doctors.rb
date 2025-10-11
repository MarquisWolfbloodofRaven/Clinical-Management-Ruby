class AddUserRefToDoctors < ActiveRecord::Migration[8.0]
  def change
    # Allow NULL for existing records; backfill user_id and enforce NOT NULL in a
    # follow-up migration to avoid failing on existing data.
    add_reference :doctors, :user, null: true, foreign_key: true
  end
end
