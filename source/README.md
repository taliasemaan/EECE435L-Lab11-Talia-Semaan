# Hello World - Talia Semaan

This lab contains the C# Windows and C Linux Hello World applications used to create the MSI and DEB packages.

## Windows C# application

Requirements: .NET 8 SDK.

```powershell
cd source
dotnet publish helloworld.csproj -c Release -o ..\publish
..\publish\helloworld.exe
```

## Linux C application

Requirements: GCC.

```bash
cd source
gcc -o helloworld helloworld.c
./helloworld
```
