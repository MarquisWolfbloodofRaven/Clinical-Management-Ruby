FactoryBot.define do
  factory :patient do
    name { Faker::Name.name }
    birth_date { Faker::Date.birthday(min_age: 18, max_age: 90) }
    email { Faker::Internet.unique.email }
    # Generate an international-like phone number that matches the model regex
    phone { 
      country_code = "+55"
      number = Array.new(11) { rand(0..9) }.join
      "#{country_code}#{number}"
    }
    address { Faker::Address.full_address }
    emergency_contact { Faker::PhoneNumber.phone_number }
    medical_notes { Faker::Lorem.paragraph }
  end
end