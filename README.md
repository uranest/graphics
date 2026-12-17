# graphics

One `Window` / `Color` / `Event` API. Pick the backend with the `use` line.

<p align="center">
  <img src="logo.png" width="96" alt="Ura graphics">
</p>

```
  your pixels
       │
       ▼
  Window::create / poll / draw / present
       │
       ├── @/graphics/sdl2     (default)
       ├── @/graphics/raylib
       └── @/graphics/opengl
```

<p align="center">
  <img src="assets/pipeline-light.svg" width="520" alt="sdl2 raylib opengl through ura build">
</p>

## Install

```
ura install graphics
```

System libs:

```
sudo apt install libsdl2-dev    # or: brew install sdl2
```

## Open a window

```ura
use "@/core"
use "@/graphics/sdl2"

fn main() i32:
    match Window::create(String::create("hello"), 640, 480):
        case fail(e):
            io::err(e.chars())
            return 1
        case pending():
            return 1
        case ok(win):
            while win.is_open():
                ev Event
                while win.poll(&ev):
                    pass
                win.present()
            return 0
```

`operator clean` frees the window when it leaves scope.

## Backends

| Use line | Links |
|---|---|
| `use "@/graphics/sdl2"` | libSDL2 |
| `use "@/graphics/raylib"` | libraylib |
| `use "@/graphics/opengl"` | OpenGL (+ SDL for the window) |

## Ecosystem

<p align="center">
  <img src="assets/ecosystem-light.svg" width="520" alt="graphics in the ura package ecosystem">
</p>

## See also

- [uranest/Raytracer](https://github.com/uranest/Raytracer)
