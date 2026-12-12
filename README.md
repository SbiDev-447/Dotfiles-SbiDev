![Wallpapers](./00-files/image.webp)
<div align="center">

# Dotfiles by SbiDev-447

![Debian](https://img.shields.io/badge/Debian-13%20Trixie-blue?logo=debian&style=for-the-badge)
![Wayland](https://img.shields.io/badge/Wayland-Niri%20%7C%20Sway-brightgreen?logo=wayland&style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT%20%26%20GPLv3-blue?style=for-the-badge)
![Neovim](https://img.shields.io/badge/Neovim-LazyVim-57A143?logo=neovim&style=for-the-badge)
![Fuzzel](https://img.shields.io/badge/Launcher-Fuzzel-orange?style=for-the-badge)
![Waybar](https://img.shields.io/badge/Bar-Waybar-blueviolet?style=for-the-badge)
![Kitty](https://img.shields.io/badge/Terminal-Kitty-000000?style=for-the-badge)
![Foot](https://img.shields.io/badge/Terminal-Foot-8fba58?style=for-the-badge)
![Alacritty](https://img.shields.io/badge/Terminal-Alacritty-e0c3c8?style=for-the-badge)

**Colección de dotfiles, configuraciones y scripts** diseñados para el compositor [Niri](https://github.com/YaLTeR/niri) en **Debian 13 Trixie**, con soporte secundario para [Sway](https://swaywm.org/).  
Cubre personalización de entorno, gestión de energía y ahorro OLED, lanzadores rápidos con **Fuzzel**, barra de estado **Waybar**, terminales **Kitty** & **Alacritty** (tema oscuro y claro) y **Foot** (tema claro SbiDev), editor **Neovim** con **LazyVim** (basado en GentlemanDots) y utilidades CLI propias.

Waybar, Fuzzel, Kitty, Alacritty, Foot, Mako y Neovim son **compartidos**: un solo árbol de configuración sirve a los dos compositores. Solo la configuración del compositor y sus atajos viven aparte, en `SbiDev-Niri/` y `SbiDev-Sway/`.

The repository also includes a shared Tmux setup with TPM-managed plugins.
</div>

---

<div align="center">


### 🖼️ Necesitas Wallpapers? Busca en mi Colección Personal!


---> [**Shell-Of-Walls Wallpapers Repo**](https://github.com/SbiDev-447/Shell-Of-Walls) <---

</div>

---

## 📚 Documentación

| Sección | Descripción |
|---------|-------------|
| [🔑 Atajos de Teclado (Niri)](00-documentation/niri-keybindings.md) | Atajos, modelo de columnas y capturas de pantalla. |
| [🚀 Scripts](00-documentation/scripts.md) | Scripts para energía, wallpapers, lanzadores, temas y utilidades CLI. |
| [⚙️ Configuraciones Incluidas](00-documentation/configurations.md) | Detalles de Niri, Fuzzel, Neovim, Waybar, Kitty, Alacritty, Foot, Fastfetch y Tmux. |
| [🔧 Requisitos e Instalación](00-documentation/installation.md) | Dependencias, pasos de instalación y explicación de `install-scripts.sh`. |
| [🐛 Solución de Problemas](00-documentation/troubleshooting.md) | Soluciones a problemas comunes. |
| [Tmux](00-documentation/configurations.md#tmux) | Shared terminal-multiplexer configuration and TPM plugin setup. |
| [📄 Licencia](00-documentation/license.md) | Licencias MIT y GPL-3.0 con los scripts bajo GPL. |

---

## 🚀 Quick Start

1. **Clonar el repositorio**: `git clone https://github.com/SbiDev-447/Dotfiles-SbiDev.git && cd Dotfiles-SbiDev`
2. **Inicializar los submódulos**: `git submodule update --init` (incluye TPM para Tmux).
3. **Instalar dependencias**: Consulta [Requisitos e Instalación](00-documentation/installation.md#dependencias).
4. **Instalar y configurar**: Ejecuta `./install-scripts.sh` y sigue [Requisitos e Instalación](00-documentation/installation.md#instalación).

---

## 📄 Licencia

Este repositorio usa doble licencia: MIT (configuraciones) y GPL-3.0 (scripts específicos). Detalles: [00-documentation/license.md](00-documentation/license.md).

<div align="center">

**Hecho con ❤️ y 🐢 por SbiDev**

Inspirado por el queridísimo [Gentleman Programming / Alan Buscaglia](https://github.com/Gentleman-Programming/Gentleman.Dots).

Copyright (c) 2026 SbiDev.

</div>
