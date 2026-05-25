import SwiftUI

struct DetalleEvento: View {
    
    let evento: Evento
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            
            // Fondo principal
            Color(red: 0.18, green: 0.45, blue: 0.25)
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 20) {
                    
                    // Imagen principal
                    AsyncImage(url: URL(string: evento.imagen)) { image in
                        image
                            .resizable()
                            .scaledToFit()
                    } placeholder: {
                        ProgressView()
                    }
                    .aspectRatio(1024 / 823, contentMode: .fit)
                    .frame(maxWidth: .infinity)
                    .background(Color.white.opacity(0.15))
                    .cornerRadius(25)
                    .padding()
                    
                    // Card de información
                    VStack(alignment: .leading, spacing: 18) {
                        
                        Text(evento.titulo)
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.black)
                        
                        HStack(spacing: 10) {
                            Image(systemName: "calendar")
                                .foregroundColor(.orange)
                            
                            Text(evento.fecha)
                                .font(.headline)
                                .foregroundColor(.black)
                        }
                        
                        HStack(spacing: 10) {
                            Image(systemName: "mappin.and.ellipse")
                                .foregroundColor(.red)
                            
                            Text(evento.lugar)
                                .font(.headline)
                                .foregroundColor(.black)
                        }
                        
                        Divider()
                        
                        Text("Descripción")
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(.black)
                        
                        Text(evento.descripcion)
                            .font(.body)
                            .foregroundColor(.gray)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.white)
                    .cornerRadius(25)
                    .padding(.horizontal)
                }
                .padding(.bottom, 30)
            }
        }
        .navigationTitle("Evento")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .toolbarBackground(
            Color(red: 0.18, green: 0.45, blue: 0.25),
            for: .navigationBar
        )
        .toolbarBackground(.visible, for: .navigationBar)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: {
                    dismiss()
                }) {
                    HStack {
                        Image(systemName: "chevron.left")
                        Text("Regresar")
                    }
                    .foregroundColor(.white)
                    .fontWeight(.semibold)
                }
            }
        }
    }
}
