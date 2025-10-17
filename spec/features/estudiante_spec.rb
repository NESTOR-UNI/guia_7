require 'rails_helper'

feature "Estudiante quiere interactuar con el CRUD" do
  scenario "1. Creación de un nuevo estudiante exitosamente" do
    visit new_estudiante_path
    
    fill_in "Nombres", :with => "Carlos"
    fill_in "Apellidos", :with => "Pérez"
    fill_in "Carrera", :with => "Ingeniería en Sistemas"
    fill_in "Carnet", :with => "20240001"
    
    click_button "Create Estudiante"
    
    # Comprueba que el mensaje de éxito se muestre
    expect(page).to have_text("Estudiante was successfully created")
    
    # Comprueba que el estudiante aparezca en la página de detalles
    expect(page).to have_content("20240001")
  end

  scenario "2. Regresar a la lista de estudiantes" do
    # Crea un registro en la base de datos para que haya algo que ver
    Estudiante.create!(nombres: "Ana", apellidos: "Gómez", carrera: "Derecho", carnet: "12345678")

    visit estudiantes_path
    
    # Navega a los detalles del estudiante
    click_link "Show" 
    
    # Vuelve al índice
    click_link "Back" 
    
    # Comprueba que estás de vuelta en la lista
    expect(page).to have_text("Estudiantes") 
    expect(page).to have_content("12345678")
  end
end