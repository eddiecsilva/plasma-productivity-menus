# v1.4.0 - 2026-12-16
## Summary of Changes
- Removed `*-parallel.sh` wrappers and their `.desktop` entries. `encode-video-h265.sh`, `encode-audio-alac.sh` and `generate-video-proxy.sh` now process several files in parallel (2 at a time) when GNU Parallel is installed.
- Restored `generate-video-proxy.sh`, which the proxy menu depends on.
- Fixed FFmpeg calls: added `-y` (overwrite) and stop with an error on failure instead of printing "Finalizado".
- Fixed output file names in `encode-video-h265.sh` and `encode-audio-alac.sh` (kept the original extension).
- Fixed `export-focus-frames.sh`, which exported no frames because of an invalid FFmpeg filter. Removed "focus" from the menu label and docs.
- Fixed `remove-audio-tracks.sh`: `sem-audio/` is created next to each input file.
- Fixed `convert-png-to-jpeg-optimized`: menu action did not match its section, and each file was converted twice.
- Action identifiers in `.desktop` files no longer use `_`.
- `extract-audio-mp3.sh` is now executable in git.
- README and docs updated (`DOCS/` renamed to `docs/`).
- Git history rewritten to remove `CLAUDE.md`, `AGENTS.md`, `CONTEXT.md`, `opencode.json`, `README-teste.md`, `README.pt-br.md` and `README.pt.md`.

# v1.3.4 - 2026-09-27
## Summary of Changes
- Renamed `README-teste.md` to `README.md`, removed old `README.md`.
- Updated documentation: corrected screenshot path, added changelog link, restored banner.

# v1.3.3 - 2026-09-27
## Summary of Changes
- Added `extract-audio-mp3.desktop` and `extract-audio-mp3.sh` for MP3 extraction with high fidelity (320kbps).

# v1.3.2 - 2026-09-08
## Summary of Changes
- Fixed FFmpeg deprecation and pixel format warnings in export-focus-frames.sh.
- Standardized Exec paths in all .desktop files and added Icon fields.

# v1.3.0 - 2026-09-08
# v1.3.0 - 2026-09-08
## Summary of Changes
- Created unified "Creator Toolkit" submenu.
- Added parallel scripts for H265, ALAC, and Proxy.
- Standardized actions and submenus across all .desktop files.
- Fixed paths in .desktop files to absolute paths.
- Updated default installation directory to `~/.local/share/kio/servicemenus/`.
- Standardized script naming to English kebab-case and cleaned up documentation.

# v1.2.0 - 2026-07-25
## Summary of Changes
- Added media processing scripts: `convert-multichannel-to-stereo.desktop`, `remove-audio-tracks.desktop`, `generate-video-proxy.desktop`, `extract-audio-pcm.desktop`, and `export-focus-frames.desktop`.

# v1.1.0 - 2026-07-22
## Summary of Changes
- Renamed all `.desktop` files to kebab-case naming convention for consistency.
- Updated all `.desktop` files to include English comments before Portuguese comments for clarity.
- Standardized script names to kebab-case for consistency and improved readability.
- Updated all `.desktop` files to use `Name[<idioma>]` for multilingual menu names, ensuring proper display in Brazilian Portuguese environments.

# v1.0.0 - 2026-07-22
## Summary of Changes
- Initial release with core functionalities for video editing and project management.
- Added `README.md` and `README.pt.md` for bilingual documentation.

### v1.1.0 - 2026-07-25
## Summary of Changes
- Added **`create-project-structure.desktop`**: Creates a basic project structure (README, .gitignore) to speed up new project setup.
- Updated `README.md` and `README.pt.md` with documentation for the new feature.

# v0.1.0 - 2026-07-20
## Summary of Changes
- Initial setup of the project with basic `.desktop` and `.sh` scripts.
- Added `README.md` with initial project description.

# v0.0.1 - 2026-07-19
## Summary of Changes
- Initial commit with project structure and basic scripts.
