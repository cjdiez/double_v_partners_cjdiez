# Prueba Técnica - Gestión de Usuarios

Este es un proyecto Flutter desarrollado como parte de una prueba técnica. La aplicación permite a los usuarios gestionar una lista de contactos, incluyendo sus datos personales y múltiples direcciones.

## Características

- **Lista de Usuarios:** Visualiza una lista de todos los usuarios guardados.
- **Creación de Usuarios:** Un formulario guiado por pasos para añadir nuevos usuarios con su nombre, apellido y fecha de nacimiento.
- **Gestión de Direcciones:** Permite añadir múltiples direcciones a cada usuario, seleccionando país, estado y ciudad.
- **Detalle de Usuario:** Muestra la información completa de un usuario, incluyendo sus direcciones.
- **Mapa Interactivo:** Para cada dirección, se ofrece un botón que abre la ubicación en la aplicación de mapas del dispositivo.
- **Persistencia de Datos:** La información de los usuarios se guarda localmente en el dispositivo utilizando `shared_preferences`.
- **Soporte de Internacionalización (i18n):** Todos los textos de la aplicación están centralizados para facilitar su traducción (actualmente en inglés).
- **Pruebas Unitarias y de Widgets:** Cobertura de pruebas para la lógica de negocio y los componentes de la interfaz de usuario.

## Arquitectura

El proyecto sigue una arquitectura limpia, diseñada para ser escalable, mantenible y testeable. Las capas principales son:

- **Dominio:** Contiene la lógica de negocio pura y las entidades del modelo (ej. `User`, `Address`), así como los contratos de los repositorios y los casos de uso (`GetUsersUseCase`, `SaveUserUseCase`).
- **Datos:** Implementa los repositorios definidos en el dominio y gestiona el origen de los datos (en este caso, `SharedPreferences`).
- **Presentación:** Contiene la UI (Widgets) y los ViewModels, que actúan como intermediarios entre la UI y los casos de uso.

### Gestión de Estado

Se utiliza el paquete `provider` para la gestión de estado, siguiendo el patrón `ViewModel` (también conocido como `ChangeNotifier`). El `UserViewModel` centraliza el estado de los usuarios y la lógica de la interfaz, notificando a los widgets cuando los datos cambian.

## Pruebas (Testing)

El proyecto incluye un conjunto de pruebas para garantizar la calidad del código:

- **Pruebas Unitarias:** Se prueban los `ViewModels` y los `Casos de Uso` de forma aislada utilizando el paquete `mockito` para simular dependencias.
- **Pruebas de Widgets:** Se prueba la `HomeScreen` para verificar que la UI reacciona correctamente a los diferentes estados del `ViewModel` (carga, lista vacía, lista con datos).

Para ejecutar las pruebas, utiliza el siguiente comando en la terminal:

```bash
flutter test
```

## Cómo Empezar

Para ejecutar el proyecto en tu máquina local, sigue estos pasos:

1.  **Clona el repositorio:**
    ```bash
    git clone <URL_DEL_REPOSITORIO>
    ```

2.  **Instala las dependencias:**
    ```bash
    flutter pub get
    ```

3.  **Genera los archivos de localización:**
    ```bash
    flutter gen-l10n
    ```

4.  **Genera los archivos "mock" para las pruebas (necesario para que las pruebas pasen):**
    ```bash
    flutter pub run build_runner build --delete-conflicting-outputs
    ```

5.  **Ejecuta la aplicación:**
    ```bash
    flutter run
    ```
