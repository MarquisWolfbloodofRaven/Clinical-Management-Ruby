# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# Limpar dados existentes
puts "Limpando dados existentes..."
Appointment.destroy_all
Patient.destroy_all
Doctor.destroy_all
User.destroy_all

puts "Criando usuários..."

# Criar admin
admin_user = User.create!(
  email: 'admin@clinica.com',
  password: '123456',
  password_confirmation: '123456',
  name: 'Administrador',
  role: 'admin'
)

# Criar médicos como users
doctor_user = User.create!(
  email: 'dra.silva@clinica.com',
  password: '123456',
  password_confirmation: '123456',
  name: 'Dra. Maria Silva',
  role: 'doctor'
)

# Criar um paciente como user
patient_user = User.create!(
  email: 'carlos@email.com',
  password: '123456',
  password_confirmation: '123456',
  name: 'Carlos Oliveira',
  role: 'patient'
)

puts "Criando médicos..."

doctors = [
  {
    name: 'Dra. Maria Silva',
    specialty: 'Cardiologia',
    license_number: 'CRM-SP12345',
    email: 'dra.silva@clinica.com',
    phone: '(11) 9999-8888',
    available: true
  },
  {
    name: 'Dr. João Santos',
    specialty: 'Ortopedia',
    license_number: 'CRM-SP67890',
    email: 'dr.santos@clinica.com',
    phone: '(11) 9777-6666',
    available: true
  },
  {
    name: 'Dra. Ana Costa',
    specialty: 'Pediatria',
    license_number: 'CRM-SP54321',
    email: 'dra.costa@clinica.com',
    phone: '(11) 9555-4444',
    available: false
  }
]

doctors.each do |doctor_data|
  Doctor.create!(doctor_data)
  puts "Médico criado: #{doctor_data[:name]}"
end

puts "Criando pacientes..."

patients = [
  {
    name: 'Carlos Oliveira',
    birth_date: '1985-03-15',
    email: 'carlos@email.com',
    phone: '(11) 9444-3333',
    address: 'Rua das Flores, 123 - São Paulo, SP',
    emergency_contact: '(11) 9333-2222 (Maria)',
    medical_notes: 'Alergia a penicilina'
  },
  {
    name: 'Fernanda Lima',
    birth_date: '1990-07-22',
    email: 'fernanda@email.com',
    phone: '(11) 9222-1111',
    address: 'Av. Paulista, 1000 - São Paulo, SP',
    emergency_contact: '(11) 9111-0000 (José)',
    medical_notes: 'Hipertensa, controle mensal necessário'
  },
  {
    name: 'Roberto Alves',
    birth_date: '1978-11-30',
    email: 'roberto@email.com',
    phone: '(11) 9000-9999',
    address: 'Rua Augusta, 500 - São Paulo, SP',
    emergency_contact: '(11) 9888-7777 (Sandra)',
    medical_notes: 'Diabético, faz uso de insulina'
  }
]

patients.each do |patient_data|
  Patient.create!(patient_data)
  puts "Paciente criado: #{patient_data[:name]}"
end

puts "Criando consultas..."

# Criar algumas consultas
doctor1 = Doctor.first
doctor2 = Doctor.second
patient1 = Patient.first
patient2 = Patient.second

appointments = [
  {
    patient: patient1,
    doctor: doctor1,
    appointment_date: DateTime.now + 1.day,
    status: 'agendada',
    notes: 'Consulta de rotina - checkup cardíaco'
  },
  {
    patient: patient2,
    doctor: doctor2,
    appointment_date: DateTime.now + 2.days,
    status: 'agendada',
    notes: 'Avaliação pós-cirúrgica'
  },
  {
    patient: patient1,
    doctor: doctor1,
    appointment_date: DateTime.now - 1.day,
    status: 'realizada',
    notes: 'Paciente relatou melhora nos sintomas'
  }
]

appointments.each do |appointment_data|
  Appointment.create!(appointment_data)
  puts "Consulta criada: #{appointment_data[:patient].name} com #{appointment_data[:doctor].name}"
end

puts ""
puts "=" * 50
puts "SEED FINALIZADO COM SUCESSO! 🎉"
puts "=" * 50
puts "- #{User.count} usuários criados"
puts "- #{Doctor.count} médicos criados"
puts "- #{Patient.count} pacientes criados"
puts "- #{Appointment.count} consultas criadas"

puts ""
puts "🔑 CREDENCIAIS DE ACESSO:"
puts "Admin: admin@clinica.com / 123456"
puts "Médico: dra.silva@clinica.com / 123456"
puts "Paciente: carlos@email.com / 123456"
puts ""
puts "📍 URLs:"
puts "Aplicação: http://localhost:3000"
puts "Login: http://localhost:3000/users/sign_in"