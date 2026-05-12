import SwiftUI


import FirebaseAuth


struct Inicio: View {
    @State private var irSegundaVista = false
    
    var body: some View {
        NavigationStack{
            
       
        ZStack {
            // Fondo verde
            Color(red: 0.18, green: 0.45, blue: 0.25)
                .ignoresSafeArea()
            
            Circle()
                .fill(Color.white.opacity(0.08))
                .frame(width: 150, height: 150)
                .offset(x: -190, y: -400)
            
            Circle()
                .fill(Color.white.opacity(0.06))
                .frame(width: 300, height: 300)
                .offset(x: 150, y: 360)
            
            VStack(spacing: 20) {
                
                Spacer()
                
                // Logo
                Image("logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200, height: 200)
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                    
                
                // Título
                Text("MI TUXTLA")
                    .font(.system(size: 45))
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    
                // Subtítulo
                Text("Chiapas · México")
                    .foregroundColor(.white.opacity(0.8))
                    .font(.system(size: 22))
                
                Spacer()
                
                // Descripción
                Text("Descubre tu ciudad como nunca antes la habías visto")
                    .foregroundColor(.white.opacity(0.8))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 30)
                    .font(.system(size: 27))
                Spacer()
                
                // Botón principal

                Button("Comenzar a Explorar") {
                    irSegundaVista = true// 👈 aquí navega
                }
                .fontWeight(.bold)
                .foregroundColor(.white)
                .frame(maxWidth: .maximum(50, 300))
                .padding()
                .background(Color.orange)
                .cornerRadius(15)
                .font(.system(size: 25))
                
                NavigationLink("",destination: ContentView(),isActive: $irSegundaVista)
                    .hidden()
                
                

                // Texto secundario
                NavigationLink(destination: CrearCuenta()) {
                    Text("Crear una cuenta")
                        .foregroundColor(.white)
                        .underline()
                        .font(.system(size: 20))
                }
                
                Spacer()
            }
        }
    }
        .tint(.white)
        
}

}
    
struct CrearCuenta: View {
    
    @State private var nombre = ""
    @State private var email = ""
    @State private var password = ""
    @State private var confirmarPassword = ""
    @State private var mensaje = ""
    
    var body: some View {
        
        ZStack {
            
            // Fondo verde
            Color(red: 0.18, green: 0.45, blue: 0.25)
                .ignoresSafeArea()
            
            // Decoración
            Circle()
                .fill(Color.white.opacity(0.08))
                .frame(width: 150, height: 150)
                .offset(x: -190, y: -400)
            
            Circle()
                .fill(Color.white.opacity(0.06))
                .frame(width: 300, height: 300)
                .offset(x: 150, y: 360)
            
            VStack(spacing: 20) {
                
                // Logo
                Image("logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
                    .cornerRadius(20)
                
                // Título
                Text("Crear cuenta")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Text("Regístrate para guardar tus lugares favoritos.")
                    .foregroundColor(.white.opacity(0.8))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 30)
                
                // CARD
                VStack(alignment: .leading, spacing: 15) {
                    
                    // Nombre
                    Text("Nombre")
                        .fontWeight(.bold)
                    
                    TextField("Tu nombre", text: $nombre)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(20)
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                        )
                    
                    // Email
                    Text("Correo electrónico")
                        .fontWeight(.bold)
                    
                    TextField("Tu@correo.com", text: $email)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(20)
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                        )
                    
                    // Password
                    Text("Contraseña")
                        .fontWeight(.bold)
                    
                    SecureField("••••••", text: $password)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(20)
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                        )
                    
                    // Confirmar
                    Text("Confirmar contraseña")
                        .fontWeight(.bold)
                    
                    SecureField("••••••", text: $confirmarPassword)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(20)
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                        )
                    
