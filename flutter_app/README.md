Proyecto Flutter: Alquiler de Autos

Descripción
- Aplicación Flutter que implementa en memoria la gestión de vehículos, clientes, reservas y entregas.
- No usa base de datos ni backend; persiste todo en listas durante la ejecución.

Requisitos
- Tener instalado Flutter SDK (https://flutter.dev/docs/get-started/install)
- Tener conexión a internet para descargar dependencias la primera vez

Cómo ejecutar
1) Abrir terminal y situarse en la carpeta del proyecto Flutter:

```bash
cd "${PWD}/flutter_app"
```

2) Obtener dependencias:

```bash
flutter pub get
```

3) Ejecutar la app en un emulador o dispositivo conectado:

```bash
flutter run
```

Notas
- La app incluye un botón en la pantalla de estadísticas para sembrar datos de ejemplo (vehículos y clientes) para probar rápidamente.
- La persistencia es únicamente en memoria: al cerrar la app se pierden los datos.

