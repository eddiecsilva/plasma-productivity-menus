# Remove audio tracks

**Script:** `remove-audio-tracks.sh` · **Menu:** Creator Toolkit → Remove audio tracks

Creates a copy of the video without any audio track. Video and subtitles are copied without re-encoding.

## Usage

- **Menu:** select one or more videos.
- **Terminal:** `./remove-audio-tracks.sh video.mp4`

## Output

- `sem-audio/<name>-sem-audio.<extension>`, created next to each input file.
- If the operation fails, prints `❌ ERRO na operação`.
