#set page(
  header: {
    // Grid para el contenido del encabezado
    grid(
      columns: (1fr, 3fr, 1fr), // <-- CAMBIO AQUÍ
      align: (left, center, right),
      image("logo.jpeg", height: 3em),
      text(weight: "bold")[
        INSTITUTO POLITÉCNICO NACIONAL
        Unidad Profesional Interdisciplinaria de
        Ingeniería, Campus Tlaxcala
      ],
      image("UPIIT.png", height: 3em),
    )
    // Línea separadora
    line(length: 100%, stroke: 0.5pt)
    v(1em) // Espacio vertical entre la línea y el contenido
  }
)

// Contenido de ejemplo
#lorem(200)