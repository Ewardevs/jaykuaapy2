module Admin
  class SettingsController < BaseController
    before_action { nav_section "settings" }

    def show
      @setting = SiteSetting.current
      @tab = params[:tab].presence || "datos"
      @inquiries = Inquiry.recientes
    end

    def update
      SiteSetting.current.update!(setting_params)
      redirect_to admin_settings_path(tab: params[:tab]), notice: "Configuración guardada"
    end

    private

    def setting_params
      params.require(:site_setting).permit(:telefono, :whatsapp, :email, :direccion,
                                           :horarios, :instagram, :facebook, :legales)
    end
  end
end
