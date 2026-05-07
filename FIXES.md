# Event Management Practice Refactoring

Este proyecto ha sido refactorizado para corregir malas prácticas de arquitectura y aplicar patrones sólidos de desarrollo en Flutter, inspirados en Clean Architecture y principios SOLID.
  
## Mejoras Implementadas

### 1. Desacoplamiento de Capas (Data-Presentation)
- **Inversión de Dependencias:** El `HomeViewModel` ya no depende de la implementación concreta `MockEventRepository`. Ahora depende de un **Caso de Uso** (`GetEventsUseCase`) y este a su vez de una **Interfaz/Contrato** (`EventRepository`).
- **Interfaces:** Se creó la clase abstracta `EventRepository` en la capa de dominio para definir el contrato de datos.

### 2. Inyección de Dependencias (DI) Centralizada
- **Contenedor DI Propio:** Se implementó una clase `DI` (en `lib/di/dependency_injection.dart`) que actúa como **Service Locator**, similar al funcionamiento del contenedor de DI en .NET.
- **Tipos de Registro:** Soporta registro de `Singletons`, `LazySingletons` y `Factories`.
- **Uso en Pantallas:** Las pantallas ahora resuelven sus ViewModels a través del contenedor (`DI.get<HomeViewModel>()`), eliminando la instanciación manual y el uso de `late final` sin inicialización. 
- [Link](https://github.com/evertms/navigation_practice_isw332/commit/6890f6a0aaced8124b91871709dc982d04505f1b)

### 3. Implementación de Casos de Uso (Domain Layer)
- Se movió la lógica de negocio fuera del ViewModel hacia la capa de dominio.
- Se creó `GetEventsUseCase` para centralizar la obtención de eventos y el manejo de errores a nivel de negocio.
- [Link](https://github.com/evertms/navigation_practice_isw332/commit/6890f6a0aaced8124b91871709dc982d04505f1b)

### 4. Navegación y Rutas Centralizadas
- **AppRoutes:** Se creó una clase `AppRoutes` para centralizar la configuración de rutas y la lógica de navegación.
- **onGenerateRoute:** Se implementó `onGenerateRoute` para manejar rutas con parámetros complejos (como pasar un objeto `Event` completo) de forma segura.
- **Navegación Limpia:** Las vistas ya no usan `Navigator.push(MaterialPageRoute(...))` directamente, sino helpers como `AppRoutes.toDetail(context, event)`. Tampoco se tienen las rutas hardcodeadas en `app.dart`.
- [Link](https://github.com/evertms/navigation_practice_isw332/commit/19290cb1d9bc3b89f29e20c81366e0ebd3d8ae46), también en [este](https://github.com/evertms/navigation_practice_isw332/commit/b71c2725d833c093c8bf1e8c0f2f75d1c4f6e48d).

### 5. Robustez y Manejo de Errores
- **Error Handling:** El Repositorio, Caso de Uso y ViewModel ahora contemplan bloques `try-catch`.
- **Estado de Error en UI:** El ViewModel expone un `errorMessage` que la UI muestra al usuario, permitiendo además reintentar la operación.
- **Validación en Widgets:** El `EventCard` ahora valida que los datos del evento sean íntegros antes de intentar renderizarlos, evitando crashes por datos nulos o vacíos. 
- [Link](https://github.com/evertms/navigation_practice_isw332/commit/0646ed1c0180135354e87be9effe28ae4ad6ce6e)

### 6. Datos Mock Mejorados
- Se eliminó el uso de datos estáticos en `MockEventRepository`. Ahora los datos se inyectan en el constructor, facilitando las pruebas unitarias y la flexibilidad.

## Nueva Estructura de Carpetas

```
lib/
  ├── core/                 # Utilidades globales, rutas, errores
  │     └── routes/         # AppRoutes y configuración de navegación
  ├── data/                 # Implementaciones de repositorios
  │     └── repositories/   # MockEventRepository
  ├── di/                   # Contenedor de Inyección de Dependencias
  ├── domain/               # Capa de negocio (pura lógica Dart)
  │     ├── entities/       # Entidades de datos
  │     ├── repositories/   # Interfaces de repositorios (Contratos)
  │     └── usecases/       # Lógica de negocio (GetEventsUseCase)
  ├── presentation/         # Capa de UI (Widgets y ViewModels)
  │     ├── viewmodels/     # HomeViewModel
  │     ├── views/          # Pantallas (HomeScreen, etc.)
  │     └── widgets/        # Componentes reutilizables (EventCard)
  ├── app.dart              # Configuración principal de MaterialApp
  └── main.dart             # Punto de entrada e inicialización de DI
```

---
*Este proyecto ahora sigue estándares profesionales de escalabilidad y mantenibilidad.*
