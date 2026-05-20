import Foundation
import FirebaseAuth
import FirebaseFirestore

class FavoritosViewModel: ObservableObject {
    
    @Published var favoritosIDs: [String] = []
    @Published var favoritos: [Lugar] = []
    
    private let db = Firestore.firestore()
    
    func obtenerFavoritos() {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        
        db.collection("usuarios")
            .document(uid)
            .collection("favoritos")
            .getDocuments { snapshot, error in
                
                if let error = error {
                    print("Error al obtener favoritos: \(error.localizedDescription)")
                    return
                }
                
                let documentos = snapshot?.documents ?? []
                
                self.favoritosIDs = documentos.map { $0.documentID }
                
                self.favoritos = documentos.compactMap { doc in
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
                }
            }
    }
    
    func esFavorito(_ lugar: Lugar) -> Bool {
        favoritosIDs.contains(lugar.id)
    }
    
    func cambiarFavorito(lugar: Lugar) {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        
        let ref = db.collection("usuarios")
            .document(uid)
            .collection("favoritos")
            .document(lugar.id)
        
        if esFavorito(lugar) {
            ref.delete { error in
                if error == nil {
                    self.favoritosIDs.removeAll { $0 == lugar.id }
                    self.favoritos.removeAll { $0.id == lugar.id }
                }
            }
        } else {
            ref.setData([
                "nombre": lugar.nombre,
                "descripcion": lugar.descripcion,
                "imagen": lugar.imagen,
                "categoria": lugar.categoria,
                "estrellas": lugar.estrellas,
                "fechaGuardado": Timestamp(date: Date()),
                "mapa": lugar.mapa
                
            ]) { error in
                if error == nil {
                    self.favoritosIDs.append(lugar.id)
                    self.favoritos.append(lugar)
                }
            }
        }
    }
}
