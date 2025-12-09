import SwiftUI


enum EstadoDia: Int, Codable {
    case vacio = 0
    case exito = 1 // Verde
    case fallo = 2 // Rojo
    
    var color: Color {
        switch self {
        case .vacio: return Color.gray.opacity(0.2)
        case .exito: return Color.green
        case .fallo: return Color.red
        }
    }
}


struct Horario: Identifiable, Codable {
    var id = UUID()
    var nombre: String
    var actividades: [String]
    var historial: [EstadoDia]
}
