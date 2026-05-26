
import SwiftUI
import FirebaseFirestore

struct AdminEventosView: View {
    
    @State private var eventos: [Evento] = []
    
    @State private var titulo = ""
    @State private var descripcion = ""
    @State private var imagen = ""
    @State private var fecha = ""
    @State private var lugar = ""
    @State private var fechaInicio = Date()
    @State private var fechaFin = Date()
    
    @State private var editandoID: String? = nil
    @State private var mensaje = ""
    
    @State private var textoBusqueda = ""
    @State private var filtroEstado = "Todos"
    
    @State private var mostrarAlertaEliminar = false
    @State private var eventoAEliminar: Evento? = nil
    
    private let db = Firestore.firestore()
    
    var eventosFiltrados: [Evento] {
        let ahora = Date()
        
        let porEstado: [Evento]
        
        switch filtroEstado {
        case "Próximos":
            porEstado = eventos.filter { $0.fechaInicio > ahora }
        case "Activos":
            porEstado = eventos.filter { $0.fechaInicio <= ahora && $0.fechaFin >= ahora }
        case "Finalizados":
            porEstado = eventos.filter { $0.fechaFin < ahora }
        default:
            porEstado = eventos
        }
        
        if textoBusqueda.isEmpty {
            return porEstado
        } else {
            return porEstado.filter {
                $0.titulo.localizedCaseInsensitiveContains(textoBusqueda) ||
                $0.descripcion.localizedCaseInsensitiveContains(textoBusqueda) ||
                $0.lugar.localizedCaseInsensitiveContains(textoBusqueda) ||
                $0.fecha.localizedCaseInsensitiveContains(textoBusqueda)
            }
        }
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                Text(editandoID == nil ? "Agregar evento" : "Editar evento")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                VStack(spacing: 12) {
                    campo("Título", text: $titulo)
                    campo("Descripción", text: $descripcion)
                    campo("URL imagen", text: $imagen)
                    campo("Fecha visible Ej: 20 junio 2026", text: $fecha)
                    campo("Lugar", text: $lugar)
                    
                    DatePicker("Inicio", selection: $fechaInicio)
                        .datePickerStyle(.compact)
                    
                    DatePicker("Fin", selection: $fechaFin)
                        .datePickerStyle(.compact)
                    
                    Button(action: {
                        guardarEvento()
                    }) {
                        Text(editandoID == nil ? "GUARDAR EVENTO" : "ACTUALIZAR EVENTO")
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(editandoID == nil ? Color.orange : Color.blue)
                            .cornerRadius(15)
                    }
                    
                    if editandoID != nil {
                        Button(action: {
                            limpiarFormulario()
                        }) {
                            Text("Cancelar edición")
                                .foregroundColor(.red)
                                .fontWeight(.bold)
                        }
                    }
                    
                    if !mensaje.isEmpty {
                        Text(mensaje)
                            .font(.footnote)
                            .foregroundColor(.green)
                    }
                }
                .padding()
                .background(Color.white)
                .cornerRadius(25)
                .padding(.horizontal)
                
                VStack(alignment: .leading, spacing: 12) {
                    
                    Text("Eventos registrados")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                        
                        TextField("Buscar por título, lugar, fecha o descripción", text: $textoBusqueda)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled(true)
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(15)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            filtroButton("Todos")
                            filtroButton("Próximos")
                            filtroButton("Activos")
                            filtroButton("Finalizados")
                        }
                    }
                    
