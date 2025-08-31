# MapKitapp

MapKitapp es una aplicación de ejemplo desarrollada en SwiftUI que utiliza MapKit para mostrar mapas, rutas, anotaciones y la funcionalidad Look Around. Este proyecto está diseñado para aprender y practicar el uso de mapas en iOS, así como la integración de patrones modernos de arquitectura y componentes visuales personalizados.

## Tabla de Contenidos
- [Características](#características)
- [Requisitos](#requisitos)
- [Instalación](#instalación)
- [Estructura del Proyecto](#estructura-del-proyecto)
- [Uso](#uso)
- [Capturas de Pantalla](#capturas-de-pantalla)
- [Contribuciones](#contribuciones)
- [Licencia](#licencia)

## Características
- Visualización de mapas con MapKit y SwiftUI
- Anotaciones personalizadas para usuario, destino y puntos de interés
- Cálculo y visualización de rutas con polilíneas
- Vista Look Around integrada
- Manejo de permisos de localización y errores
- Arquitectura MVVM

## Requisitos
- Xcode 15 o superior (recomendado Xcode 16)
- iOS 17 o superior
- Swift 5.9 o superior

## Instalación
1. Clona este repositorio:
   ```sh
   git clone https://github.com/tuusuario/MapKitapp.git
   ```
2. Abre `MapKitapp.xcodeproj` en Xcode.
3. Selecciona un simulador o tu dispositivo físico.
4. Compila y ejecuta la app.

## Estructura del Proyecto
```
MapKitapp/
├── ContentView.swift
├── Info.plist
├── MapKitappApp.swift
├── Assets.xcassets/
├── Features/
│   ├── Manager/
│   │   └── LocationManager.swift
│   └── Presentation/
│       ├── Components/
│       │   ├── AnimatedMarker.swift
│       │   └── IconView.swift
│       ├── HomeView/
│       │   └── HomeView.swift
│       └── MapView/
│           ├── View/
│           │   ├── MapView.swift
│           │   └── Components/
│           │       └── MapViewComponents.swift
│           └── ViewModel/
│               └── MapViewModel.swift
└── MapKitapp.xcodeproj/
```

## Uso
- Al abrir la app, se solicita permiso de localización.
- El mapa muestra la ubicación actual del usuario.
- Toca en el mapa para calcular y mostrar una ruta desde tu ubicación hasta el punto seleccionado.
- Usa los controles para cambiar el estilo del mapa o activar la vista Look Around si está disponible.


## Contribuciones
¡Las contribuciones son bienvenidas! Por favor, abre un issue o un pull request para sugerir mejoras o reportar errores.

## Licencia
Este proyecto está bajo la licencia MIT. Consulta el archivo [LICENSE](LICENSE) para más detalles.
