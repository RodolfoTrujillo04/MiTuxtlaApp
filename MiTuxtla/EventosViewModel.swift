import Foundation
import FirebaseFirestore

class EventosViewModel: ObservableObject {
    
    @Published var eventos: [Evento] = []
    @Published var mostrarAlertaEvento = false
    @Published var mensajeAlertaEvento = ""
    
    private let db = Firestore.firestore()
    private var listener: ListenerRegistration?
    private var primeraCarga = true
    private var timer: Timer?
    
    func obtenerEventos() {
        if listener == nil {
            escucharEventos()
        }
    }
    
    func escucharEventos() {
        listener?.remove()
        
        listener = db.collection("eventos")
            .addSnapshotListener { snapshot, error in
                
                if let error = error {
                    print("Error escuchando eventos: \(error.localizedDescription)")
                    return
                }
                
                guard let snapshot = snapshot else { return }
                
                self.eventos = snapshot.documents.compactMap { doc in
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
                }
                
                if self.primeraCarga {
                    self.primeraCarga = false
                    self.revisarEventosProximos()
                    self.revisarEventosFinalizados()
                    return
                }
                
                for cambio in snapshot.documentChanges {
                    if cambio.type == .added {
                        let data = cambio.document.data()
                        let idEvento = cambio.document.documentID
                        let titulo = data["titulo"] as? String ?? "Nuevo evento"
                        
                        let key = "eventoAgregadoAvisado_\(idEvento)"
                        
                        if UserDefaults.standard.bool(forKey: key) == false {
                            self.mensajeAlertaEvento = "Se agregó un nuevo evento 🎉\n\(titulo)"
                            self.mostrarAlertaEvento = true
                            UserDefaults.standard.set(true, forKey: key)
                        }
                    }
                }
                
                self.revisarEventosProximos()
                self.revisarEventosFinalizados()
            }
        
        iniciarTimer()
    }
    
    func revisarEventosProximos() {
        let ahora = Date()
        let unaHoraDespues = ahora.addingTimeInterval(3600)
        
        for evento in eventos {
            if evento.fechaInicio > ahora && evento.fechaInicio <= unaHoraDespues {
                
                let key = "eventoProximoAvisado_\(evento.id)"
                
                if UserDefaults.standard.bool(forKey: key) == false {
                    mensajeAlertaEvento = "Evento próximo ⏰\n\(evento.titulo)"
                    mostrarAlertaEvento = true
                    UserDefaults.standard.set(true, forKey: key)
                    break
                }
            }
        }
    }
    
    func revisarEventosFinalizados() {
        let ahora = Date()
        
        for evento in eventos {
            if evento.fechaFin < ahora {
                
                let key = "eventoFinalizadoAvisado_\(evento.id)"
                
                if UserDefaults.standard.bool(forKey: key) == false {
                    mensajeAlertaEvento = "Evento finalizado ✅\n\(evento.titulo)"
                    mostrarAlertaEvento = true
                    UserDefaults.standard.set(true, forKey: key)
                    break
                }
            }
        }
    }
    
    func iniciarTimer() {
        timer?.invalidate()
        
        timer = Timer.scheduledTimer(withTimeInterval: 60, repeats: true) { _ in
            self.revisarEventosProximos()
            self.revisarEventosFinalizados()
        }
    }
    
    deinit {
        listener?.remove()
        timer?.invalidate()
    }
}
