import SwiftUI
import FirebaseFirestore

struct AdminDashboardView: View {
    
    var body: some View {
        ZStack {
            Color(red: 0.18, green: 0.45, blue: 0.25)
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                
                Text("Dashboard Admin")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                NavigationLink(destination: AdminLugaresView()) {
                    adminButton(title: "Administrar lugares", icon: "map.fill")
                }
                
                NavigationLink(destination: AdminEventosView()) {
                    adminButton(title: "Administrar eventos", icon: "calendar")
                }
                
                Spacer()
            }
            .padding()
        }
    }
    
    func adminButton(title: String, icon: String) -> some View {
        HStack {
            Image(systemName: icon)
                .font(.title2)
            
            Text(title)
                .fontWeight(.bold)
            
            Spacer()
            
            Image(systemName: "chevron.right")
        }
        .foregroundColor(.black)
        .padding()
        .background(Color.white)
        .cornerRadius(18)
    }
}





