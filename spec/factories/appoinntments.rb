FactoryBot.define do
  factory :appointment do
    patient
    doctor
    appointment_date { DateTime.now + 1.day }
    status { 'agendada' }
    notes { Faker::Lorem.sentence }
  end
end