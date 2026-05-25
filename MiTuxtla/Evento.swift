import Foundation

struct Evento: Identifiable {
    let id: String
    let titulo: String
    let descripcion: String
    let imagen: String
    let fecha: String
    let lugar: String
    let fechaInicio: Date
    let fechaFin: Date
}
