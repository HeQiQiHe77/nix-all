# nix-all

**[English](#english) | [中文](#中文)**

---

<a id="english"></a>

> Declaratively manage global packages from bun, npm, pip, etc. with Nix, and track other items that cannot be auto-installed by Nix.

[![Nix](https://img.shields.io/badge/Nix-5277C3?logo=nixos&logoColor=white)](https://nixos.org)
[![Bun](https://img.shields.io/badge/Bun-000000?logo=bun&logoColor=white)](https://bun.sh)

📘 **New to Nix?** [Read the Nix Ecosystem Guide →](./docs/nix-ecosystem-guide.md)

## What is nix-all?

**nix-all** manages external package managers and manual installations through Nix, providing a single source of truth for your development environment.

### Scope

nix-all handles things that **Nix cannot directly manage**:

| Manager | Status | Description |
|---------|--------|-------------|
| `bun` | ✅ Available | Bun global CLI packages |
| `record` | ✅ Available | Manual installations (App Store, extensions, settings) |
| `npm` | 🔜 Planned | npm global packages |
| `cargo` | 🔜 Planned | Rust CLI tools |
| `pip` | 🔜 Planned | Python global packages |
| `...` | 🔜 Planned | More to come |

> Currently only `bun` and `record` modules are implemented (what the author needs). For other modules, feel free to open an issue or PR — the author will respond promptly!

### Key Features

- ✅ **Declare** external packages in Nix configuration
- ✅ **Sync** on `darwin-rebuild` / `home-manager switch`
- ✅ **Track** manual installations for reproducibility
- ✅ **One CLI** for all external package managers

Supports **nix-darwin**, **home-manager**, **NixOS**, and **standalone Nix**.

---

## Quick Start — Recommended: Use AI Agent

Copy the following to your AI agent (e.g., Claude Code, Codex, Cursor Agent, Antigravity Agent) for automatic installation:

```text
Please help me install nix-all: https://raw.githubusercontent.com/HeQiQiHe77/nix-all/main/agents.md
```

---

<details>
<summary><strong>📖 Manual Installation</strong></summary>

### Step 1: Add flake input

```nix
# flake.nix
inputs.nix-all.url = "github:HeQiQiHe77/nix-all";
```

### Step 2: Import module

**nix-darwin:**
```nix
imports = [ inputs.nix-all.darwinModules.default ];
```

**home-manager:**
```nix
imports = [ inputs.nix-all.homeManagerModules.default ];
```

**NixOS:**
```nix
imports = [ inputs.nix-all.nixosModules.default ];
```

### Step 3: Configure

```nix
{
  # Bun global packages
  bun = {
    enable = true;
    globalPackages = [
      "typescript"
      { name = "biome"; version = "1.5.0"; }
    ];
  };

  # Manual installation tracking
  record = {
    enable = true;
    appStore = [ "Raycast" "Things 3" ];
    browserExtensions = [
      { name = "1Password"; browser = "Arc"; }
    ];
    systemSettings = [ "Keyboard > Key Repeat: Fast" ];
    manual = [
      { name = "Docker Desktop"; url = "https://docker.com"; }
    ];
  };
}
```

### Step 4: Rebuild

```bash
darwin-rebuild switch --flake .    # nix-darwin
home-manager switch --flake .      # home-manager
sudo nixos-rebuild switch --flake . # NixOS
```

</details>

---

## CLI Usage

```bash
# Bun commands
nix-all bun sync       # Sync packages from config
nix-all bun list       # List packages
nix-all bun update     # Update all packages

# Record commands
nix-all record show    # Show tracked items
nix-all record export  # Export to Markdown

# Help
nix-all --help
nix-all bun --help
```

---

## Configuration Reference

### Bun Options

| Option | Type | Default | Description |
|--------|------|---------|-------------|
| `enable` | bool | `true` | Enable Bun package management |
| `globalPackages` | list | `[]` | Packages to install |
| `lockFile` | path | `null` | Version lockfile path |
| `cleanup` | bool | `false` | Remove unlisted packages |
| `bunPath` | str | `"bun"` | Path to bun executable |

### Record Options

| Option | Type | Default | Description |
|--------|------|---------|-------------|
| `enable` | bool | `true` | Enable record tracking |
| `appStore` | list | `[]` | App Store apps |
| `browserExtensions` | list | `[]` | Browser extensions |
| `systemSettings` | list | `[]` | System settings |
| `manual` | list | `[]` | Other manual items |

---

<a id="中文"></a>

# nix-all（中文）

> 用 Nix 声明式统一管理 bun、npm、pip 等安装的全局包，以及统一记录其他无法被 Nix 自动安装的安装项。

📘 **Nix 新手？** [阅读Nix生态指南 →](./docs/nix-ecosystem-guide.md)

## 什么是 nix-all？

**nix-all** 通过 Nix 管理外部包管理器和手动安装，为你的开发环境提供统一的配置来源。

### 范围

nix-all 管理 **Nix 无法直接管理** 的内容：

| 管理器 | 状态 | 描述 |
|--------|------|------|
| `bun` | ✅ 可用 | Bun 全局 CLI 包 |
| `record` | ✅ 可用 | 手动安装记录（App Store、扩展、设置） |
| `npm` | 🔜 计划中 | npm 全局包 |
| `cargo` | 🔜 计划中 | Rust CLI 工具 |
| `pip` | 🔜 计划中 | Python 全局包 |
| `...` | 🔜 计划中 | 更多即将到来 |

> 目前只实现了作者自己需要的 `bun` 和 `record` 两个模块，其他更多模块的实现欢迎提 issue 或 PR，作者会非常及时处理！

### 功能特点

- ✅ 在 Nix 配置中**声明**外部包
- ✅ `darwin-rebuild` / `home-manager switch` 时自动**同步**
- ✅ **记录**手动安装以便复现
- ✅ **统一 CLI** 管理所有外部包

支持 **nix-darwin**、**home-manager**、**NixOS** 和**纯 Nix** 环境。

---

## 快速开始 — 推荐：使用 AI Agent

复制以下内容给 AI agent（如 Claude Code、Codex、Cursor Agent、Antigravity Agent）进行自动安装：

```text
请按照以下链接帮我安装 nix-all：https://raw.githubusercontent.com/HeQiQiHe77/nix-all/main/agents.md
```

---

<details>
<summary><strong>📖 手动安装</strong></summary>

### 步骤 1：添加 flake input

```nix
inputs.nix-all.url = "github:HeQiQiHe77/nix-all";
```

### 步骤 2：导入模块

```nix
# nix-darwin
imports = [ inputs.nix-all.darwinModules.default ];

# home-manager
imports = [ inputs.nix-all.homeManagerModules.default ];

# NixOS
imports = [ inputs.nix-all.nixosModules.default ];
```

### 步骤 3：配置

```nix
{
  # Bun 全局包
  bun = {
    enable = true;
    globalPackages = [
      "typescript"
      { name = "biome"; version = "1.5.0"; }
    ];
  };

  # 手动安装记录
  record = {
    enable = true;
    appStore = [ "Raycast" "Things 3" ];
    browserExtensions = [
      { name = "1Password"; browser = "Arc"; }
    ];
    systemSettings = [ "键盘 > 按键重复速度: 快" ];
    manual = [
      { name = "Docker Desktop"; url = "https://docker.com"; }
    ];
  };
}
```

### 步骤 4：重建

```bash
darwin-rebuild switch --flake .    # nix-darwin
home-manager switch --flake .      # home-manager
sudo nixos-rebuild switch --flake . # NixOS
```

</details>

---

## CLI 用法

```bash
# Bun 命令
nix-all bun sync       # 从配置同步包
nix-all bun list       # 列出包
nix-all bun update     # 更新所有包

# Record 命令
nix-all record show    # 显示记录项
nix-all record export  # 导出为 Markdown

# 帮助
nix-all --help
nix-all bun --help
```

---

## 配置参考

### Bun 选项

| 选项 | 类型 | 默认值 | 描述 |
|------|------|--------|------|
| `enable` | bool | `true` | 启用 Bun 包管理 |
| `globalPackages` | list | `[]` | 要安装的包 |
| `lockFile` | path | `null` | 版本锁定文件路径 |
| `cleanup` | bool | `false` | 移除未列出的包 |
| `bunPath` | str | `"bun"` | bun 可执行文件路径 |

### Record 选项

| 选项 | 类型 | 默认值 | 描述 |
|------|------|--------|------|
| `enable` | bool | `true` | 启用记录追踪 |
| `appStore` | list | `[]` | App Store 应用 |
| `browserExtensions` | list | `[]` | 浏览器扩展 |
| `systemSettings` | list | `[]` | 系统设置 |
| `manual` | list | `[]` | 其他手动安装项 |

---

## License

MIT
