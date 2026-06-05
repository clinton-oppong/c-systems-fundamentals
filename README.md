# C Systems Fundamentals

Hands-on C curriculum built on ARM64 (Apple Silicon M1). Each program targets a specific concept at the systems level — memory layout, pointer arithmetic, stack behavior, and compiler output. Written from first principles with no tutorials.

**Platform:** macOS / ARM64 (aarch64) — all assembly output is ARM64, not x86.

---

## Lessons

| File | Concept |
|---|---|
| `hello.c` | Compilation pipeline: source → preprocessor → assembler → linker → binary |
| `types.c` | Primitive types, sizes on ARM64, signed/unsigned ranges |
| `pointers.c` | Pointer declaration, address-of operator, dereferencing, indirect mutation |
| `arrays.c` | Arrays as contiguous memory, pointer-array equivalence, pointer arithmetic |
| `strings.c` | Strings as `char` arrays, null terminator, `strlen` / `strcpy` / `strcmp` |
| `pass.c` | Pass by value vs pass by pointer — why mutation requires an address |
| `dynamic1.c` | Heap allocation with `malloc` / `free` |

---

## Projects

| File | Description |
|---|---|
| `digital_clock.c` | Real-time terminal clock using `time.h` and ANSI escape codes |
| `Ncurses.c` / `Ncurses2.c` | Terminal rendering with ncurses |
| `Arrow.c` | Interactive terminal UI — keyboard input and cursor movement via ncurses |

---

## Assembly Output (ARM64)

The compiler's view of `hello.c` at two optimization levels:

| File | Flags | Notes |
|---|---|---|
| `hello.s` | `-O0` | Unoptimized — every variable on the stack, explicit frame setup |
| `hello_O2.s` | `-O2` | Optimized — dead stores eliminated, registers used instead of stack |
| `strings.s` | `-O0` | String operations as the compiler sees them |

Comparing `-O0` vs `-O2` output is one of the first exercises in this curriculum — the differences reveal how the optimizer reasons about register allocation and stack usage.

---

## Build

Each file compiles standalone:

```sh
cc hello.c -o hello && ./hello
cc -O2 hello.c -S -o hello_O2.s   # regenerate optimized assembly
cc digital_clock.c -o digital_clock && ./digital_clock
cc Arrow.c -lncurses -o arrow && ./arrow
```

---

## Background

Built as part of a self-directed systems curriculum: C → ARM64 assembly → data structures → security. Target track: embedded/firmware security and medical device product security engineering.
