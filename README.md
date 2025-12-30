# Rune Trace ✍️✨

Un prototipo independiente desarrollado en **Godot 4.5** para perfeccionar sistemas de **Input de Reconocimiento de Gestos** (Gesture Recognition).

## 🎯 Objetivo del Proyecto
El propósito de este repositorio es **aislar la mecánica de dibujo** de cualquier lógica de juego (mana, daño, enemigos). 

El foco está puramente en el "Game Feel":
1.  **Precisión:** Implementación del algoritmo *$1 Unistroke Recognizer*.
2.  **Feedback Visual:** Visualización del trazo (`Line2D`) y respuesta inmediata de la UI.
3.  **Portabilidad:** Crear un script (`DollarRecognizer.gd`) agnóstico que pueda ser reutilizado en futuros proyectos RPG o de Magia.

## 🛠 Características
- **Algoritmo $1 Unistroke:** Portado desde TypeScript a GDScript nativo.
- **Sistema de Grabación:** Herramienta de debug para grabar nuevos gestos y obtener sus coordenadas vectoriales.
- **UI Reactiva:** Muestra la runa detectada y el porcentaje de precisión.
- **Dock de Referencia:** Barra inferior que muestra al jugador las runas disponibles.

## 🎮 Controles
- **Click Izquierdo + Arrastrar:** Dibujar una runa en el lienzo.
- **Espacio:** (Modo Debug) Imprime en consola el array de puntos del último dibujo para facilitar la creación de nuevas runas.

## 📂 Estructura Clave
- `DollarRecognizer.gd`: Lógica matemática pura (sin dependencias de nodos).
- `GestureController.gd`: Maneja el input del jugador y la visualización.
- `assets/`: Contiene los sprites de las runas.

---
*Proyecto creado como laboratorio de pruebas para Honk Magic Labs.*
