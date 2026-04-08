# Tienda Local — Frontend Flutter

Aplicación multiplataforma (Desktop Windows + Android) para gestión de punto de venta.
Funciona offline-first con SQLite local y sincronización opcional con el backend.

> Repositorio del backend: [tienda-local-backend](https://github.com/netogithub/tienda-local-backend)

## Stack

| Capa | Tecnología |
|------|-----------|
| Framework | Flutter 3 |
| Base de datos local | SQLite via drift |
| HTTP client | Dio |
| Inyección de dependencias | get_it |

## Setup

```bash
flutter pub get

# Generar código de drift (base de datos local)
dart run build_runner build --delete-conflicting-outputs

flutter run -d windows   # Desktop Windows
flutter run              # Android conectado
```

## Conectar al backend

En `lib/core/api/api_client.dart` cambia la URL base:

```dart
// Desarrollo local
static const String _baseUrl = 'http://127.0.0.1:8000/api';

// Producción
static const String _baseUrl = 'https://tienda-local-api.onrender.com/api';
```

## Fases del proyecto

- [x] **Fase 1** — Estructura base Flutter + SQLite
- [ ] **Fase 2** — Módulos Productos, Inventario, Ventas (UI)
- [ ] **Fase 3** — Sincronización offline completa
- [ ] **Fase 4** — Reportes + exportación PDF/Excel
- [ ] **Fase 5** — Google Sheets + límites de plan en UI
- [ ] **Fase 6** — Empaquetado y distribución