# raylib + C3 + nobs hello world

Minimal Windows demo that builds a C3 raylib window through nobs.

## Build

```powershell
nobs
```

The project imports the registered [raylib](https://github.com/nobs-build/raylib) nobs project. The `build` target uses the registered nobs `c3c` toolchain with `C3C_FILES` to compile `src/main.c3`, after `raylib/raylib::build` produces `raylib.lib`.

## Registry setup

Nobs keeps machine-local registry data in:

```text
%APPDATA%\nobs\.nobs_registry.txt
```

First detect the C/C++ toolchains used by raylib:

```powershell
nobs --find-compilers
```

Register the raylib project from the raylib repository root:

```powershell
cd E:\src\raylib
nobs -r
```

The registry should then contain a project entry like:

```make
projects {
  raylib "E:\src\raylib\.nobs_project.txt"
}
```

This demo also needs the C3 compiler registered as a nobs tool:

```make
tools {
  c3c {
    tool_type = "c3c"
    toolchain_path = "C:\C3"
  }
}
```

If your C3 install lives somewhere else, change `toolchain_path` to the directory that contains `c3c.exe`.
