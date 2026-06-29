# raylib + C3 + nobs hello world

Minimal Windows demo that builds a C3 raylib window through nobs.



## Setup

### Compilers

First detect the C/C++ toolchains used by raylib:

```powershell
nobs --find-compilers
```

This creates the registry file and prints path where you can find it.

This demo obviously needs the C3 compiler registered as a nobs tool, so open the previously created path and insert following under tools:

```make
tools {
  c3c {
    tool_type = "c3c"
    toolchain_path = "C:\C3"
  }
}
```

If your C3 install lives somewhere else, change `toolchain_path` to the directory that contains `c3c.exe`.

If `nobs --find-compilers` did not register MSVC, add an `msvc` tool entry manually. Adjust the version and paths to your Visual Studio installation:

```diff
tools {
  c3c {
    tool_type = "c3c"
    toolchain_path = "C:\C3"
  }

+  msvs_x64_14_43_34808 {
+    tool_type = "msvc"
+    toolset_version = "14.43.34808"
+    visual_studio_version = "2022"
+    toolchain_edition = "BuildTools"
+    arch = "x64"
+    vs_path = "C:\Program Files (x86)\Microsoft Visual Studio\"
+    toolset_path = "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Tools\MSVC\14.43.34808"
+  }
}
```

Visual_studio_version, toolchain_edition and toolset_version are optional. It's recommended to set at least visual_studio_version.

### Raylib

Clone and register raylib repo with added nobs build:

```powershell
git clone https://github.com/nobs-build/raylib
cd raylib
nobs -r
```

The registry should then contain a project entry like:

```make
projects {
  raylib "E:\src\raylib\.nobs_project.txt"
}
```

## Build

The example is minimal so to build enter demo directory and run:

```powershell
nobs
```

You should find created binary under out/.../raylib_hello.exe
