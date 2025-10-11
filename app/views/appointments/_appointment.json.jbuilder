json.extract! appointment, :id, :patient_id, :doctor_id, :appointment_date, :status, :notes, :created_at, :updated_at
json.url appointment_url(appointment, format: :json)
