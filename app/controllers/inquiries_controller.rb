class InquiriesController < ApplicationController
  def create
    @inquiry = Inquiry.new(inquiry_params)

    if @inquiry.save
      redirect_to root_path(enviado: 1, anchor: "contacto")
    else
      # La home se arma con varios bloques, así que se recarga entera
      # conservando el formulario con sus errores.
      cargar_home
      render "pages/home", status: :unprocessable_entity
    end
  end

  private

  def inquiry_params
    params.require(:inquiry).permit(:nombre, :email, :telefono, :destino, :mensaje)
  end

  def cargar_home
    @hero = HomeBlock["hero"]
    @about = HomeBlock["nosotros"]
    @benefits = HomeBlock["beneficios"]
    @featured = HomeBlock["destacados"]
    @categories = Category.ordenadas
    @trips = @featured.trips_seleccionados.presence || Trip.destacados.limit(3)
  end
end
