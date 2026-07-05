# Bioluminescent Ocean

A mesmerizing procedural simulation of a bioluminescent ocean with interactive fluid dynamics and cinematic lighting, powered by WebGL and GLSL shaders. Explore how fluid viscosity and velocity influence the mesmerizing bioluminescent patterns and flow.

## Project Overview

### Description
The **Bioluminescent Ocean** project simulates the glowing, dynamic behavior of bioluminescent fluid under the ocean waves. Using GLSL fragment shaders, the project generates a visually stunning and interactive rendering of this natural phenomenon. The user can control the fluid's viscosity and velocity through intuitive sliders, watching in real-time as the fluid's flow and brightness patterns change.

### Features
- Procedural generation of bioluminescent ocean simulation using WebGL and GLSL
- Interactive sliders to control:
  - **Viscosity**: Determines the fluid's resistance to flow. High viscosity slows the motion and creates smoother patterns, while low viscosity creates more turbulent flows.
  - **Velocity**: Controls the speed and intensity of the fluid's motion, creating more dynamic or calmer animations.
- Cinematic lighting with a glowing effect in a dark ocean environment
- Full responsiveness, adapting to any screen size or resolution

### Visual Identity
The simulation adheres to a bioluminescent ocean theme with the following visual elements:
- **Color Palette**: Shades of cyan and blue, evoking the natural glow of bioluminescence (e.g., `#66CCCC`, `#33CCFF`, `#99FFFF`).
- **Typography**: Clean and modern typography using the "Open Sans" font.
- **Layout Personality**: Organic and smooth design with curved shapes and a simple, modern control panel for interaction.

## How to Run

1. Clone the repository:
   ```bash
   git clone <repository-url>
   ```
2. Navigate to the project directory:
   ```bash
   cd bioluminescent-ocean
   ```
3. Open the `index.html` file in any modern web browser (e.g., Google Chrome, Firefox) to view the simulation.

    **Note**: Ensure your browser supports WebGL. If WebGL is not supported, you might need to enable it in your browser settings or update your graphics drivers.

## Controls

The simulation provides the following interactive controls, located in the control panel at the bottom-left corner of the screen:

1. **Viscosity Slider**:
   - Adjust the fluid's viscosity to change the smoothness or turbulence of the motion.
   - **Range**: 0.1 (low viscosity, high turbulence) to 1.0 (high viscosity, smooth flow)
   - **Default Value**: 0.5

2. **Velocity Slider**:
   - Control the speed and intensity of the fluid's movement.
   - **Range**: 0.5 (slow movement) to 5.0 (fast, intense movement)
   - **Default Value**: 1.0

The current values of both sliders are displayed next to the respective control, and any changes to the sliders will instantly update the simulation.

## What It Demonstrates

This project showcases:

1. **Procedural Animation**: The fluid and light-like motion is entirely computed within the fragment shader using mathematical functions and time-based dynamics.
2. **Fluid Dynamics**: Real-time interaction with fluid properties such as viscosity and velocity.
3. **Advanced GLSL Techniques**:
   - UV mapping to simulate organic motion of fluid-like patterns.
   - Time-dependent sinusoidal functions to create glowing effects.
   - Dynamic user-controlled parameters passed as uniforms to the shader.
4. **Modern Web Development**: The application uses HTML, CSS, and JavaScript to create an interactive and visually appealing experience.
5. **Responsive Design**: The canvas adjusts dynamically to the browser window size for a seamless experience on different devices.

## Technology Stack

- **GLSL**: For creating the bioluminescent ocean simulation.
- **WebGL**: Browser support for rendering the simulation.
- **JavaScript**: For integrating WebGL shaders and handling user interactions.
- **HTML & CSS**: For layout and user interface.

## License
This project is released under the MIT License. Feel free to use, modify, and distribute as per the terms of the license.

---

We hope you enjoy exploring the beauty of the bioluminescent ocean! If you have any feedback or suggestions, feel free to contribute or reach out through the repository.