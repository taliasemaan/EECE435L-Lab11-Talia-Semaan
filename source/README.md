# Hello World - Talia Semaan

This lab contains the source code for the Hello World application used to create MSI and DEB packages.

## Windows C# application

Requirements: .NET 8 SDK.

```powershell
cd source
dotnet restore
dotnet publish -c Release -r win-x64 --self-contained true
dotnet bin\Release\net8.0\win-x64\publish\helloworld.exe
```

## Linux C application

Requirements: GCC.

```bash
cd source
gcc -o helloworld helloworld.c
./helloworld
```
