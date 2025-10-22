# Enemy Slice Shaders 🗡️

A Unity3D shader project demonstrating real-time slicing effects using vectors and HLSL shaders. This is the sample project for the talk **"Vectors & Shaders"** presented at the 1st UDI Gamedev Meeting.

📊 [View Presentation Slides](https://docs.google.com/presentation/d/1EDmnF3IpGSKTGTgpn0LmKLVqn-bx2JRVMhL1wwkCkaM)

![Enemy Slice Effect](README~/ingame-enemy-slice.png)

## 🎯 Overview

This project showcases how to create a dynamic slicing effect in Unity using Shader Graph and custom HLSL functions. The shader creates a realistic cutting effect with:

- **Dynamic slice positioning** - Cut at any position and angle
- **Blood effect on edges** - Red bleeding effect along the cut line
- **Procedural noise** - Natural-looking irregular cuts
- **Smooth fade transitions** - Gradual color fading near the cut
- **Real-time performance** - Optimized for game use

## 🛠️ Technical Features

### Shader Implementation

The core slicing logic is implemented in HLSL (`PieceSlicingInclude.hlsl`) with:

- **Vector mathematics** for cut line calculations using dot products
- **Trigonometric functions** to handle rotation angles
- **Noise-based displacement** for organic cut edges
- **Distance-based color blending** for blood effects
- **Step functions** for efficient visibility calculations

### Key Concepts Demonstrated

1. **Vector Projections** - Using dot product to calculate distance from cut line
2. **Normal Vectors** - Computing perpendicular vectors for cut direction
3. **Polar to Cartesian Conversion** - Transforming angles to direction vectors
4. **Lerp Operations** - Smooth color transitions and fading
5. **Shader Graph Integration** - Custom HLSL function nodes

## 🚀 Getting Started

### Prerequisites

- Unity 2021.3 or later (URP recommended)
- Shader Graph package
- Universal Render Pipeline (URP)

### How to Use

1. Open the `EnemySliceShaderScene` in the Scenes folder
2. Press Play to see the slicing effect in action
3. Examine the `PieceShaderGraph` to understand the shader structure
4. Modify the shader parameters:
   - `_CutPosition` - Controls where the cut occurs (Vector2)
   - `_CutAngle` - Controls the angle of the cut in degrees (Float)

## 🎓 Learning Resources

This project is designed to teach:

- **Vector Mathematics** in shader programming
- **HLSL shader** development in Unity
- **Shader Graph** custom function integration

## 🎮 Use Cases

This shader technique can be used for:

- Enemy death effects in action games
- Fruit slicing mechanics (Fruit Ninja-style)
- Destructible objects
- Visual feedback for sword/blade attacks
- Puzzle game mechanics

## 📝 License

This project is provided as educational material for the "Vectors & Shaders" talk. Feel free to use and modify for learning purposes.

## 👤 Author

Created for the 1st Uberlândia/MG Gamedev Meeting presentation on vectors and shader programming.

## 🙏 Acknowledgments

- Unity Technologies for Shader Graph
- UDI Gamedev Meeting community
- All attendees of the "Vectors & Shaders" talk

---

*For questions or discussions about the implementation, please refer to the presentation slides or reach out to the community.*