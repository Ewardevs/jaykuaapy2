# Contenido inicial: datos del proyecto de diseño (admin-data.jsx) + textos de la home.

puts "Sembrando categorías…"
categorias = {
  "paraguay" => { nombre: "Paraguay", orden: 1, pais: "Paraguay",
                  descripcion: "Naturaleza salvaje, historia jesuítica y playas sobre el río.",
                  imagen: "https://images.unsplash.com/photo-1583531352515-8884af319dc1?w=900&q=80&auto=format&fit=crop" },
  "exterior" => { nombre: "Exterior", orden: 2, pais: "Internacional",
                  descripcion: "Cataratas, playas del Caribe y la Patagonia argentina.",
                  imagen: "https://images.unsplash.com/photo-1500835556837-99ac94a94552?w=900&q=80&auto=format&fit=crop" },
  "aereos"   => { nombre: "Aéreos", orden: 3, pais: "Internacional",
                  descripcion: "Paquetes con vuelo incluido y traslados desde el aeropuerto.",
                  imagen: "" },
  "terrestres" => { nombre: "Terrestres", orden: 4, pais: "Paraguay",
                    descripcion: "Salidas en bus súper cómodo desde Multiplaza, Asunción.",
                    imagen: "" }
}

categorias.each do |slug, attrs|
  Category.find_or_initialize_by(slug: slug).update!(attrs)
end

py = Category.find_by!(slug: "paraguay")
ex = Category.find_by!(slug: "exterior")

