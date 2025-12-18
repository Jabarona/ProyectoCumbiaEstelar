# 🚀🎵 Cumbia Estelar

**Cumbia Estelar** es un videojuego tipo *Shoot 'em up* con estética retro desarrollado para la empresa **Por-Usb**. [cite_start]El proyecto combina gráficos pixel art de 16-bits, música cumbia y un sistema de gamificación diseñado para fidelizar clientes y aumentar las ventas mediante recompensas[cite: 182, 226, 303].

---

## 📖 Descripción del Proyecto

El jugador pilota una nave espacial enfrentando oleadas de enemigos cuya dificultad aumenta progresivamente. El objetivo principal es sobrevivir el mayor tiempo posible para obtener **códigos de descuento** canjeables en la tienda de Por-Usb.

### Características Clave
* [cite_start]**Mecánica Retro:** Estilo *Shoot 'em up* con dificultad progresiva que aumenta cada 30 segundos[cite: 387].
* [cite_start]**Sistema de Recompensas:** Generación de cupones de descuento (del 5% al 15%) válidos por 72 horas[cite: 246, 288].
* [cite_start]**Tecnología Web:** Ejecutable directamente desde navegadores compatibles con Chromium (Escritorio y Móvil)[cite: 243].
* [cite_start]**Estética:** Gráficos y música estilo retro 16-bits con temática de cumbia[cite: 234, 512].

---

## 🛠️ Arquitectura Técnica

[cite_start]El sistema utiliza una **Arquitectura Modular** separando la lógica del juego, la API y los datos[cite: 29].

### Stack Tecnológico
| Área | Tecnología | Descripción |
| :--- | :--- | :--- |
| **Frontend** | **Godot Engine** | [cite_start]Lógica de juego (GDScript), escenas y UI[cite: 35]. |
| **Backend** | **Python (Flask)** | [cite_start]API RESTful para gestión de sesiones y comunicación[cite: 35]. |
| **Base de Datos** | **MySQL** | [cite_start]Almacenamiento de usuarios, puntuaciones y cupones[cite: 35]. |
| **Infraestructura** | **Servidores Locales** | [cite_start]Alojamiento en servidores propios de Por-Usb[cite: 10]. |

---

## 📂 Estructura del Proyecto

[cite_start]La estructura de carpetas sigue un diseño modular para facilitar el mantenimiento[cite: 74, 75]:

```text
CumbiaEstelar/
├── res/
│   ├── assets/        # Recursos (Imágenes, Fuentes, Sonidos)
│   ├── Escene/        # Escenas del juego (.tscn)
│   ├── script/        # Lógica y scripts (.gd)
│   └── icon.svg
├── backend/           # API en Python (Flask)
└── docs/              # Documentación técnica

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