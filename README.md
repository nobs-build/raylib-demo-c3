# raylib + C3 + nobs hello world

Minimal Windows demo that builds a C3 raylib window through nobs.

## Build

```powershell
C:\nobs\nobs.exe
```

The project imports the registered `raylib` nobs project. The `build` target uses the registered nobs `c3c` toolchain with `C3C_FILES` to compile `src/main.c3`, after `raylib/raylib::build` produces `raylib.lib`.

The app links raylib through nobs `LIB` and `LIBPATH`.

Nobs reports the executable as `out/c3c-3/app/build/raylib_hello.exe`. With the current local `c3c`, the physical file is still emitted as `out/c3c-3/app/build/raylib_hello.exe.exe`.
