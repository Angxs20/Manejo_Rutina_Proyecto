import SwiftUI
import Combine

class HorarioViewModel: ObservableObject {
    @Published var horarios: [Horario] = [] {
        didSet {
            guardarDatos()
        }
    }
    
    private let key = "mis_horarios_guardados"
    
    init() {
        cargarDatos()
    }
    
    func agregarHorario(nombre: String, actividades: [String]) {
        let nuevo = Horario(
            nombre: nombre,
            actividades: actividades,
            historial: Array(repeating: .vacio, count: 30)
        )
        horarios.append(nuevo)
    }
    
    
    func eliminarHorario(id: UUID) {
        horarios.removeAll { $0.id == id }
    }
    
    private func guardarDatos() {
        if let encoded = try? JSONEncoder().encode(horarios) {
            UserDefaults.standard.set(encoded, forKey: key)
        }
    }
    
    private func cargarDatos() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([Horario].self, from: data) {
            self.horarios = decoded
        }
    }
}