puts "Sembrando viajes…"
viajes = [
  { titulo: "Encantos de Iguazú", category: py, destino: "Puerto Iguazú", precio: 890_000, moneda: "Gs.",
    desde: true, dias: 4, noches: 3, cupos: 22, estado: "publicado", activo: true, destacado: true,
    fechas: [ "2026-08-14", "2026-09-04" ],
    desc_corta: "Cataratas, selva y compras en la Triple Frontera con bus semicama.",
    desc_larga: "Un clásico renovado: visitá las Cataratas del lado argentino y brasileño, disfrutá de free shop y descansá en hotel céntrico con desayuno incluido.",
    itinerario: [ { "dia" => 1, "texto" => "Salida desde Asunción en bus semicama con paradas técnicas." },
                  { "dia" => 2, "texto" => "Visita guiada a Cataratas lado argentino." },
                  { "dia" => 3, "texto" => "Día libre / compras en Ciudad del Este." },
                  { "dia" => 4, "texto" => "Regreso a Asunción." } ],
    incluye: [ "Transporte en bus semicama", "Alojamiento 3 noches", "Desayuno diario", "Seguro de viaje" ],
    no_incluye: [ "Almuerzos y cenas", "Entradas a parques", "Gastos personales" ],
    galeria: [ "https://images.unsplash.com/photo-1554306274-f23873d9a26c?w=900&q=80&auto=format&fit=crop",
               "https://images.unsplash.com/photo-1544551763-46a013bb70d5?w=900&q=80&auto=format&fit=crop" ] },
  { titulo: "Bariloche de Ensueño", category: ex, destino: "Bariloche, Argentina", precio: 320, moneda: "USD",
    desde: true, dias: 6, noches: 5, cupos: 15, estado: "publicado", activo: true, destacado: true,
    fechas: [ "2026-08-20" ],
    desc_corta: "Lagos, chocolate y montaña patagónica todo incluido.",
    desc_larga: "Seis días entre lagos color esmeralda, cerros nevados y las mejores chocolaterías de la Patagonia argentina.",
    itinerario: [ { "dia" => 1, "texto" => "Vuelo Asunción–Bariloche." }, { "dia" => 2, "texto" => "Circuito Chico." },
                  { "dia" => 3, "texto" => "Cerro Catedral." }, { "dia" => 4, "texto" => "Día libre." },
                  { "dia" => 5, "texto" => "Excursión a Villa La Angostura." }, { "dia" => 6, "texto" => "Regreso." } ],
    incluye: [ "Vuelos ida y vuelta", "Hotel 4★", "Traslados aeropuerto" ],
    no_incluye: [ "Comidas", "Excursiones opcionales" ],
    galeria: [ "https://images.unsplash.com/photo-1531065208531-4036c0dba3ca?w=900&q=80&auto=format&fit=crop" ] },
  { titulo: "Playas de Florianópolis", category: ex, destino: "Florianópolis, Brasil", precio: 690_000, moneda: "Gs.",
    desde: true, dias: 7, noches: 6, cupos: 30, estado: "publicado", activo: true, destacado: true,
    fechas: [ "2026-12-10", "2027-01-05" ],
    desc_corta: "La isla de la magia: playas, vida nocturna y buena gastronomía.",
    desc_larga: "Siete días recorriendo las mejores playas del sur de Brasil, con salidas nocturnas opcionales y tiempo libre para disfrutar.",
    itinerario: [ { "dia" => 1, "texto" => "Salida en bus cama desde Asunción." }, { "dia" => 2, "texto" => "Llegada y check-in." } ],
    incluye: [ "Bus cama", "Hotel frente al mar" ], no_incluye: [ "Comidas", "Paseos opcionales" ],
    galeria: [ "https://images.unsplash.com/photo-1544731612-de7f96afe55f?w=900&q=80&auto=format&fit=crop" ] },
  { titulo: "Salto del Guairá Express", category: py, destino: "Salto del Guairá", precio: 250_000, moneda: "Gs.",
    desde: false, dias: 2, noches: 1, cupos: 40, estado: "borrador", activo: false, destacado: false,
    fechas: [], desc_corta: "Escapada corta de fin de semana con compras y naturaleza.",
    desc_larga: "", itinerario: [], incluye: [], no_incluye: [], galeria: [] },
  { titulo: "Ruta Jesuítica", category: py, destino: "Misiones Jesuíticas", precio: 180_000, moneda: "Gs.",
    desde: true, dias: 3, noches: 2, cupos: 25, estado: "publicado", activo: true, destacado: false,
    fechas: [ "2026-09-12" ], desc_corta: "Historia y patrimonio: Trinidad, Jesús y San Cosme.",
    desc_larga: "Recorré el patrimonio jesuítico paraguayo con guías especializados en historia colonial.",
    itinerario: [ { "dia" => 1, "texto" => "Salida a Trinidad y Jesús." },
                  { "dia" => 2, "texto" => "San Cosme y observatorio astronómico." }, { "dia" => 3, "texto" => "Regreso." } ],
    incluye: [ "Bus turístico", "Guía especializado", "Entradas a ruinas" ], no_incluye: [ "Comidas" ],
    galeria: [ "https://images.unsplash.com/photo-1523482580672-f109ba8cb9be?w=900&q=80&auto=format&fit=crop" ] },
  { titulo: "Buenos Aires Cultural", category: ex, destino: "Buenos Aires, Argentina", precio: 210, moneda: "USD",
    desde: true, dias: 4, noches: 3, cupos: 18, estado: "borrador", activo: true, destacado: false,
    fechas: [ "2026-10-01" ], desc_corta: "Tango, arquitectura y gastronomía porteña.",
    desc_larga: "", itinerario: [], incluye: [ "Bus semicama", "Hotel céntrico" ],
    no_incluye: [ "Comidas", "Entradas a shows" ], galeria: [] }
]

viajes.each { |attrs| Trip.find_or_initialize_by(titulo: attrs[:titulo]).update!(attrs) }

puts "Sembrando bloques de la home…"
destacados = Trip.where(titulo: [ "Encantos de Iguazú", "Bariloche de Ensueño", "Playas de Florianópolis" ]).pluck(:id)

bloques = [
  { clave: "hero", tipo: "Hero", orden: 1,
    titulo: "Conocé Paraguay y el mundo con nosotros",
    subtitulo: "Viajes en bus súper cómodo a destinos nacionales e internacionales, con seguro de viaje, atención personalizada y recuerdos inolvidables. Salidas desde Multiplaza, Asunción.",
    boton: "Explorar destinos",
    imagen: "https://images.unsplash.com/photo-1472396961693-142e6e269027?w=2000&q=80&auto=format&fit=crop" },
  { clave: "nosotros", tipo: "Sobre nosotros", orden: 2,
    titulo: "Somos Jaikuaapy Viajes",
    texto: "Agencia habilitada por SENATUR con más de 10 años acompañando a paraguayos a conocer su país y el mundo, siempre con seguro de viaje incluido.",
    imagen: "https://images.unsplash.com/photo-1521737604893-d14cc237f11d?w=1200&q=80&auto=format&fit=crop" },
  { clave: "beneficios", tipo: "Por qué elegirnos", orden: 3,
    titulo: "Viajar tranquilo, sin sorpresas",
    texto: "Buses súper cómodos, salidas puntuales desde Multiplaza y un equipo disponible antes, durante y después del viaje.",
    imagen: "" },
  { clave: "destacados", tipo: "Viajes destacados", orden: 4,
    titulo: "Salidas listas para reservar",
    texto: "Cupos limitados, salidas con fecha confirmada desde Asunción. También armamos paquetes a tu medida.",
    imagen: "", seleccion: destacados }
]

