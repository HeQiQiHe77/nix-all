# Nix Ecosystem Guide | Nix 生态指南

**[English](#english) | [中文](#中文)**

---

<a id="english"></a>

## What is the Nix Ecosystem?

The Nix ecosystem consists of several tools that work together to manage your system declaratively.

### Core Tools

| Tool | Purpose | When You Need It |
|------|---------|------------------|
| **Nix** | Package manager & build system | Always (required) |
| **nix-darwin** | macOS system configuration | macOS users |
| **home-manager** | User environment & dotfiles | All platforms |
| **NixOS** | Linux distribution built on Nix | Linux users (optional) |
| **Colmena** | Deploy to remote NixOS servers | Server admins |

---

## Recommended Setup

### For macOS Users

```
Nix → nix-darwin → home-manager → nix-all
```

### For Linux Users (non-NixOS)

```
Nix → home-manager → nix-all
```

### For NixOS Users

```
NixOS → home-manager → nix-all
```

---

## Installation Resources

### 1. Nix (Required)

The foundation of everything.

- **Recommended**: [Determinate Nix Installer](https://github.com/DeterminateSystems/nix-installer)
- Enables flakes by default
- Supports clean uninstall
- Works on macOS, Linux, WSL

### 2. nix-darwin (macOS only)

Manage macOS system settings with Nix.

- **Official**: [github.com/LnL7/nix-darwin](https://github.com/LnL7/nix-darwin)
- Manages system preferences, services, etc.
- Use the flake-based installation

### 3. home-manager

Manage your user environment and dotfiles.

- **Official**: [github.com/nix-community/home-manager](https://github.com/nix-community/home-manager)
- Can run standalone or integrated with nix-darwin/NixOS

### 4. nix-all

Manage things Nix can't directly control.

- **This project**: [github.com/HeQiQiHe77/nix-all](https://github.com/HeQiQiHe77/nix-all)
- Manages bun/npm/pip global packages
- Tracks manual installations

---

## Recommended: Use AI Agent

Setting up the Nix ecosystem can be complex. We recommend using an AI coding assistant to help you:

```text
I'm new to Nix. Please help me set up a complete Nix environment on macOS:
1. Install Nix using Determinate Installer
2. Set up nix-darwin for system configuration
3. Configure home-manager for user environment
4. Install nix-all for external package management

Refer to these official docs:
- Nix: https://github.com/DeterminateSystems/nix-installer
- nix-darwin: https://github.com/LnL7/nix-darwin
- home-manager: https://github.com/nix-community/home-manager
- nix-all: https://github.com/HeQiQiHe77/nix-all/blob/main/agents.md
```

---

<a id="中文"></a>

# Nix 生态指南（中文）

## 什么是 Nix 生态？

Nix 生态由多个工具组成，它们协同工作，以声明式方式管理你的系统。

### 核心工具

| 工具 | 用途 | 适用场景 |
|------|------|---------|
| **Nix** | 包管理器 & 构建系统 | 必须安装 |
| **nix-darwin** | macOS 系统配置 | macOS 用户 |
| **home-manager** | 用户环境 & dotfiles | 所有平台 |
| **NixOS** | 基于 Nix 的 Linux 发行版 | Linux 用户（可选） |
| **Colmena** | 远程 NixOS 服务器部署 | 服务器管理员 |

---

## 推荐安装顺序

### macOS 用户

```
Nix → nix-darwin → home-manager → nix-all
```

### Linux 用户（非 NixOS）

```
Nix → home-manager → nix-all
```

### NixOS 用户

```
NixOS → home-manager → nix-all
```

---

## 安装资源

### 1. Nix（必须）

一切的基础。

- **推荐**: [Determinate Nix Installer](https://github.com/DeterminateSystems/nix-installer)
- 默认启用 flakes
- 支持干净卸载
- 支持 macOS、Linux、WSL

### 2. nix-darwin（仅 macOS）

用 Nix 管理 macOS 系统设置。

- **官方**: [github.com/LnL7/nix-darwin](https://github.com/LnL7/nix-darwin)
- 管理系统偏好设置、服务等
- 使用基于 flake 的安装方式

### 3. home-manager

管理用户环境和配置文件。

- **官方**: [github.com/nix-community/home-manager](https://github.com/nix-community/home-manager)
- 可独立运行，也可集成到 nix-darwin/NixOS

### 4. nix-all

管理 Nix 无法直接控制的东西。

- **本项目**: [github.com/HeQiQiHe77/nix-all](https://github.com/HeQiQiHe77/nix-all)
- 管理 bun/npm/pip 全局包
- 记录手动安装项

---

## 推荐：使用 AI Agent

设置 Nix 生态可能比较复杂，建议使用 AI 编程助手帮助你：

```text
我是 Nix 新手，请帮我在 macOS 上搭建完整的 Nix 环境：
1. 使用 Determinate Installer 安装 Nix
2. 设置 nix-darwin 进行系统配置
3. 配置 home-manager 管理用户环境
4. 安装 nix-all 管理外部包

请参考以下官方文档：
- Nix: https://github.com/DeterminateSystems/nix-installer
- nix-darwin: https://github.com/LnL7/nix-darwin
- home-manager: https://github.com/nix-community/home-manager
- nix-all: https://github.com/HeQiQiHe77/nix-all/blob/main/agents.md
```