                    if !mensaje.isEmpty {
                        Text(mensaje)
                            .foregroundColor(.red)
                            .font(.footnote)
                    }
                    
                }
                .padding()
                .background(Color.white)
                .cornerRadius(25)
                .padding(.horizontal, 20)
                
                // BOTÓN crear cuenta
                Button(action: {

                    // Verificar campos
                    if nombre.isEmpty || email.isEmpty || password.isEmpty {

                        mensaje = "Completa todos los campos ⚠️"
                        return
                    }

                    // Verificar contraseñas
                    if password != confirmarPassword {

                        mensaje = "Las contraseñas no coinciden ❌"
                        return
                    }

                    // Crear usuario en Firebase
                    Auth.auth().createUser(withEmail: email, password: password) { result, error in

                        if let error = error {

                            mensaje = error.localizedDescription
                            return
                        }

                        mensaje = "Cuenta creada correctamente ✅"

                        print("Usuario creado:")
                        print(result?.user.uid ?? "")
                    }

                }) {
                    Text("CREAR CUENTA")
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color(red: 0.1, green: 0.60, blue: 0.2))
                        .cornerRadius(15)
                }
                .padding(.horizontal, 40)
                
                Spacer()
            }
        }
    }
}



















#Preview {
    Inicio()
}


//


struct ContentView: View {
    @State private var irTerceraVista = false
    @State private var mostrarPassword = false
    
    @State private var email = ""
    @State private var password = ""
    @State private var mensaje = ""
    @Environment(\.dismiss) var dismiss
    
    
    var body: some View {
        
            
        
        ZStack {
            
            // Fondo verde
            Color(red: 0.18, green: 0.45, blue: 0.25)
                .ignoresSafeArea()
            
   
            Circle()
                .fill(Color.white.opacity(0.08))
                .frame(width: 150, height: 150)
                .offset(x: -190, y: -400)
            
            Circle()
                .fill(Color.white.opacity(0.06))
                .frame(width: 300, height: 300)
                .offset(x: 150, y: 360)
            
            VStack(spacing: 20) {
                
                // Logo
                Image("logo")
                      
                    .resizable()
                    .scaledToFit()
                    .frame(width: 120, height: 120)
                    .cornerRadius(20)
                
                // Título
                Text("MI TUXTLA")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Text("CHIAPAS · MEXICO")
                    .foregroundColor(.white.opacity(0.8))
                
                // CARD
                VStack(alignment: .leading, spacing: 15) {
                    
                    Text("Bienvenido!!")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("Inicia sesión para guardar tus lugares favoritos y rutas personalizadas.")
                        .foregroundColor(.gray)
                    
                    // Email
                    Text("Correo electrónico")
                        .fontWeight(.bold)
                    
                    TextField("Tu@correo.com", text: $email)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(20)
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                        )
                    
                    // Password
                    Text("Contraseña")
                        .fontWeight(.bold)
                    
                    HStack {
                        
                        if mostrarPassword {
                            TextField("••••••", text: $password)
                        } else {
                            SecureField("••••••", text: $password)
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
                    .cornerRadius(20)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                    )
                    
                    
                    Button (action: {
                        print ("Olvide mi contraseña")
                        
                    }){
                        NavigationLink(destination: RecuperarPassword()){
                        
                    Text("¿Olvidaste tu contraseña?")
                        .foregroundColor(Color(red: 0.1, green: 0.50, blue: 0.2))
                        .font(.footnote)
                        .bold()
                    }
                    }
                        
                        .frame(maxWidth: .infinity, alignment: .trailing)
                }
                .padding()
                .background(Color.white)
                .cornerRadius(25)
                .padding(.horizontal, 20)
                
                // Botón
                // 🔥 BOTÓN LOGIN
                Button("INICIAR SESION")  {
                    
                    // Campos vacíos
                    if email.isEmpty || password.isEmpty {

                        mensaje = "Completa todos los campos ⚠️"
                        return
                    }

                    // Login Firebase
                    Auth.auth().signIn(withEmail: email, password: password) { result, error in

                        if let error = error as NSError? {

                            switch error.code {

                            case AuthErrorCode.wrongPassword.rawValue:
                                mensaje = "Contraseña incorrecta ❌"

                            case AuthErrorCode.userNotFound.rawValue:
                                mensaje = "Correo no registrado 📩"

                            case AuthErrorCode.invalidEmail.rawValue:
                                mensaje = "Correo inválido ⚠️"

                            case AuthErrorCode.networkError.rawValue:
                                mensaje = "Error de conexión 🌐"

                            default:
                                mensaje = "Ocurrió un error inesperado ❌"
                            }

                            return
                        }

                        // Login correcto
                        mensaje = ""
                        print("Sesión iniciada ✅")

                        irTerceraVista = true
                    }

                }
                .fontWeight(.bold)
                .foregroundColor(.white)
                .padding()
                .background(Color(red: 0.1, green: 0.60,
                                  blue: 0.2))
                .cornerRadius(15)
                .padding(.horizontal, 40)
                
                if !mensaje.isEmpty {

                    Text(mensaje)
                        .foregroundColor(.red)
                        .font(.footnote)
                        .padding(.top, 10)
                }
                Spacer()
                
                NavigationLink("",destination: Principal(),isActive: $irTerceraVista)
                    .hidden()
                
              
            }
        }
        
    }
    
    
    struct RecuperarPassword: View {
        
