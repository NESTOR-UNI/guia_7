class Estudiante < ApplicationRecord
  # 1. Validar Presencia de todos los campos
  # (Se puede hacer en una sola línea o por separado)
  validates :nombres, :apellidos, :carrera, :carnet, presence: true

  # 2. Validar Unicidad y Formato del Carnet
  validates :carnet, uniqueness: true
  validates_format_of :carnet, with: /\A[a-zA-Z0-9]{8}\z/, message: "debe tener 8 caracteres alfanuméricos"

  # 3. Validar Formato y Longitud de Nombres
  # La prueba que falló (3) exige que no acepte "Juan123", por lo tanto solo debe aceptar letras y espacios.
  validates_format_of :nombres, with: /\A[a-zA-Z\s]+\z/

  # La prueba que falló (2) exige una longitud máxima de 50.
  validates :nombres, :apellidos, length: { maximum: 50 }
  
  # Validar longitud de Carrera (asumiendo un límite razonable)
  validates :carrera, length: { maximum: 100 }
end