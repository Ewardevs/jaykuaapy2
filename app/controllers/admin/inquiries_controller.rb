module Admin
  class InquiriesController < BaseController
    def update
      inquiry = Inquiry.find(params[:id])
      inquiry.update!(estado: "atendido")
      redirect_to admin_settings_path(tab: "inquiries"), notice: "Consulta marcada como atendida"
    end

    def destroy
      Inquiry.find(params[:id]).destroy
      redirect_to admin_settings_path(tab: "inquiries"), notice: "Consulta eliminada"
    end
  end
end
