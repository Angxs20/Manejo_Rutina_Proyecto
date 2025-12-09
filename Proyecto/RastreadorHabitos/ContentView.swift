import SwiftUI

struct ContentView: View {
    // Inicializamos el ViewModel aquí. Él se encarga de cargar los datos.
    @StateObject private var viewModel = HorarioViewModel()
    @State private var mostrandoCrear = false
    
    var body: some View {
        NavigationView {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 20) {
                    
                    // --- BOTÓN CREAR ---
                    Button(action: { mostrandoCrear = true }) {
                        VStack {
                            Image(systemName: "plus")
                                .font(.largeTitle)
                            Text("Crear Horario")
                        }
                        .frame(width: 200, height: 300)
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(20)
                        .overlay(RoundedRectangle(cornerRadius: 20).stroke(style: StrokeStyle(dash: [5])))
                    }
                    
                    // --- LISTA DE HORARIOS ---
                    ForEach($viewModel.horarios) { $horario in
                        ZStack(alignment: .topTrailing) {
                            
                         
                            NavigationLink(destination: DetalleHorarioView(horario: $horario)) {
                                VStack {
                                    Text(horario.nombre)
                                        .font(.title).bold().foregroundColor(.primary)
                                    Spacer()
                                    Text("\(horario.actividades.count) Actividades")
                                        .foregroundColor(.secondary)
                                }
                                .padding()
                                .frame(width: 200, height: 300)
                                .background(Color.white)
                                .cornerRadius(20)
                                .shadow(radius: 5)
                            }
                            
                            
                            Button {
                                eliminar(id: horario.id)
                            } label: {
                                Image(systemName: "xmark.circle.fill")
                                    .font(.title)
                                    .foregroundColor(.red)
                                    .background(Color.white.clipShape(Circle()))
                                    .padding(10)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Mis Horarios")
            .sheet(isPresented: $mostrandoCrear) {
                CrearHorarioView(viewModel: viewModel)
            }
        }
    }
    
    
    func eliminar(id: UUID) {
        withAnimation {
            viewModel.eliminarHorario(id: id)
        }
    }
    
}

#Preview{
    ContentView()
}
