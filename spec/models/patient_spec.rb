require 'rails_helper'

RSpec.describe Patient, type: :model do
  let(:patient) { build(:patient) }

  describe 'validações' do
    it 'é válido com atributos válidos' do
      expect(patient).to be_valid
    end

    it 'é inválido sem nome' do
      patient.name = nil
      expect(patient).not_to be_valid
    end

    it 'é inválido sem email' do
      patient.email = nil
      expect(patient).not_to be_valid
    end

    it 'é inválido com email duplicado' do
      create(:patient, email: 'teste@email.com')
      patient.email = 'teste@email.com'
      expect(patient).not_to be_valid
    end

    it 'é inválido com data de nascimento no futuro' do
      patient.birth_date = Date.today + 1.day
      expect(patient).not_to be_valid
    end
  end

  describe 'associações' do
    it { should have_many(:appointments) }
    it { should have_many(:doctors).through(:appointments) }
  end
end