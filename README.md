# Cuculus

A double-door cuckoo clock animation.

That is all this repo is right now.

Two doors open. A bird comes out. It bobs. It goes back in. The doors close.

It is a QML prototype you can play in Qt today. It is **not** an Omarchy plugin... yet?

## Demo

![Cuculus animation demo](cuckoo.gif)

---

## What this is

- A self-contained QML window
- Classic two-pane doors that swing open
- A bird that pops *forward* through the opening
- Timing and easing meant to feel like a small mechanical toy, not a meme explosion

## What this is not

- Not an Omarchy plugin
- Not a bar widget
- Not hooked to the system clock
- Not packaged, themed, or installable with `omarchy plugin add`

If you came here expecting `sudo make bird`, you are early.

---

## Why it exists

Omarchy already has a clock.  
This is the animation that clock could potentially use if someone wanted to actually finish the job.

---

## Run the prototype

You need Qt 6 with Qt Quick.

### Option 1: Run from Qt Creator (easiest)

1. Open this folder in Qt Creator.
2. Select a Qt 6 kit (for example: Desktop Qt 6.11 MinGW 64-bit).
3. Build and run target `appcuculus`.

### Option 2: Run from terminal with CMake

From the repo root:

```bash
cmake -S . -B build
cmake --build build --config Debug
```

Then run the produced executable. Common locations on Windows are:

```bash
./build/appcuculus.exe
./build/Debug/appcuculus.exe
./build/Desktop_Qt_6_11_2_MinGW_64_bit_Debug/appcuculus.exe
```

### QML-only quick run (optional)

If you only want to preview the QML without the C++ entry point:

```bash
qml Main.qml
```

That quick run is fine for visuals, but the CMake app target (`appcuculus`) is the source of truth for this repo.