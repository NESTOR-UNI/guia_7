require 'rails_helper'

RSpec.describe Estudiante, type: :model do
  context "nombres" do
    # Validar presencia
    it { should validate_presence_of(:nombres) } 
    # Validar longitud máxima (ejemplo: 50 caracteres)
    it { should validate_length_of(:nombres).is_at_most(50) } 
    # Validar formato (solo letras, sin números)
    it { should_not allow_value("Juan123").for(:nombres) } 
    it { should allow_value("Juan").for(:nombres) }
  end
end