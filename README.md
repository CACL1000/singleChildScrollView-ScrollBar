# 📱 Flutter UI Scroll & Responsive Layouts

Este proyecto de **Flutter** está diseñado como una **colección de ejemplos prácticos** que muestran diferentes técnicas de **scrolling** y la **implementación de layouts responsivos**.  
Su propósito es servir como una guía clara y funcional para aprender, practicar y aplicar conceptos esenciales de interfaz de usuario (UI) en Flutter.

---

## 🚀 Funcionalidades Incluidas

### 🧭 Tipos de Scroll

- **Scroll Vertical:**  
  Ejemplo clásico de desplazamiento vertical con `SingleChildScrollView` y `ListView`.

- **Scroll Horizontal:**  
  Implementación de listas o carruseles desplazables horizontalmente.

- **Scroll con Scrollbar:**  
  Muestra cómo añadir una `Scrollbar` visible para mejorar la navegación y dar una referencia visual de la posición del scroll.

- **Scroll con Imágenes:**  
  Demostración de un `GridView.builder` que carga una galería de imágenes desde los **assets locales**, optimizando el rendimiento para listas grandes.

---

### 🧩 Layouts Responsivos

- **Responsive Layout Dinámico:**  
  Ajusta automáticamente el tamaño de fuentes y la disposición de los elementos según el ancho de la pantalla.  
  Ideal para garantizar legibilidad tanto en dispositivos móviles como en pantallas grandes (tabletas o web).

- **Side-by-Side Layout:**  
  Diseño adaptable que muestra:
  - Una sola columna en pantallas estrechas.  
  - Dos columnas lado a lado en pantallas más anchas.

---

### ⚙️ Funcionalidades Específicas de la Plataforma

- **Detección de Plataforma:**  
  Identifica el sistema operativo actual (Android, iOS, Web, Windows, macOS o Linux) y muestra el ícono y mensaje correspondientes.  
  Útil para implementar comportamientos específicos por plataforma.

- **Bloqueo de Orientación:**  
  La aplicación está configurada para ejecutarse únicamente en **modo retrato (vertical)**.  
  Si el usuario gira el dispositivo, se muestra una advertencia solicitando volver a la orientación adecuada.

---

## 🧱 Estructura del Proyecto

```
lib/
├── main.dart                 # Punto de entrada de la aplicación.
├── app.dart                  # Widget principal: MaterialApp, tema y rutas.
├── core/
│   └── theme/                # Definición de paleta de colores y estilos.
├── presentation/
│   ├── pages/                # Cada pantalla de ejemplo (scroll, responsive, etc.).
│   └── widgets/              # Widgets reutilizables (Drawer, Warning, etc.).
assets/
└── img/                      # Imágenes locales para demostraciones.
```

---

## 🧰 Instalación y Ejecución

Sigue estos pasos para correr el proyecto en tu entorno local:

```bash
# 1. Clonar el repositorio
git clone https://github.com/CACL1000/singleChildScrollView-ScrollBar.git

# 2. Entrar al directorio
cd singleChildScrollView-ScrollBar

# 3. Instalar dependencias
flutter pub get

# 4. Ejecutar la aplicación
flutter run
```

## 🧑‍💻 Autor

Desarrollado por [**CACL1000**](https://github.com/CACL1000)  
Proyecto educativo y demostrativo de interfaces UI en Flutter.
