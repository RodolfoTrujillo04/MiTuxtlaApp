
import SwiftUI
import FirebaseFirestore

struct AdminLugaresView: View {
    
    @State private var lugares: [Lugar] = []
    
    @State private var nombre = ""
    @State private var descripcion = ""
    @State private var imagen = ""
    @State private var estrellas = ""
    @State private var categoria = ""
    @State private var mapa = ""
    
    @State private var editandoID: String? = nil
    @State private var mensaje = ""
    
    @State private var textoBusqueda = ""
    @State private var filtroCategoria = "Todo"
    
    @State private var mostrarAlertaEliminar = false
    @State private var lugarAEliminar: Lugar? = nil
    
    private let db = Firestore.firestore()
    
    var categorias: [String] {
        let categoriasUnicas = Set(lugares.map { $0.categoria })
        return ["Todo"] + categoriasUnicas.sorted()
    }
    
    var lugaresFiltrados: [Lugar] {
        let porCategoria: [Lugar]
        
        if filtroCategoria == "Todo" {
            porCategoria = lugares
        } else {
            porCategoria = lugares.filter {
                $0.categoria == filtroCategoria
            }
        }
        
        if textoBusqueda.isEmpty {
            return porCategoria
        } else {
            return porCategoria.filter {
                $0.nombre.localizedCaseInsensitiveContains(textoBusqueda) ||
                $0.descripcion.localizedCaseInsensitiveContains(textoBusqueda) ||
                $0.categoria.localizedCaseInsensitiveContains(textoBusqueda)
            }
        }
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                Text(editandoID == nil ? "Agregar lugar" : "Editar lugar")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                VStack(spacing: 12) {
                    campo("Nombre", text: $nombre)
                    campo("Descripción", text: $descripcion)
                    campo("URL imagen", text: $imagen)
                    campo("Estrellas", text: $estrellas)
                    campo("Categoría", text: $categoria)
                    campo("Link Google Maps", text: $mapa)
                    
                    Button(action: {
                        guardarLugar()
                    }) {
                        Text(editandoID == nil ? "GUARDAR LUGAR" : "ACTUALIZAR LUGAR")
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
                    
                    Text("Lugares registrados")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                        
                        TextField("Buscar por nombre, categoría o descripción", text: $textoBusqueda)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled(true)
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(15)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            ForEach(categorias, id: \.self) { cat in
                                Button(action: {
                                    filtroCategoria = cat
                                }) {
                                    Text(cat)
                                        .font(.caption)
                                        .fontWeight(.bold)
                                        .foregroundColor(filtroCategoria == cat ? .white : .black)
                                        .padding(.horizontal, 14)
                                        .padding(.vertical, 8)
                                        .background(
                                            filtroCategoria == cat
                                            ? Color.orange
                                            : Color.white
                                        )
                                        .cornerRadius(15)
                                }
                            }
                        }
                    }
                    
                    Text("Resultados: \(lugaresFiltrados.count)")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.8))
                }
                .padding(.horizontal)
                
                VStack(spacing: 12) {
                    ForEach(lugaresFiltrados) { lugar in
                        HStack(spacing: 12) {
                            
                            AsyncImage(url: URL(string: lugar.imagen)) { image in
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
                                Text(lugar.nombre)
                                    .fontWeight(.bold)
                                    .lineLimit(1)
                                
                                Text(lugar.categoria)
                                    .font(.caption)
                                    .foregroundColor(.gray)
                                
                                Text("⭐ \(lugar.estrellas)")
                                    .font(.caption)
                            }
                            
                            Spacer()
                            
                            Button(action: {
                                cargarParaEditar(lugar)
                            }) {
                                Image(systemName: "pencil")
                                    .foregroundColor(.blue)
                                    .font(.title3)
                            }
                            
                            Button(action: {
                                lugarAEliminar = lugar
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
            obtenerLugares()
        }
        .navigationTitle("Lugares")
        .navigationBarTitleDisplayMode(.inline)
        .alert("¿Seguro que deseas eliminar este lugar?", isPresented: $mostrarAlertaEliminar) {
            Button("Cancelar", role: .cancel) {
                lugarAEliminar = nil
            }
            
            Button("Eliminar", role: .destructive) {
                if let lugar = lugarAEliminar {
                    eliminarLugar(lugar)
                }
                lugarAEliminar = nil
            }
        } message: {
            Text(lugarAEliminar?.nombre ?? "Este lugar se eliminará permanentemente.")
        }
    }
    
    func campo(_ placeholder: String, text: Binding<String>) -> some View {
        TextField(placeholder, text: text)
            .padding()
            .background(Color.gray.opacity(0.08))
            .cornerRadius(15)
    }
    
    func obtenerLugares() {
        db.collection("lugares").getDocuments { snapshot, error in
            if let error = error {
                print(error.localizedDescription)
                return
            }
            
            self.lugares = snapshot?.documents.compactMap { doc in
                let data = doc.data()
                
                return Lugar(
                    id: doc.documentID,
                    nombre: data["nombre"] as? String ?? "",
                    descripcion: data["descripcion"] as? String ?? "",
                    imagen: data["imagen"] as? String ?? "",
                    estrellas: data["estrellas"] as? Int ?? 0,
                    categoria: data["categoria"] as? String ?? "",
                    mapa: data["mapa"] as? String ?? ""
                )
            } ?? []
        }
    }
    
    func guardarLugar() {
        if nombre.isEmpty || descripcion.isEmpty || imagen.isEmpty || estrellas.isEmpty || categoria.isEmpty || mapa.isEmpty {
            mensaje = "Completa todos los campos ⚠️"
            return
        }
        
        let estrellasInt = Int(estrellas) ?? 0
        
        let data: [String: Any] = [
            "nombre": nombre,
            "descripcion": descripcion,
            "imagen": imagen,
            "estrellas": estrellasInt,
            "categoria": categoria,
            "mapa": mapa
        ]
        
        if let id = editandoID {
            db.collection("lugares").document(id).updateData(data) { error in
                if let error = error {
                    mensaje = error.localizedDescription
                    return
                }
                
                mensaje = "Lugar actualizado ✅"
                limpiarFormulario()
                obtenerLugares()
            }
        } else {
            db.collection("lugares").addDocument(data: data) { error in
                if let error = error {
                    mensaje = error.localizedDescription
                    return
                }
                
                mensaje = "Lugar guardado ✅"
                limpiarFormulario()
                obtenerLugares()
            }
        }
    }
    
    func cargarParaEditar(_ lugar: Lugar) {
        editandoID = lugar.id
        nombre = lugar.nombre
        descripcion = lugar.descripcion
        imagen = lugar.imagen
        estrellas = "\(lugar.estrellas)"
        categoria = lugar.categoria
        mapa = lugar.mapa
        mensaje = ""
    }
    
    func eliminarLugar(_ lugar: Lugar) {
        db.collection("lugares").document(lugar.id).delete { error in
            if let error = error {
                mensaje = error.localizedDescription
                return
            }
            
            mensaje = "Lugar eliminado 🗑️"
            obtenerLugares()
        }
    }
    
    func limpiarFormulario() {
        editandoID = nil
        nombre = ""
        descripcion = ""
        imagen = ""
        estrellas = ""
        categoria = ""
        mapa = ""
    }
}
