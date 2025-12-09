import SwiftUI

struct CrearHorarioView: View {
  
    @ObservedObject var viewModel: HorarioViewModel
    @Environment(\.dismiss) var dismiss
    
    @State private var nombreHorario: String = ""
    @State private var listaActividades: [String] = [""]
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Nombre")) {
                    TextField("Ej: Rutina Gym", text: $nombreHorario)
                }
                
                Section(header: Text("Actividades (Máx 8)")) {
                    ForEach($listaActividades.indices, id: \.self) { index in
                        TextField("Actividad \(index + 1)", text: $listaActividades[index])
                    }
                    
                    if listaActividades.count < 8 {
                        Button(action: { listaActividades.append("") }) {
                            Label("Agregar otra", systemImage: "plus.circle")
                        }
                    }
                }
                
                Section {
                    Button("Guardar Horario") {
                        // Filtramos vacías
                        let validas = listaActividades.filter { !$0.isEmpty }
                        
                        viewModel.agregarHorario(nombre: nombreHorario, actividades: validas)
                        dismiss()
                    }
                    .disabled(nombreHorario.isEmpty)
                }
            }
            .navigationTitle("Nuevo Horario")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") { dismiss() }
                }
            }
        }
    }
}
