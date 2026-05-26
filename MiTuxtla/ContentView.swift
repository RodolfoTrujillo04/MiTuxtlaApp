import SwiftUI
import MapKit

import FirebaseAuth


struct Inicio: View {
    
    @State private var irSegundaVista = false
    @State private var irAdmin = false
    
    var body: some View {
        NavigationStack {
            
            ZStack {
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
                    
                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 200, height: 200)
                        .clipShape(RoundedRectangle(cornerRadius: 15))
                    
                    Text("MI TUXTLA")
                        .font(.system(size: 45))
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    Text("Chiapas · México")
                        .foregroundColor(.white.opacity(0.8))
                        .font(.system(size: 22))
                    
                    Spacer()
                    
                    Text("Descubre tu ciudad como nunca antes la habías visto")
                        .foregroundColor(.white.opacity(0.8))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 30)
                        .font(.system(size: 27))
                    
                    Spacer()
                    
                    Button("Comenzar a Explorar") {
                        irSegundaVista = true
                    }
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .maximum(50, 300))
                    .padding()
                    .background(Color.orange)
                    .cornerRadius(15)
                    .font(.system(size: 25))
                    
                    Button(action: {
                        irAdmin = true
                    }) {
                        HStack {
                            Image(systemName: "lock.shield.fill")
                            Text("Entrar como admin")
                        }
                        .font(.system(size: 15))
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(.horizontal, 18)
                        .padding(.vertical, 10)
                        .background(Color.black.opacity(0.35))
                        .cornerRadius(15)
                    }
                    
                    NavigationLink("", destination: ContentView(), isActive: $irSegundaVista)
                        .hidden()
                    
                    NavigationLink("", destination: AdminLoginView(), isActive: $irAdmin)
                        .hidden()
                    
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
                        UserDefaults.standard.set(true, forKey: "estaLogeado")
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
                    
                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                        .cornerRadius(20)
                    
