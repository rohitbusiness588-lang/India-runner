# Source repair notes

- Renamed `Project.Godot` to required lowercase `project.godot`.
- Replaced malformed `doextends` main script and invalid scene-script content.
- Replaced invalid `BoxMesh.new()` text in scene files with valid sub-resources.
- Consolidated duplicate obstacle scripts into `scripts/obstacle.gd`.
- Added real collision and mesh resources for the player, coins, obstacles.
- Added a connected main scene with player, camera, spawner and HUD.
- Replaced local-only daily reward placeholder with server-authoritative callable function.
- Added Firebase client and Cloud Functions scaffolding; credentials and native plugins remain user-owned setup.
