# 🚀🎵 Cumbia Estelar

**Cumbia Estelar** es un videojuego de estilo *Shoot 'em up* con estética retro, Fue desarrollado  para la empresa de tecnología **Por-Usb**.

Este proyecto no es solo un juego: es una herramienta estratégica de **gamificación** diseñada para fidelizar clientes y potenciar las ventas online mediante una experiencia nostálgica y desafiante.

---

## 📖 Descripción Detallada del Proyecto

El juego transporta a los usuarios a una batalla espacial con gráficos **Pixel Art de 16-bits** y una banda sonora original al ritmo de cumbia. Está diseñado para sesiones rápidas e intensas (aprox. 3 minutos) donde la habilidad del jugador se traduce directamente en beneficios reales.

### 🎮 Experiencia de Juego
* **Selección de Naves:** El jugador puede elegir entre diferentes naves antes de iniciar, cada una con su estilo visual.
* **Dificultad Progresiva:** El juego consta de un nivel infinito donde la dificultad aumenta automáticamente cada 30 segundos, incrementando la cantidad y agresividad de los enemigos.
* **Tutorial Interactivo:** Incluye un nivel introductorio para enseñar las mecánicas de movimiento y disparo antes de la acción real.
* **Atmósfera Retro:** Todo el arte y los efectos de sonido fueron diseñados para evocar la época dorada de los videojuegos de los 90s.

### 🏆 Sistema de Recompensas y Negocio
El núcleo del proyecto es su integración con el modelo de negocio de Por-Usb:
* **Conversión de Puntos a Descuentos:** Al finalizar la partida (Game Over), el sistema calcula un **código de descuento único** basado en el tiempo de supervivencia y el puntaje obtenido.
* **Incentivos Dinámicos:** Los descuentos varían entre un **5% y un 15%**, motivando al jugador a mejorar su habilidad para obtener mejores precios.
* **Validación de Seguridad:** Los códigos generados tienen una validez de 72 horas y el sistema valida que solo se pueda usar un cupón por transacción para evitar abusos.

---

## 🛠️ Arquitectura Técnica

El sistema utiliza una **Arquitectura Modular** robusta que separa el cliente (juego) de la lógica de negocio (API), garantizando seguridad y escalabilidad.

### Stack Tecnológico
| Área | Tecnología | Descripción |
| :--- | :--- | :--- |
| **Frontend** | **Godot Engine 4.x** | Motor de juego, lógica en GDScript, sistema de partículas y UI. |
| **Backend** | **Python (Flask)** | API RESTful que gestiona la lógica de negocio, sesiones y generación de cupones. |
| **Base de Datos** | **MySQL** | Base de datos relacional para registrar usuarios, historiales de partidas y códigos emitidos. |
| **Seguridad** | **Token Bearer & SSL** | Protección de endpoints y cifrado de datos sensibles de usuarios. |

---

## 📂 Estructura del Proyecto

El código fuente está organizado modularmente para facilitar el mantenimiento y la escalabilidad:

```text
CumbiaEstelar/
├── res/
│   ├── assets/        # Recursos (Sprites, Música 16-bit, Fuentes)
│   ├── Escene/        # Escenas: Menú, Selección de Nave, Nivel 1, Tutorial
│   ├── script/        # Lógica GDScript (Movimiento, Enemigos, Power-ups)
│   └── icon.svg
├── backend/           # API Python (Flask) con endpoints de validación
└── docs/              # Documentación de arquitectura y diseño

🔌 Especificación de API
El juego se comunica con el backend mediante una API RESTful utilizando JSON.

Endpoints Principales:
1. Iniciar Partida
POST /api/game/start


Descripción: Crea una nueva sesión de juego.


Respuesta: Retorna el gameSessionId.

2. Finalizar Partida
POST /api/game/end


Descripción: Registra el puntaje y tiempo final.


Respuesta: Genera y devuelve el rewardCode (Código de descuento).

👥 Equipo de Desarrollo 


Jarvi Barona - Jefe de Desarrollo


Sebastián Porflit - Cliente (Por-Usb)

Estado: MVP Finalizado. Mantenimiento a cargo de Por-Usb.

> **Contacto:** jarvistevel@hotmail.com
> Hecho en Chile 🇨🇱