                    Text("Resultados: \(eventosFiltrados.count)")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.8))
                }
                .padding(.horizontal)
                
                VStack(spacing: 12) {
                    ForEach(eventosFiltrados) { evento in
                        HStack(spacing: 12) {
                            
                            AsyncImage(url: URL(string: evento.imagen)) { image in
                                image
                                    .resizable()
                                    .scaledToFill()
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(width: 70, height: 60)
                            .clipped()
                            .cornerRadius(10)
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(evento.titulo)
                                    .fontWeight(.bold)
                                    .lineLimit(1)
                                
                                Text(evento.fecha)
                                    .font(.caption)
                                    .foregroundColor(.gray)
                                
                                Text(evento.lugar)
                                    .font(.caption)
                                    .foregroundColor(.gray)
                                    .lineLimit(1)
                                
                                Text(estadoEvento(evento))
                                    .font(.caption2)
                                    .fontWeight(.bold)
                                    .foregroundColor(colorEstado(evento))
                            }
                            
                            Spacer()
                            
                            Button(action: {
                                cargarParaEditar(evento)
                            }) {
                                Image(systemName: "pencil")
                                    .foregroundColor(.blue)
                                    .font(.title3)
                            }
                            
                            Button(action: {
                                eventoAEliminar = evento
                                mostrarAlertaEliminar = true
                            }) {
                                Image(systemName: "trash")
                                    .foregroundColor(.red)
                                    .font(.title3)
                            }
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(18)
                        .padding(.horizontal)
                    }
                }
            }
            .padding(.vertical)
        }
        .background(Color(red: 0.18, green: 0.45, blue: 0.25))
        .onAppear {
            obtenerEventos()
        }
        .navigationTitle("Eventos")
        .navigationBarTitleDisplayMode(.inline)
        .alert("¿Seguro que deseas eliminar este evento?", isPresented: $mostrarAlertaEliminar) {
            Button("Cancelar", role: .cancel) {
                eventoAEliminar = nil
            }
            
            Button("Eliminar", role: .destructive) {
                if let evento = eventoAEliminar {
                    eliminarEvento(evento)
                }
                eventoAEliminar = nil
            }
        } message: {
            Text(eventoAEliminar?.titulo ?? "Este evento se eliminará permanentemente.")
        }
    }
    
    func campo(_ placeholder: String, text: Binding<String>) -> some View {
        TextField(placeholder, text: text)
            .padding()
            .background(Color.gray.opacity(0.08))
            .cornerRadius(15)
    }
    
    func filtroButton(_ titulo: String) -> some View {
        Button(action: {
            filtroEstado = titulo
        }) {
            Text(titulo)
                .font(.caption)
                .fontWeight(.bold)
                .foregroundColor(filtroEstado == titulo ? .white : .black)
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(filtroEstado == titulo ? Color.orange : Color.white)
                .cornerRadius(15)
        }
    }
    
    func estadoEvento(_ evento: Evento) -> String {
        let ahora = Date()
        
        if evento.fechaInicio > ahora {
            return "Próximo"
        } else if evento.fechaInicio <= ahora && evento.fechaFin >= ahora {
            return "Activo"
        } else {
            return "Finalizado"
        }
    }
    
    func colorEstado(_ evento: Evento) -> Color {
        let estado = estadoEvento(evento)
        
        if estado == "Próximo" {
            return .blue
        } else if estado == "Activo" {
            return .green
        } else {
            return .red
        }
    }
    
    func obtenerEventos() {
        db.collection("eventos").getDocuments { snapshot, error in
            if let error = error {
                print(error.localizedDescription)
                return
            }
            
            self.eventos = snapshot?.documents.compactMap { doc in
                let data = doc.data()
                
                let inicioTimestamp = data["fechaInicio"] as? Timestamp
                let finTimestamp = data["fechaFin"] as? Timestamp
                
                return Evento(
                    id: doc.documentID,
                    titulo: data["titulo"] as? String ?? "",
                    descripcion: data["descripcion"] as? String ?? "",
                    imagen: data["imagen"] as? String ?? "",
                    fecha: data["fecha"] as? String ?? "",
                    lugar: data["lugar"] as? String ?? "",
                    fechaInicio: inicioTimestamp?.dateValue() ?? Date(),
                    fechaFin: finTimestamp?.dateValue() ?? Date()
                )
            } ?? []
        }
    }
    
    func guardarEvento() {
        if titulo.isEmpty || descripcion.isEmpty || imagen.isEmpty || fecha.isEmpty || lugar.isEmpty {
            mensaje = "Completa todos los campos ⚠️"
            return
        }
        
        if fechaFin <= fechaInicio {
            mensaje = "La fecha de fin debe ser después del inicio ⚠️"
            return
        }
        
        let data: [String: Any] = [
            "titulo": titulo,
            "descripcion": descripcion,
            "imagen": imagen,
            "fecha": fecha,
            "lugar": lugar,
            "fechaInicio": Timestamp(date: fechaInicio),
            "fechaFin": Timestamp(date: fechaFin)
        ]
        
        if let id = editandoID {
            db.collection("eventos").document(id).updateData(data) { error in
                if let error = error {
                    mensaje = error.localizedDescription
                    return
                }
                
                mensaje = "Evento actualizado ✅"
                limpiarFormulario()
                obtenerEventos()
            }
        } else {
            db.collection("eventos").addDocument(data: data) { error in
                if let error = error {
                    mensaje = error.localizedDescription
                    return
                }
                
                mensaje = "Evento guardado ✅"
                limpiarFormulario()
                obtenerEventos()
            }
        }
    }
    
    func cargarParaEditar(_ evento: Evento) {
        editandoID = evento.id
        titulo = evento.titulo
        descripcion = evento.descripcion
        imagen = evento.imagen
        fecha = evento.fecha
        lugar = evento.lugar
        fechaInicio = evento.fechaInicio
        fechaFin = evento.fechaFin
        mensaje = ""
    }
    
    func eliminarEvento(_ evento: Evento) {
        db.collection("eventos").document(evento.id).delete { error in
            if let error = error {
                mensaje = error.localizedDescription
                return
            }
            
            mensaje = "Evento eliminado 🗑️"
            obtenerEventos()
        }
    }
    
    func limpiarFormulario() {
        editandoID = nil
        titulo = ""
        descripcion = ""
        imagen = ""
        fecha = ""
        lugar = ""
        fechaInicio = Date()
        fechaFin = Date()
    }
}