                    Text("Recuperar contraseña")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    Text("Te enviaremos un enlace para restablecer tu contraseña.")
                        .foregroundColor(.white.opacity(0.8))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 30)
                    
                    VStack(alignment: .leading, spacing: 15) {
                        
                        Text("Correo electrónico")
                            .fontWeight(.bold)
                        
                        TextField("Tu@correo.com", text: $email)
                            .keyboardType(.emailAddress)
                            .autocapitalization(.none)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(20)
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                            )
                        
                        if !mensaje.isEmpty {
                            Text(mensaje)
                                .foregroundColor(mensaje.contains("Revisa") ? .green : .red)
                                .font(.footnote)
                        }
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(25)
                    .padding(.horizontal, 20)
                    
                    Button(action: {
                        
                        if email.isEmpty {
                            mensaje = "Ingresa tu correo ⚠️"
                            return
                        }
                        
                        Auth.auth().sendPasswordReset(withEmail: email) { error in
                            
                            if let error = error as NSError? {
                                
                                switch error.code {
                                    
                                case AuthErrorCode.userNotFound.rawValue:
                                    mensaje = "Ese correo no está registrado 📩"
                                    
                                case AuthErrorCode.invalidEmail.rawValue:
                                    mensaje = "Correo inválido ⚠️"
                                    
                                case AuthErrorCode.networkError.rawValue:
                                    mensaje = "Sin conexión a internet 🌐"
                                    
                                default:
                                    mensaje = "Ocurrió un error inesperado ❌"
                                }
                                
                                return
                            }
                            
                            mensaje = "Revisa tu correo 📩"
                        }
                        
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
    
    @State private var selectedTab = 0
    @Environment(\.dismiss) var dismiss
    @AppStorage("estaLogeado") var estaLogeado = true
    
    init() {
        let appearance = UITabBarAppearance()
        
        appearance.configureWithTransparentBackground()
        appearance.backgroundColor = UIColor.white.withAlphaComponent(0.35)
        appearance.backgroundEffect = UIBlurEffect(style: .systemUltraThinMaterial)
        
        appearance.stackedLayoutAppearance.selected.iconColor = .black
        appearance.stackedLayoutAppearance.selected.titleTextAttributes = [
            .foregroundColor: UIColor.black
        ]

        appearance.stackedLayoutAppearance.normal.iconColor = UIColor.black.withAlphaComponent(0.55)
        appearance.stackedLayoutAppearance.normal.titleTextAttributes = [
            .foregroundColor: UIColor.black.withAlphaComponent(0.55)
        ]
        
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
    
    var body: some View {
        NavigationStack {
            TabView(selection: $selectedTab) {
                
                InicioPrincipal()
                    .tabItem {
                        Image(systemName: "house.fill")
                        Text("Inicio")
                    }
                    .tag(0)
                
                FavoritosView(selectedTab: $selectedTab)
                    .tabItem {
                        Image(systemName: "heart.fill")
                        Text("Guardados")
                    }
                    .tag(1)
                
                MapaView()
                    .tabItem {
                        Image(systemName: "map.fill")
                        Text("Mapa")
                    }
                    .tag(2)
                
                AdminLoginView()
                    .tabItem {
                        Image(systemName: "lock.shield.fill")
                        Text("Admin")
                    }
                    .tag(3)
                
                Text("Cerrando sesión...")
                    .tabItem {
                        Image(systemName: "rectangle.portrait.and.arrow.right")
                        Text("Salir")
                    }
                    .tag(4)
            }
            .onChange(of: selectedTab) { newValue in
                if newValue == 4 {
                    cerrarSesion()
                }
            }
        }
        .navigationBarBackButtonHidden(true)
    }
    
    func cerrarSesion() {
        do {
            try Auth.auth().signOut()
            estaLogeado = false
        } catch {
            print("Error al cerrar sesión: \(error.localizedDescription)")
            selectedTab = 0
        }
    }
}

struct InicioPrincipal: View {
    
    @State private var searchText: String = ""
    @State private var selectedFilter: String = "Todo"
    @Environment(\.dismiss) var dismiss
    
    @StateObject var eventosVM = EventosViewModel()
    @StateObject var vm = LugaresViewModel()
    @StateObject var favoritosVM = FavoritosViewModel()
    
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
        contenidoPrincipal
    }
    
    var contenidoPrincipal: some View {
        ScrollView {
            VStack(spacing: 0) {
                headerView
                filtrosView
                destacadosView
                EventosSection(eventosVM: eventosVM)
            }
        }
        .onAppear {
            vm.obtenerLugares()
            favoritosVM.obtenerFavoritos()
            eventosVM.obtenerEventos()
        }
        .onAppear {
            vm.obtenerLugares()
            favoritosVM.obtenerFavoritos()
            eventosVM.obtenerEventos()
        }
        .alert("Aviso de evento", isPresented: $eventosVM.mostrarAlertaEvento) {
            Button("Entendido") {
                eventosVM.mostrarAlertaEvento = false
            }
        } message: {
            Text(eventosVM.mensajeAlertaEvento)
        }
    }
    
    var headerView: some View {
        ZStack {
            Color(red: 0.18, green: 0.45, blue: 0.25)
                .ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 16) {
                HStack(alignment: .top) {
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
                    
                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 170, height: 170)
                        .offset(y: -15)
                }
                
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
    }
    
    var filtrosView: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                filterButton("Todo", color: .green)
                filterButton("Museos", color: .yellow)
                filterButton("Miradores", color: .red)
                filterButton("Parques", color: .black)
                filterButton("Mercados/Plazas", color: .brown)
                filterButton("Teatros", color: .cyan)
            }
            .padding(.horizontal)
        }
        .padding(.vertical, 10)
    }
    
    var destacadosView: some View {
        VStack(alignment: .leading) {
            Text("Destacados")
                .font(.title2)
                .fontWeight(.bold)
                .padding(.horizontal)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 15) {
                    ForEach(lugaresFiltrados) { lugar in
                        LugarCard(lugar: lugar, favoritosVM: favoritosVM)
                    }
                }
                .padding(.horizontal)
            }
            .frame(height: 260)
        }
    }
    
    func filterButton(_ title: String, color: Color) -> some View {
        HStack(spacing: 6) {
            Circle()
                .fill(color)
                .frame(width: 8, height: 8)
            
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
                .lineLimit(1)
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

struct LugarCard: View {
    
    let lugar: Lugar
    @ObservedObject var favoritosVM: FavoritosViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            
            ZStack(alignment: .topTrailing) {
                NavigationLink(destination: DetalleLugar(lugar: lugar)) {
                    AsyncImage(url: URL(string: lugar.imagen)) { image in
                        image
                            .resizable()
                            .scaledToFill()
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(width: 140, height: 112)
                    .background(Color.gray.opacity(0.08))
                    .cornerRadius(15)
                }
                .buttonStyle(.plain)
                
                Button(action: {
                    favoritosVM.cambiarFavorito(lugar: lugar)
                }) {
                    Image(systemName: favoritosVM.esFavorito(lugar) ? "heart.fill" : "heart")
                        .foregroundColor(.red)
                        .padding(8)
                        .background(Color.white.opacity(0.9))
                        .clipShape(Circle())
                }
                .padding(6)
            }
            
            NavigationLink(destination: DetalleLugar(lugar: lugar)) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(lugar.nombre)
                        .font(.headline)
                        .foregroundColor(.black)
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
            }
            .buttonStyle(.plain)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(20)
        .shadow(color: .black.opacity(0.1), radius: 4)
        .frame(width: 170)
    }
}

struct EventosSection: View {
    
    @ObservedObject var eventosVM: EventosViewModel
    
    var body: some View {
        VStack(alignment: .leading) {
            
            Text("Próximos eventos")
                .font(.title2)
                .fontWeight(.bold)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 15) {
                    ForEach(eventosVM.eventos) { evento in
                        
                        NavigationLink(destination: DetalleEvento(evento: evento)) {
                            
                            VStack(alignment: .leading, spacing: 8) {
                                
                                AsyncImage(url: URL(string: evento.imagen)) { image in
                                    image
                                        .resizable()
                                        .scaledToFill()
                                } placeholder: {
                                    ProgressView()
                                }
                                .frame(width: 220, height: 150)
                                .background(Color.gray.opacity(0.08))
                                .cornerRadius(15)
                                
                                Text(evento.titulo)
                                    .font(.headline)
                                    .foregroundColor(.black)
                                    .lineLimit(1)
                                
                                HStack {
                                    Image(systemName: "calendar")
                                        .foregroundColor(.orange)
                                    
                                    Text(evento.fecha)
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                                
                                HStack {
                                    Image(systemName: "mappin.and.ellipse")
                                        .foregroundColor(.red)
                                    
                                    Text(evento.lugar)
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                        .lineLimit(1)
                                }
                                
                                Text(evento.descripcion)
                                    .font(.caption)
                                    .foregroundColor(.gray)
                                    .lineLimit(2)
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(20)
                            .shadow(color: .black.opacity(0.1), radius: 4)
                            .frame(width: 250)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal)
            }
            .frame(height: 340)
            .padding(.bottom, 20)
        }
    }
}


struct FavoritosView: View {
    
    @Binding var selectedTab: Int
    @StateObject var favoritosVM = FavoritosViewModel()
    
    var body: some View {
        ZStack {
            Color(red: 0.18, green: 0.45, blue: 0.25)
                .ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 15) {
                
                Button(action: {
                    selectedTab = 0
                }) {
                    HStack {
                        Image(systemName: "chevron.left")
                        Text("Inicio")
                    }
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                }
                .padding(.horizontal)
                
                Text("Mis Favoritos")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.horizontal)
                
                if favoritosVM.favoritos.isEmpty {
                    Spacer()
                    
                    Text("Aún no tienes favoritos ❤️")
                        .foregroundColor(.white.opacity(0.8))
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                    
                    Spacer()
                } else {
                    ScrollView {
                        VStack(spacing: 15) {
                            
                            ForEach(favoritosVM.favoritos) { lugar in
                                
                                HStack(spacing: 15) {
                                    
                                    NavigationLink(destination: DetalleLugar(lugar: lugar)) {
                                        HStack(spacing: 15) {
                                            
                                            AsyncImage(url: URL(string: lugar.imagen)) { image in
                                                image
                                                    .resizable()
                                                    .scaledToFill()
                                            } placeholder: {
                                                ProgressView()
                                            }
                                            .frame(width: 100, height: 90)
                                            .clipped()
                                            .cornerRadius(15)
                                            
                                            VStack(alignment: .leading, spacing: 6) {
                                                Text(lugar.nombre)
                                                    .font(.headline)
                                                    .foregroundColor(.black)
                                                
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
                                        }
                                    }
                                    .buttonStyle(.plain)
                                    
                                    Spacer()
                                    
                                    Button(action: {
                                        favoritosVM.cambiarFavorito(lugar: lugar)
                                    }) {
                                        Image(systemName: "heart.fill")
                                            .foregroundColor(.red)
                                            .font(.title3)
                                            .padding(10)
                                            .background(Color.red.opacity(0.12))
                                            .clipShape(Circle())
                                    }
                                }
                                .padding()
                                .background(Color.white)
                                .cornerRadius(20)
                                .padding(.horizontal)
                            }
                        }
                    }
                }
            }
            .padding(.top)
        }
        .onAppear {
            favoritosVM.obtenerFavoritos()
        }
    }
}


import SwiftUI

import SwiftUI

struct DetalleLugar: View {
    
    let lugar: Lugar
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            
            // Fondo principal
            Color(red: 0.18, green: 0.45, blue: 0.25)
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 20) {
                    
                    // Imagen principal
                    AsyncImage(url: URL(string: lugar.imagen)) { image in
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
                    
                    // Card información
                    VStack(alignment: .leading, spacing: 15) {
                        
                        Text(lugar.nombre)
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.black)
                        
                        HStack {
                            ForEach(0..<lugar.estrellas, id: \.self) { _ in
                                Image(systemName: "star.fill")
                                    .foregroundColor(.yellow)
                            }
                        }
                        
                        Text(lugar.categoria)
                            .font(.headline)
                            .foregroundColor(
                                Color(
                                    red: 0.18,
                                    green: 0.45,
                                    blue: 0.25
                                )
                            )
                        
                        Text(lugar.descripcion)
                            .font(.body)
                            .foregroundColor(.gray)
                        
                        Button(action: {
                            if let url = URL(string: lugar.mapa) {
                                UIApplication.shared.open(url)
                            }
                        }) {
                            HStack {
                                Image(systemName: "map.fill")
                                Text("Cómo llegar")
                            }
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.orange)
                            .cornerRadius(15)
                        }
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
        .navigationTitle("Detalle")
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
