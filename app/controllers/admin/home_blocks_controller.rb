module Admin
  class HomeBlocksController < BaseController
    before_action { nav_section "home" }

    def index
      @blocks = HomeBlock.ordenados
      @trips = Trip.publicados.order(:titulo)
    end

    def update
      block = HomeBlock.find(params[:id])
      block.update!(block_params)
      redirect_to admin_home_blocks_path, notice: "Bloque \"#{block.tipo}\" actualizado"
    end

    private

    def block_params
      permitidos = params.require(:home_block).permit(:titulo, :subtitulo, :texto, :boton, :imagen, seleccion: [])
      permitidos[:seleccion] = Array(permitidos[:seleccion]).reject(&:blank?).map(&:to_i) if permitidos.key?(:seleccion)
      permitidos
    end
  end
end
