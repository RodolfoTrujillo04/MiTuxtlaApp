import SwiftUI

struct DetalleEvento: View {
    
    let evento: Evento
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                AsyncImage(url: URL(string: evento.imagen)) { image in
                    image
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    ProgressView()
                }
                .frame(height: 280)
                .clipped()
                .cornerRadius(25)
                .padding()
                
                VStack(alignment: .leading, spacing: 18) {
                    
                    Text(evento.titulo)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    HStack {
                        Image(systemName: "calendar")
                            .foregroundColor(.orange)
                        
                        Text(evento.fecha)
                            .font(.headline)
                    }
                    
                    HStack {
                        Image(systemName: "mappin.and.ellipse")
                            .foregroundColor(.red)
                        
                        Text(evento.lugar)
                            .font(.headline)
                    }
                    
                    Divider()
                    
                    Text("Descripción")
                        .font(.title3)
                        .fontWeight(.bold)
                    
                    Text(evento.descripcion)
                        .font(.body)
                        .foregroundColor(.gray)
                }
                .padding()
                .background(Color.white)
                .cornerRadius(25)
                .padding(.horizontal)
            }
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Evento")
        .navigationBarTitleDisplayMode(.inline)
    }
}
