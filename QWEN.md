# Zig Raylib Test Project

## Project Overview

This is a Zig project that uses the raylib graphics library to create a simple desktop application with a graphical user interface. The project demonstrates basic UI elements like buttons, shapes, and text rendering using raylib bindings for Zig.

### Key Technologies
- **Language**: Zig (version 0.15.2+)
- **Graphics Library**: raylib (via raylib-zig bindings)
- **Build System**: Zig build system

### Architecture
- The project consists of a main executable (`src/main.zig`) that creates a window and renders UI elements
- A library module (`src/root.zig`) containing reusable functions and tests
- Dependencies managed via `build.zig.zon` with raylib-zig as the primary dependency

## Building and Running

### Prerequisites
- Zig compiler (version 0.15.2 or later)

### Build Commands
```bash
# Build the project
zig build

# Run the application
zig build run

# Run tests
zig build test
```

### Project Structure
```
D:\raylib-test/
├── build.zig          # Main build script defining targets and dependencies
├── build.zig.zon      # Package manifest with dependencies and metadata
├── src/
│   ├── main.zig       # Main application entry point with UI rendering
│   └── root.zig       # Library module with utility functions and tests
├── .zig-cache/        # Zig build cache (auto-generated)
└── zig-out/           # Build output directory (auto-generated)
```

## Features

The application demonstrates:
- Creating a resizable window with raylib
- Drawing basic shapes (rectangles, circles, lines)
- Rendering text with different colors and sizes
- Implementing a clickable button with hover effects
- Basic UI layout with side navigation panel
- Mouse interaction handling
- State management (click counter)

## Development Conventions

- Uses Zig's standard formatting and naming conventions
- Follows raylib's API patterns for graphics operations
- Includes basic unit tests in the root module
- Modular design separating UI rendering from application logic

## Dependencies

- **raylib-zig**: Zig bindings for the raylib graphics library
  - Version: 5.6.0-dev (commit cd71c85d571027ac8033357f83b124ee051825b3)
  - Repository: https://github.com/raylib-zig/raylib-zig (devel branch)

## Customization

To modify the application:
1. Edit `src/main.zig` to change the UI layout, colors, or functionality
2. Add new functions to `src/root.zig` for shared utilities
3. Update `build.zig` to add new dependencies or build options
4. Run `zig build run` to see changes

## QuickJS Integration

The project now includes QuickJS for JavaScript evaluation. The integration has been set up with:
- QuickJS dependency added to `build.zig.zon`
- QuickJS import in `src/main.zig`
- Runtime and context initialization
- Example showing how to evaluate JavaScript expressions

Note: There was an issue with garbage collection assertion failures when evaluating certain JavaScript expressions. The current implementation demonstrates the integration while avoiding the problematic evaluations that caused crashes.