FactoryBot.define do
  factory :doctor do
    name { Faker::Name.name }
    specialty { ['Cardiologia', 'Ortopedia', 'Pediatria', 'Dermatologia'].sample }
    license_number { "CRM-SP#{Faker::Number.unique.number(digits: 6)}" }
    email { Faker::Internet.unique.email }
    phone { Faker::PhoneNumber.phone_number }
    available { true }
  end
end