json.extract! doctor, :id, :name, :specialty, :license_number, :email, :phone, :available, :created_at, :updated_at
json.url doctor_url(doctor, format: :json)
