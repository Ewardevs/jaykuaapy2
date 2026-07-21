class CreateAdminSchema < ActiveRecord::Migration[8.1]
  def change
    create_table :categories do |t|
      t.string  :nombre, null: false
      t.string  :slug, null: false
      t.integer :orden, null: false, default: 1
      t.string  :imagen
      t.string  :pais
      t.text    :descripcion
      t.timestamps
    end
    add_index :categories, :slug, unique: true

    create_table :trips do |t|
      t.string     :titulo, null: false
      t.references :category, foreign_key: true
      t.string     :destino
      t.decimal    :precio, precision: 14, scale: 2, default: 0
      t.string     :moneda, null: false, default: "Gs."
      t.boolean    :desde, null: false, default: true
      t.integer    :dias
      t.integer    :noches
      t.integer    :cupos
      t.string     :estado, null: false, default: "borrador"
      t.boolean    :activo, null: false, default: true
      t.boolean    :destacado, null: false, default: false
      t.text       :desc_corta
      t.text       :desc_larga
      t.integer    :portada, null: false, default: 0
      t.json       :fechas
      t.json       :itinerario
      t.json       :incluye
      t.json       :no_incluye
      t.json       :galeria
      t.timestamps
    end
    add_index :trips, [ :estado, :activo ]

    create_table :home_blocks do |t|
      t.string  :clave, null: false
      t.string  :tipo
      t.string  :titulo
      t.string  :subtitulo
      t.text    :texto
      t.string  :boton
      t.string  :imagen
      t.json    :seleccion
      t.integer :orden, null: false, default: 0
      t.timestamps
    end
    add_index :home_blocks, :clave, unique: true

    create_table :media do |t|
      t.string  :nombre
      t.string  :url
      t.string  :alt
      t.integer :w
      t.integer :h
      t.timestamps
    end

    create_table :inquiries do |t|
      t.string :nombre
      t.string :email
      t.string :telefono
      t.string :destino
      t.text   :mensaje
      t.string :estado, null: false, default: "nuevo"
      t.timestamps
    end
    add_index :inquiries, :estado

    create_table :site_settings do |t|
      t.string :telefono
      t.string :whatsapp
      t.string :email
      t.string :direccion
      t.string :horarios
      t.string :instagram
      t.string :facebook
      t.text   :legales
      t.timestamps
    end
  end
end
