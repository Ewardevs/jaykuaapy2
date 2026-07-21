module Admin
  class DashboardController < BaseController
    def show
      nav_section "dashboard"
      @trips = Trip.all
      @recent_trips = Trip.recientes.includes(:category).limit(5)
      @inquiries = Inquiry.all
    end
  end
end
