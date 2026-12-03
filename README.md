# Craft Hub Test App

Windows x64 pilot program for the test catalog. It opens a window showing its name and version.

Run `pwsh ./packaging/build.ps1 -OutputDirectory <path>` with Rust for `x86_64-pc-windows-msvc`, the Windows SDK and WiX 5.0.2. Sign the MSI with the pilot’s local Authenticode certificate, then calculate SHA-256 over the signed MSI and write `SHA256SUMS.txt`. Keep the private key local. Trust only the public certificate inside the Windows Sandbox or snapshot VM used for the pilot.
