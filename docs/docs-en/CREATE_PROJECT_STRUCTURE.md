# Create Project Structure

<!-- CHANGELOG: v1.3.4 - Added documentation -->

## Purpose

Automatically create a professional project directory structure for video editing projects, ensuring consistent organization and easy navigation.

## Workflow Context

Used at the beginning of every new project to establish:
- Source organization
- Intermediate files storage
- Final export locations
- Backup and version control structure

## Script

```bash
#!/bin/bash
# Create standardized project directory structure
# Usage: ./create_project_structure.sh <project_name> [client_name] [project_type]
```

## Parameters

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `<project_name>` | string | Yes | Name of the project (e.g., "documentary_2024") |
| `[client_name]` | string | No | Client name for organization (optional) |
| `[project_type]` | string | No | Project type: documentary, commercial, interview, etc. (optional) |

## Example Usage

```bash
# Basic project structure
./create_project_structure.sh "wedding_2024"

# With client and type
./create_project_structure.sh "corporate_event" "Acme Corp" "commercial"
```

## Generated Structure

```
{project_name}/
├── 01_sources/
│   ├── camera/
│   ├── audio/
│   ├── graphics/
│   └── music/
├── 02_intermediates/
│   ├── proxies/
│   ├── effects/
│   ├── color/
│   └── audio_mixes/
├── 03_exports/
│   ├── master/
│   ├── social/
│   └── alternate/
├── 04_project_files/
│   ├── scripts/
│   ├── notes/
│   ├── logs/
│   └── metadata/
├── 05_archives/
│   ├── backups/
│   └── versions/
└── README.md
```

## What It Does

1. **Creates directory hierarchy** - Establishes 5 main workflow categories
2. **Generates README** - Creates project documentation file
3. **Sets permissions** - Configures appropriate read/write access
4. **Optional client folder** - Creates client-specific organization when provided

## Directory Descriptions

| Directory | Purpose |
|-----------|---------|
| `01_sources` | All original source files |
| `02_intermediates` | Generated, non-master files |
| `03_exports` | Final deliverables |
| `04_project_files` | Scripts, notes, logs, metadata |
| `05_archives` | Backups and version history |

## Best Practices

1. **Run early** - Create structure at project kickoff
2. **Follow numbering** - Directories use 01-05 prefix for consistent ordering
3. **Use descriptive names** - Project and client names should be clear and consistent
4. **Backup regularly** - Use the archives directory for version control

## Related Documentation

- [Create Project Structure](./CREATE_PROJECT_STRUCTURE.md) (Portuguese)
- [Export Focus Frames](./EXPORT_FOCUS_FRAMES.md)
- [Generate Video Proxy](./GENERATE_VIDEO_PROXY.md)
