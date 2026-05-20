import SwiftUI
import MapKit
import CoreLocation

struct PuntoMapa: Identifiable {
    let id = UUID()
    let nombre: String
    let coordenada: CLLocationCoordinate2D
}

class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {
    
    private let manager = CLLocationManager()
    
    @Published var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 16.7569, longitude: -93.1292),
        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
    )
    
    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBest
        manager.requestWhenInUseAuthorization()
        manager.startUpdatingLocation()
    }
    
    func locationManager(
        _ manager: CLLocationManager,
        didUpdateLocations locations: [CLLocation]
    ) {
        guard let location = locations.first else { return }
        
        region = MKCoordinateRegion(
            center: location.coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.04, longitudeDelta: 0.04)
        )
    }
}

struct MapaView: View {
    
    @StateObject private var locationManager = LocationManager()
    @State private var puntos: [PuntoMapa] = []
    @State private var busquedaActual = "restaurant"
    
    var body: some View {
        ZStack(alignment: .top) {
            
            Map(
                coordinateRegion: $locationManager.region,
                showsUserLocation: true,
                annotationItems: puntos
            ) { punto in
                MapAnnotation(coordinate: punto.coordenada) {
                    VStack(spacing: 2) {
                        Image(systemName: "mappin.circle.fill")
                            .font(.title)
                            .foregroundColor(.red)
                        
                        Text(punto.nombre)
                            .font(.system(size: 9))
                            .fontWeight(.semibold)
                            .lineLimit(1)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 3)
                            .background(Color.white.opacity(0.95))
                            .cornerRadius(8)
                            .frame(width: 90)
                    }
                }
            }
            .ignoresSafeArea()
            
            VStack(spacing: 12) {
                
                Text("Explora cerca de ti")
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                HStack(spacing: 8) {
                    botonFiltro("Restaurantes", icono: "fork.knife", query: "restaurant")
                    botonFiltro("Cafés", icono: "cup.and.saucer.fill", query: "coffee")
                    botonFiltro("Turístico", icono: "camera.fill", query: "tourist attraction")
                }
            }
            .padding()
            .background(Color(red: 0.18, green: 0.45, blue: 0.25))
            .cornerRadius(25)
            .padding(.horizontal)
            .padding(.top, 15)
            .shadow(color: .black.opacity(0.25), radius: 8)
        }
        .onAppear {
            buscarLugares(query: busquedaActual)
        }
    }
    
    func botonFiltro(_ titulo: String, icono: String, query: String) -> some View {
        Button(action: {
            busquedaActual = query
            buscarLugares(query: query)
        }) {
            HStack(spacing: 5) {
                Image(systemName: icono)
                Text(titulo)
            }
            .font(.caption2)
            .fontWeight(.bold)
            .foregroundColor(busquedaActual == query ? .white : .white.opacity(0.85))
            .padding(.horizontal, 10)
            .padding(.vertical, 8)
            .background(
                busquedaActual == query
                ? Color.orange
                : Color.white.opacity(0.18)
            )
            .cornerRadius(18)
        }
    }
    
    func buscarLugares(query: String) {
        let request = MKLocalSearch.Request()
        request.naturalLanguageQuery = query
        request.region = locationManager.region
        
        let search = MKLocalSearch(request: request)
        
        search.start { response, error in
            if let error = error {
                print("Error buscando lugares: \(error.localizedDescription)")
                return
            }
            
            guard let items = response?.mapItems else { return }
            
            puntos = items.prefix(10).map { item in
                PuntoMapa(
                    nombre: item.name ?? "Lugar",
                    coordenada: item.placemark.coordinate
                )
            }
        }
    }
}
