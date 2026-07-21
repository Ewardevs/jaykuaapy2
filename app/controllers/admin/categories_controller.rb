module Admin
  class CategoriesController < BaseController
    before_action :set_category, only: %i[edit update destroy]
    before_action { nav_section "categories" }

    def index
      @categories = Category.ordenadas
      @counts = Trip.group(:category_id).count
    end

    def new
      @category = Category.new(orden: (Category.maximum(:orden) || 0) + 1)
      render :form
    end

    def edit
      render :form
    end

    def create
      @category = Category.new(category_params)
      return redirect_to admin_categories_path, notice: "Categoría creada" if @category.save

      render :form, status: :unprocessable_entity
    end

    def update
      return redirect_to admin_categories_path, notice: "Categoría actualizada" if @category.update(category_params)

      render :form, status: :unprocessable_entity
    end

    def destroy
      @category.destroy
      redirect_to admin_categories_path, notice: "Categoría eliminada"
    end

    private

    def set_category
      @category = Category.find(params[:id])
    end

    def category_params
      params.require(:category).permit(:nombre, :slug, :orden, :imagen, :pais, :descripcion)
    end
  end
end