        @State private var email = ""
        @State private var mensaje = ""
        
        var body: some View {
            
            ZStack {
                
                // Fondo verde igual
                Color(red: 0.18, green: 0.45, blue: 0.25)
                    .ignoresSafeArea()
                
                // Círculos decorativos
                Circle()
                    .fill(Color.white.opacity(0.08))
                    .frame(width: 150, height: 150)
                    .offset(x: -190, y: -400)
                
                Circle()
                    .fill(Color.white.opacity(0.06))
                    .frame(width: 300, height: 300)
                    .offset(x: 150, y: 360)
                
                VStack(spacing: 20) {
                    
                    // Logo
                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                        .cornerRadius(20)
                    
                    // Título
                    Text("Recuperar contraseña")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    Text("Te enviaremos un enlace para restablecer tu contraseña.")
                        .foregroundColor(.white.opacity(0.8))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 30)
                    
                    // CARD
                    VStack(alignment: .leading, spacing: 15) {
                        
                        Text("Correo electrónico")
                            .fontWeight(.bold)
                        
                        TextField("Tu@correo.com", text: $email)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(20)
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                            )
                        
                        if !mensaje.isEmpty {
                            Text(mensaje)
                                .foregroundColor(.green)
                                .font(.footnote)
                        }
                        
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(25)
                    .padding(.horizontal, 20)
                    
                    // Botón enviar
                    Button(action: {
                        // Simulación de envío
                        mensaje = "Se envió un enlace a tu correo 📩"
                    }) {
                        Text("ENVIAR")
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color(red: 0.1, green: 0.60, blue: 0.2))
                            .cornerRadius(15)
                    }
                    .padding(.horizontal, 40)
                    
                    Spacer()
                }
            }
            
        }
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    


}
 
struct Principal: View {
    
    @State private var searchText: String = ""
    @State private var selectedFilter: String = "Todo"
    @Environment(\.dismiss) var dismiss
    @StateObject var vm = LugaresViewModel()
    
