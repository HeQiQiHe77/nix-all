# nix-all AI Agent Installation Guide

This document provides structured instructions for AI agents to install and configure nix-all.

## Overview

nix-all manages external package managers through Nix:
- **bun**: Bun global CLI packages
- **record**: Manual installation tracking
- **npm/cargo/pip**: Coming soon

## Prerequisites Check

**IMPORTANT: Run this check first!**

```bash
nix --version
```

### If Nix is NOT installed:

**STOP HERE.** The user needs to set up the Nix ecosystem first.

Guide them to: `https://github.com/HeQiQiHe77/nix-all/blob/main/docs/nix-ecosystem-guide.md`

Inform the user:

> You don't have Nix installed yet. Please read the **[Nix Ecosystem Guide](https://github.com/HeQiQiHe77/nix-all/blob/main/docs/nix-ecosystem-guide.md)** first to understand what tools you need, then come back to install nix-all.

### If Nix IS installed:

Continue with the installation below.

```bash
bun --version        # Check if Bun is installed (optional)
```

---

## Environment Detection

Check user's Nix environment:

1. **nix-darwin**: `~/.config/nix-darwin/flake.nix` or `/etc/nix/darwin.nix`
2. **home-manager**: `~/.config/home-manager/flake.nix`
3. **NixOS**: `/etc/nixos/flake.nix`
4. **Pure Nix**: CLI only, no module integration

---

## Installation Steps

### For nix-darwin

**Step 1:** Add to `flake.nix` inputs:
```nix
inputs.nix-all.url = "github:xxx/nix-all";
```

**Step 2:** Import module:
```nix
imports = [ inputs.nix-all.darwinModules.default ];
```

**Step 3:** Configure:
```nix
{
  bun = {
    enable = true;
    globalPackages = [ "typescript" "biome" ];
  };
  
  record = {
    enable = true;
    appStore = [ "Raycast" ];
    browserExtensions = [ { name = "1Password"; browser = "Arc"; } ];
    systemSettings = [ "Keyboard > Key Repeat: Fast" ];
    manual = [ { name = "Docker Desktop"; url = "https://docker.com"; } ];
  };
}
```

**Step 4:** Rebuild:
```bash
darwin-rebuild switch --flake .
```

---

### For home-manager

**Step 1:** Add input:
```nix
inputs.nix-all.url = "github:xxx/nix-all";
```

**Step 2:** Import module:
```nix
imports = [ inputs.nix-all.homeManagerModules.default ];
```

**Step 3:** Configure (same as above)

**Step 4:** Rebuild:
```bash
home-manager switch --flake .
```

---

### For NixOS

**Step 1:** Add input:
```nix
inputs.nix-all.url = "github:xxx/nix-all";
```

**Step 2:** Import module:
```nix
imports = [ inputs.nix-all.nixosModules.default ];
```

**Step 3:** Configure (same as above)

**Step 4:** Rebuild:
```bash
sudo nixos-rebuild switch --flake .
```

---

### For pure Nix (CLI only)

**Step 1:** Create config directory:
```bash
mkdir -p ~/.config/nix-all
```

**Step 2:** Create bun config:
```bash
cat > ~/.config/nix-all/bun.nix << 'EOF'
{
  globalPackages = [ "typescript" ];
}
EOF
```

**Step 3:** Create record config (optional):
```bash
cat > ~/.config/nix-all/record.nix << 'EOF'
{
  appStore = [ "Raycast" ];
  browserExtensions = [];
  systemSettings = [];
  manual = [];
}
EOF
```

**Step 4:** Run:
```bash
nix run github:xxx/nix-all -- bun sync
nix run github:xxx/nix-all -- record show
```

---

## CLI Commands

```bash
# Bun management
nix-all bun sync        # Install packages from config
nix-all bun sync --cleanup  # Also remove unlisted packages
nix-all bun update      # Update all to latest
nix-all bun list        # Show configured vs installed

# Record viewing
nix-all record show     # Display all tracked items
nix-all record export   # Export to ~/.config/nix-all/MANUAL_SETUP.md
```

---

## Common Operations

### Add a Bun package
```nix
bun.globalPackages = [
  "typescript"
  "new-package"  # Add this
];
```
Then rebuild.

### Pin a version
```nix
bun.globalPackages = [
  { name = "turbo"; version = "1.10.0"; }
];
```

### Track a new manual installation
```nix
record.manual = [
  { name = "Docker Desktop"; url = "https://docker.com"; note = "Manual update"; }
];
```

---

## Troubleshooting

### "bun not found"
```nix
environment.systemPackages = [ pkgs.bun ];
# Or: nix-env -iA nixpkgs.bun
```

### Package install fails
```bash
bun add -g <package>  # Test manually first
```

---

## Reference

- Repository: https://github.com/xxx/nix-all
- Bun: https://bun.sh
- nix-darwin: https://github.com/LnL7/nix-darwin
- home-manager: https://github.com/nix-community/home-manager
