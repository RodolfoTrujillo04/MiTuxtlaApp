//
//  LugaresViewModel.swift
//  MiTuxtla
//
//  Created by Alumno on 12/05/26.
//

import Foundation
import FirebaseFirestore

class LugaresViewModel: ObservableObject {

    @Published var lugares: [Lugar] = []

    private let db = Firestore.firestore()

    func obtenerLugares() {

        db.collection("lugares").getDocuments { snapshot, error in

            if let error = error {
                print("Error Firebase: \(error.localizedDescription)")
                return
            }

            guard let documentos = snapshot?.documents else {
                return
            }

            self.lugares = documentos.compactMap { doc in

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
}