    var lugaresFiltrados: [Lugar] {

        let lugaresPorCategoria: [Lugar]

        if selectedFilter == "Todo" {
            lugaresPorCategoria = vm.lugares
        } else {
            lugaresPorCategoria = vm.lugares.filter {
                $0.categoria == selectedFilter
            }
        }

        if searchText.isEmpty {
            return lugaresPorCategoria
        } else {
            return lugaresPorCategoria.filter {
                $0.nombre.localizedCaseInsensitiveContains(searchText)
            }
        }
    }
    
    
    var body: some View {
        VStack(spacing: 0) {
            
            // HEADER
            ZStack {
                
                
                Color(red: 0.18, green: 0.45, blue: 0.25)
                    .ignoresSafeArea()
            
             
                Circle()
                    .fill(Color.white.opacity(0.08))
                    .frame(width: 250, height: 250)
                    .offset(x: 120, y: -80)
                
                Circle()
                    .fill(Color.white.opacity(0.06))
                    .frame(width: 300, height: 300)
                    .offset(x: -150, y: 150)
                
                VStack(alignment: .leading, spacing: 16) {
                    
                    HStack(alignment: .top) {
                        
                        // TEXTOS
                        VStack(alignment: .leading, spacing: 2) {
                            
                            Text("TUXTLA GUTIÉRREZ")
                                .font(.caption)
                                .fontWeight(.medium)
                                .foregroundStyle(.white.opacity(0.8))
                            
                            Text("Descubre")
                                .font(.system(size: 36))
                                .fontWeight(.bold)
                                .foregroundStyle(.white)
                            
                            Text("tu ciudad")
                                .font(.system(size: 36))
                                .fontWeight(.bold)
                                .foregroundStyle(.white)
                            
                            Text("Guía turística y cultural")
                                .font(.subheadline)
                                .foregroundStyle(.white.opacity(0.85))
                        }
                        
                        Spacer()

                        VStack(spacing: 10) {

                            Button(action: {

                                do {
                                    try Auth.auth().signOut()
                                    dismiss()
                                } catch {
                                    print("Error al cerrar sesión")
                                }

                            }) {
                                HStack {
                                    Image(systemName: "rectangle.portrait.and.arrow.right")
                                    Text("Salir")
                                }
                                .font(.footnote)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 8)
                                .background(Color.red.opacity(0.8))
                                .cornerRadius(12)
                            }
                            
                            .padding(.top, -55)

                            Image("logo")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 170, height: 170)
                                .offset(y: -15)
                        }
                    }
                    
                    // BUSCADOR
                    HStack(spacing: 10) {
                        Image(systemName: "magnifyingglass")
                            .foregroundStyle(.gray)
                        
                        TextField("Buscar lugares, rutas ...", text: $searchText)
                            .font(.subheadline)
                    }
                    .padding()
                    .background(Color.white.opacity(0.9))
                    .cornerRadius(25)
                }
                .padding()
            }
            .frame(height: 300)
            
            //  FILTROS
            HStack(spacing: 10) {
                filterButton("Todo", color: .green)
                filterButton("Museos", color: .yellow)
                filterButton("Miradores", color: .red)
                filterButton("Parques", color: .blue)
            }
            .padding()
            Text("Destacados")
                .font(.title2)
                .fontWeight(.bold)
                .padding(.horizontal)

            ScrollView(.horizontal, showsIndicators: false) {

                HStack(spacing: 15) {

                    ForEach(lugaresFiltrados) { lugar in

                        VStack(alignment: .leading, spacing: 8) {

                            AsyncImage(url: URL(string: lugar.imagen)) { image in
                                image
                                    .resizable()
                                    .scaledToFill()
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(width: 140, height: 100)
                            .clipped()
                            .cornerRadius(15)

                            Text(lugar.nombre)
                                .font(.headline)
                                .lineLimit(1)

                            HStack(spacing: 2) {

                                ForEach(0..<lugar.estrellas, id: \.self) { _ in
                                    Image(systemName: "star.fill")
                                        .foregroundColor(.yellow)
                                        .font(.caption)
                                }
                            }

                            Text(lugar.descripcion)
                                .font(.caption)
                                .foregroundColor(.gray)
                                .lineLimit(2)

                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(20)
                        .shadow(color: .black.opacity(0.1), radius: 4)
                        .frame(width: 170)
                    }
                }
                .padding(.horizontal)
            }
            .frame(height: 260)
            Spacer()
            
            
            
        }
        .onAppear {
            vm.obtenerLugares()
    }
        
            
            
        }
    
    // BOTÓN CON CÍRCULO DE COLOR
    func filterButton(_ title: String, color: Color) -> some View {
        HStack(spacing: 6) {
            
            // CIRCULITO
            Circle()
                .fill(color)
                .frame(width: 8, height: 8)
            
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
        }
        .foregroundStyle(selectedFilter == title ? .white : .black)
        .padding(.horizontal, 8)
        .padding(.vertical, 10)
        .background(
            selectedFilter == title
            ? Color(red: 0.18, green: 0.45, blue: 0.25)
            : Color.white
        )
        .cornerRadius(20)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.black.opacity(0.2), lineWidth: 1)
        )
        .onTapGesture {
            selectedFilter = title
        }
    }

}
