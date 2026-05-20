import Foundation
import FirebaseFirestore

class EventosViewModel: ObservableObject {
    
    @Published var eventos: [Evento] = []
    
    private let db = Firestore.firestore()
    
    func obtenerEventos() {
        db.collection("eventos").getDocuments { snapshot, error in
            
            if let error = error {
                print("Error al obtener eventos: \(error.localizedDescription)")
                return
            }
            
            guard let documentos = snapshot?.documents else { return }
            
            self.eventos = documentos.compactMap { doc in
                let data = doc.data()
                
                return Evento(
                    id: doc.documentID,
                    titulo: data["titulo"] as? String ?? "",
                    descripcion: data["descripcion"] as? String ?? "",
                    imagen: data["imagen"] as? String ?? "",
                    fecha: data["fecha"] as? String ?? "",
                    lugar: data["lugar"] as? String ?? ""
                )
            }
        }
    }
}