bloques.each { |attrs| HomeBlock.find_or_initialize_by(clave: attrs[:clave]).update!(attrs) }

puts "Sembrando biblioteca de medios…"
[
  { nombre: "cataratas-iguazu.jpg", url: "https://images.unsplash.com/photo-1554306274-f23873d9a26c?w=900&q=80&auto=format&fit=crop", alt: "Cataratas del Iguazú", w: 1600, h: 1067 },
  { nombre: "bariloche-lago.jpg", url: "https://images.unsplash.com/photo-1531065208531-4036c0dba3ca?w=900&q=80&auto=format&fit=crop", alt: "Lago en Bariloche", w: 2000, h: 1333 },
  { nombre: "florianopolis-playa.jpg", url: "https://images.unsplash.com/photo-1544731612-de7f96afe55f?w=900&q=80&auto=format&fit=crop", alt: "Playa en Florianópolis", w: 1800, h: 1200 },
  { nombre: "trinidad-ruinas.jpg", url: "https://images.unsplash.com/photo-1523482580672-f109ba8cb9be?w=900&q=80&auto=format&fit=crop", alt: "Ruinas jesuíticas de Trinidad", w: 1600, h: 1067 },
  { nombre: "bus-turismo.jpg", url: "https://images.unsplash.com/photo-1544620347-c4fd4a3d5957?w=900&q=80&auto=format&fit=crop", alt: "Bus de turismo", w: 1600, h: 900 },
  { nombre: "asuncion-costanera.jpg", url: "https://images.unsplash.com/photo-1583531352515-8884af319dc1?w=900&q=80&auto=format&fit=crop", alt: "Costanera de Asunción", w: 2000, h: 1333 }
].each { |attrs| Medium.find_or_initialize_by(url: attrs[:url]).update!(attrs) }

puts "Sembrando consultas de ejemplo…"
[
  { nombre: "Laura Benítez", email: "laura.b@gmail.com", destino: "Bariloche de Ensueño", estado: "nuevo",
    mensaje: "Hola, quisiera saber si hay salida en septiembre y precio para 2 personas." },
  { nombre: "Carlos Insfrán", email: "cinsfran@hotmail.com", destino: "Encantos de Iguazú", estado: "nuevo",
    mensaje: "¿El bus tiene baño y aire acondicionado? Viajamos con niños." },
  { nombre: "Marta Ovelar", email: "martaov@gmail.com", destino: "Ruta Jesuítica", estado: "atendido",
    mensaje: "Necesito factura a nombre de empresa, ¿es posible?" },
  { nombre: "Diego Roa", email: "diego.roa@yahoo.com", destino: "Playas de Florianópolis", estado: "atendido",
    mensaje: "Quiero reservar para enero, ¿cómo sigo con la seña?" }
].each { |attrs| Inquiry.find_or_initialize_by(email: attrs[:email], mensaje: attrs[:mensaje]).update!(attrs) }

puts "Sembrando configuración del sitio…"
SiteSetting.current.update!(
  telefono: "+595 21 555 0199",
  whatsapp: "+595 981 234 567",
  email: "hola@jaikuaapyviajes.com.py",
  direccion: "Shopping Multiplaza, local 24, Asunción",
  horarios: "Lun a Vie 8:00–18:00 · Sáb 8:00–12:00",
  instagram: "@jaikuaapyviajes",
  facebook: "facebook.com/jaikuaapyviajes",
  legales: "Agencia de viajes habilitada por SENATUR. Los precios pueden variar sin previo aviso."
)

puts "Listo."
