
import SwiftUI
import FirebaseFirestore

struct AdminLoginView: View {
    
    @State private var usuario = ""
    @State private var password = ""
    @State private var mostrarPassword = false
    @State private var mensaje = ""
    @State private var accesoAdmin = false
    
    private let db = Firestore.firestore()
    
    var body: some View {
        ZStack {
            Color(red: 0.18, green: 0.45, blue: 0.25)
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                
                Image(systemName: "lock.shield.fill")
                    .font(.system(size: 70))
                    .foregroundColor(.white)
                
                Text("Panel Administrador")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                VStack(alignment: .leading, spacing: 15) {
                    
                    Text("Usuario admin")
                        .fontWeight(.bold)
                    
                    TextField("Ej: rodolfo_admin", text: $usuario)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled(true)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(15)
                    
                    Text("Contraseña")
                        .fontWeight(.bold)
                    
                    HStack {
                        if mostrarPassword {
                            TextField("Contraseña", text: $password)
                                .textInputAutocapitalization(.never)
                                .autocorrectionDisabled(true)
                        } else {
                            SecureField("Contraseña", text: $password)
                                .textInputAutocapitalization(.never)
                                .autocorrectionDisabled(true)
                        }
                        
                        Button(action: {
                            mostrarPassword.toggle()
                        }) {
                            Image(systemName: mostrarPassword ? "eye" : "eye.slash")
                                .foregroundColor(.gray)
                        }
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(15)
                    
                    if !mensaje.isEmpty {
                        Text(mensaje)
                            .foregroundColor(.red)
                            .font(.footnote)
                    }
                }
                .padding()
                .background(Color.white)
                .cornerRadius(25)
                .padding(.horizontal)
                
                Button(action: {
                    validarAdmin()
                }) {
                    Text("ENTRAR")
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.orange)
                        .cornerRadius(15)
                }
                .padding(.horizontal, 40)
            }
        }
        .navigationDestination(isPresented: $accesoAdmin) {
            AdminDashboardView()
        }
    }
    
    func validarAdmin() {
        
        let usuarioLimpio = usuario
            .trimmingCharacters(in: .whitespacesAndNewlines)
        
        let passwordLimpia = password
            .trimmingCharacters(in: .whitespacesAndNewlines)
        
        if usuarioLimpio.isEmpty || passwordLimpia.isEmpty {
            mensaje = "Completa todos los campos ⚠️"
            return
        }
        
        db.collection("admins")
            .document(usuarioLimpio)
            .getDocument { document, error in
                
                if let error = error {
                    mensaje = "Error: \(error.localizedDescription)"
                    return
                }
                
                guard let document = document, document.exists else {
                    mensaje = "Usuario admin no encontrado ❌"
                    return
                }
                
                guard let data = document.data() else {
                    mensaje = "No se pudieron leer los datos ❌"
                    return
                }
                
                print("DATA FIREBASE:", data)
                
                let passwordFirebase = data["password"] as? String ?? ""
                let activoFirebase = data["activo"] as? Bool ?? false
                
                if passwordFirebase == passwordLimpia && activoFirebase {
                    mensaje = ""
                    accesoAdmin = true
                } else {
                    mensaje = "Contraseña incorrecta o admin inactivo ❌"
                }
            }
    }
}
