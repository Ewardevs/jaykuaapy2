module Admin
  class BaseController < ApplicationController
    layout "admin"

    # Protección mínima para que el panel no quede abierto. Reemplazar por
    # autenticación real (Rails 8 `generate authentication`) antes de producción.
    http_basic_authenticate_with(
      name: ENV.fetch("ADMIN_USER", "admin"),
      password: ENV.fetch("ADMIN_PASSWORD", "jaikuaapy")
    )

    helper_method :nav_section

    private

    # La sección activa la consume el sidebar; no es content_for porque se
    # define en el controller, antes de que exista el view context.
    def nav_section(section = nil)
      @nav_section = section if section
      @nav_section
    end
  end
end
