# EECE 435L - Lab 11: Configuration and Deployment Tools

Author: Talia Semaan

This repository contains source code, build configuration, and the MSI and DEB packages for a small Hello World application.

## Files

- `helloworld.msi` - Windows MSI package (also provided as `helloworld_talia_semaan.msi`)
- `helloworld.deb` - Debian package (also provided as `helloworld_talia_semaan.deb`)
- `source/` and `source.zip` - C# Windows and C Linux application sources, README, and user guide
- `wix/Package.wxs` - WiX installer definition
- `metadata/control` - Debian package control metadata
- `evidence/validation.txt` - command-based build and installation checks

## Windows application and MSI

The MSI installs the self-contained C# application and its documentation under the current user's Local AppData directory. It can be installed without administrator rights.

Requirements: .NET 8 SDK and WiX Toolset v4 or later.

```powershell
dotnet publish source/helloworld.csproj -c Release -o publish
wix build -arch x64 wix/Package.wxs -o helloworld.msi
msiexec /i helloworld.msi /qb
```

Run `%LOCALAPPDATA%\Talia Semaan\HelloWorld\helloworld.exe` after installation. Uninstall it through Windows Settings > Apps > Installed apps.

## Linux application and DEB

The DEB contains a native C executable at `/usr/local/bin/helloworld`, plus its README and user guide under `/usr/share/doc/helloworld/`.

Requirements: GCC and Debian packaging tools (`dpkg-deb`). The included script creates a fresh staging directory, compiles the C program, assembles the package, and writes `helloworld.deb` in the repository root.

```powershell
wsl -u root bash -lc "bash '/mnt/c/Users/tsema/OneDrive/Documents/AUB/fall 26-27/EECE 435L/LAB 11 - Talia Semaan/scripts/build-deb.sh'"
```

In Debian or Ubuntu directly, run:

```bash
bash scripts/build-deb.sh
sudo dpkg -i helloworld.deb
helloworld
```

The Debian package can be removed with `sudo dpkg -r helloworld`.

## Package structure and metadata

An MSI uses a package database containing product properties, features, components, directories, and file records. In `wix/Package.wxs`, the package sets the product name, manufacturer, version, and upgrade code. The `Main` feature references a component; that component groups the executable, README, and user guide. The directory tree maps those files into the per-user installation directory. Windows Installer uses this metadata to install, upgrade, repair, and remove the application.

A DEB is an archive containing a control archive and a data archive. The control archive contains the `DEBIAN/control` metadata, which identifies the package name, version, architecture, maintainer, and description. The data archive contains the files placed into the target filesystem, such as the executable in `/usr/local/bin` and documentation in `/usr/share/doc/helloworld`. `dpkg` reads the control metadata to identify and manage the installed package.

## Conclusion

This lab demonstrates compiling small applications for Windows and Linux, describing their files and metadata in WiX and Debian package layouts, building MSI and DEB installers, and verifying installation and execution. MSI is managed by Windows Installer; DEB packages are managed by Debian tools such as `dpkg`. The RPM exercise in the handout is optional and is not included in this submission.

## Application output

Windows and Linux both print:

```text
Hello, World from Talia_Semaan!
```
