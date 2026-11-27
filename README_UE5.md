# STROMX GAME STUDIO — UE5 Starter

This is a **starter source project**, not a finished GTA-scale game. It provides a C++ Unreal project foundation for Android + Windows, a third-person player camera, a GameMode, and a remote HTTPS health-check subsystem.

## Requirements
- Unreal Engine 5.6 (or migrate the project files to the installed UE5 minor version)
- Visual Studio 2022 with Game development with C++ for Windows builds
- Android Studio + Android SDK/NDK versions supported by the selected Unreal version for Android packaging
- A publicly reachable HTTPS backend for cloud features

## Open the project
1. Extract the folder.
2. Right-click `STROMXGameStudio.uproject` and generate IDE project files.
3. Open the project in Unreal Editor.
4. Let Unreal compile the C++ module.
5. Create a level and set it as the editor startup map.

## No localhost dependency
The cloud API URL is configured in `Config/DefaultEngine.ini`:
`ApiBaseUrl=https://api.example.com`

Replace this placeholder with your own deployed HTTPS API domain before testing cloud features. Do not use localhost or a private LAN URL for production.

## Implemented foundation
- C++ Unreal game module and targets
- Third-person character camera rig
- Default GameMode
- GameInstance cloud subsystem
- Remote HTTPS `GET /health` request
- Android/Windows project target foundation

## Not implemented yet
- Finished city/world art and level streaming
- Vehicle physics and vehicle content
- Mission editor and story systems
- Accounts, save synchronization, database and cloud storage
- Pixel Streaming deployment and TURN/STUN/WebRTC infrastructure
- Dedicated multiplayer servers
- Android touch controls, device profiles and performance QA
- Signed production builds

## Cloud architecture
Use the native game on-device for local rendering. Use Pixel Streaming on cloud GPU instances for streamed high-end sessions. A remote backend should manage authentication, player profiles, saves, downloadable content metadata and session allocation. Keep secrets on the server; never embed database credentials or private API keys in the game client.

## Important graphics note
Lumen and Nanite support varies by platform and device. Treat PC as the high-fidelity target. For Android, create a separate scalable rendering profile with baked/static lighting where needed, reduced material complexity, LODs, texture streaming and mobile-compatible effects.

## First verification checklist
- [ ] Project opens in the selected Unreal Engine version
- [ ] C++ module compiles
- [ ] Default map runs and spawns the player character
- [ ] Remote HTTPS health endpoint responds
- [ ] Windows Development build packages
- [ ] Android ASTC/ETC2 device build packages and launches
- [ ] Android frame-time and thermal tests pass


## Android-only source workflow (Termux)
This phone workflow is for editing and versioning source files, not running Unreal Editor.
1. Download and extract this ZIP under `~/STROMX/STROMXGameStudio` in Termux.
2. Run `bash termux_setup.sh` from the extracted project folder's parent only after the folder exists.
3. Use `nano Source/STROMXGameStudio/...` to edit C++ files and `git status` / `git add` / `git commit` to version changes.
4. Add a remote Git repository when you have created one. Do not put access tokens directly in scripts or chat.

No localhost service is needed or started by this workflow.
