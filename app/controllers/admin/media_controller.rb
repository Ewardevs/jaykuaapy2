module Admin
  class MediaController < BaseController
    before_action { nav_section "media" }

    def index
      @media = Medium.recientes
      @media = @media.where("nombre LIKE :q OR alt LIKE :q", q: "%#{params[:q]}%") if params[:q].present?
    end

    def create
      Medium.create!(medium_params)
      redirect_to admin_media_path, notice: "Imagen agregada"
    end

    def update
      Medium.find(params[:id]).update!(medium_params)
      redirect_to admin_media_path, notice: "Imagen actualizada"
    end

    def destroy
      Medium.find(params[:id]).destroy
      redirect_to admin_media_path, notice: "Imagen eliminada"
    end

    private

    def medium_params
      params.require(:medium).permit(:nombre, :url, :alt, :w, :h)
    end
  end
end
