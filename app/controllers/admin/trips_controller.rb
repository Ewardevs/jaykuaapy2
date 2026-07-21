module Admin
  class TripsController < BaseController
    before_action :set_trip, only: %i[edit update destroy duplicate toggle_activo toggle_estado]
    before_action { nav_section "trips" }

    def index
      @categories = Category.ordenadas
      @trips = filtrar(Trip.includes(:category))
      @total = Trip.count
    end

    def new
      @trip = Trip.new(estado: "borrador", activo: true, moneda: "Gs.", desde: true)
      @categories = Category.ordenadas
      render :form
    end

    def edit
      @categories = Category.ordenadas
      render :form
    end

    def create
      @trip = Trip.new(trip_params)
      return redirect_to admin_trips_path, notice: mensaje_guardado(@trip) if @trip.save

      @categories = Category.ordenadas
      render :form, status: :unprocessable_entity
    end

    def update
      return redirect_to admin_trips_path, notice: mensaje_guardado(@trip) if @trip.update(trip_params)

      @categories = Category.ordenadas
      render :form, status: :unprocessable_entity
    end

    def destroy
      @trip.destroy
      redirect_to admin_trips_path, notice: "Viaje eliminado"
    end

    def duplicate
      copia = @trip.dup
      copia.update!(titulo: "#{@trip.titulo} (copia)", estado: "borrador", destacado: false)
      redirect_to admin_trips_path, notice: "Viaje duplicado"
    end

    def toggle_activo
      @trip.update!(activo: !@trip.activo)
      redirect_back fallback_location: admin_trips_path
    end

    def toggle_estado
      @trip.update!(estado: @trip.publicado? ? "borrador" : "publicado")
      redirect_back fallback_location: admin_trips_path
    end

    private

    def set_trip
      @trip = Trip.find(params[:id])
    end

    def filtrar(scope)
      scope = scope.where("titulo LIKE ?", "%#{params[:q]}%") if params[:q].present?
      scope = scope.where(category_id: params[:category_id]) if params[:category_id].present?
      scope = scope.where(estado: params[:estado]) if params[:estado].present?

      case params[:orden]
      when "precio"     then scope.order(:precio)
      when "alfabetico" then scope.order(:titulo)
      else scope.recientes
      end
    end

    def mensaje_guardado(trip)
      trip.publicado? ? "Viaje publicado" : "Borrador guardado"
    end

    # Las listas llegan del form como hashes indexados; se limpian los vacíos
    # antes de guardarlas como JSON.
    def trip_params
      permitidos = params.require(:trip).permit(
        :titulo, :category_id, :destino, :precio, :moneda, :desde, :dias, :noches, :cupos,
        :estado, :activo, :destacado, :desc_corta, :desc_larga, :portada,
        fechas: [], incluye: [], no_incluye: [], galeria: [], itinerario: [ :dia, :texto ]
      )

      %i[fechas incluye no_incluye galeria].each do |campo|
        permitidos[campo] = Array(permitidos[campo]).map(&:to_s).reject(&:blank?) if permitidos.key?(campo)
      end

      if permitidos.key?(:itinerario)
        permitidos[:itinerario] = Array(permitidos[:itinerario])
          .map { |d| { "dia" => d[:dia].to_i, "texto" => d[:texto].to_s } }
          .reject { |d| d["texto"].blank? }
          .each_with_index.map { |d, i| d.merge("dia" => i + 1) }
      end

      permitidos
    end
  end
end
