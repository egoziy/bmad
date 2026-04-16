# goldbond-bmad

BMAD Method deployment package for Goldbond — shared across all team projects.

## Structure

```
goldbond-bmad/
├── scripts/
│   ├── install-bmad.sh        # Linux/Mac installer
│   └── install-bmad.ps1       # Windows/PowerShell installer
├── .bmad-customize/
│   ├── bmm-pm.customize.yaml           # PM agent — Goldbond context
│   ├── bmm-dev.customize.yaml          # Developer agent — Goldbond stack
│   └── bmm-architect.customize.yaml    # Architect agent — infra/security context
└── docs/
    └── README-team.md         # Team guide (Hebrew)
```

## Quick Start

```powershell
# Windows — install BMAD into your project
.\scripts\install-bmad.ps1 -ProjectDir "C:\Projects\your-project"
```

```bash
# Linux/Mac
bash scripts/install-bmad.sh /path/to/your-project
```

Then commit `_bmad/` and `_bmad-output/` to your project's Git repo.

## For full instructions, see [docs/README-team.md](docs/README-team.md)
