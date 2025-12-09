import SwiftUI

struct DetalleHorarioView: View {
    
    @Binding var horario: Horario
    
    let columnas = Array(repeating: GridItem(.flexible()), count: 5)
    
    // Estadísticas
    var totalVerdes: Int { horario.historial.filter { $0 == .exito }.count }
    var totalRojos: Int { horario.historial.filter { $0 == .fallo }.count }
    
    var porcentaje: Int {
        let total = totalVerdes + totalRojos
        return total == 0 ? 0 : Int((Double(totalVerdes) / Double(total)) * 100)
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Tarjeta de Estadísticas
                HStack {
                    VStack(alignment: .leading) {
                        Text("Estadísticas").font(.headline)
                        Text("% Éxito: \(porcentaje)%")
                        Text("Verde: \(totalVerdes)").foregroundColor(.green)
                        Text("Rojo: \(totalRojos)").foregroundColor(.red)
                    }
                    Spacer()
                    // Lista pequeña de actividades
                    VStack(alignment: .trailing) {
                        Text("Actividades").bold()
                        ForEach(horario.actividades, id: \.self) { act in
                            Text(act).font(.caption).foregroundColor(.secondary)
                        }
                    }
                }
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(10)
                
                Divider()
                
                Text("Registro 30 Días").font(.title3).bold()
                
                // El Grid Interactivo
                LazyVGrid(columns: columnas, spacing: 10) {
                    ForEach(0..<horario.historial.count, id: \.self) { index in
                        Button(action: {
                            cambiarEstado(index: index)
                        }) {
                            RoundedRectangle(cornerRadius: 5)
                                .fill(horario.historial[index].color)
                                .frame(height: 45)
                                .overlay(RoundedRectangle(cornerRadius: 5).stroke(Color.gray, lineWidth: 0.5))
                        }
                    }
                }
            }
            .padding()
        }
        .navigationTitle(horario.nombre)
    }
    
    func cambiarEstado(index: Int) {
        switch horario.historial[index] {
        case .vacio: horario.historial[index] = .exito
        case .exito: horario.historial[index] = .fallo
        case .fallo: horario.historial[index] = .vacio
        }
    }
}
