json.extract! patient, :id, :name, :birth_date, :email, :phone, :address, :emergency_contact, :medical_notes, :created_at, :updated_at
json.url patient_url(patient, format: :json)
