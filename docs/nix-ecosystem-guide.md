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

Bring things Nix can't directly manage under unified Nix management.

- **This project**: [github.com/HeQiQiHe77/nix-all](https://github.com/HeQiQiHe77/nix-all)
- Manages bun/npm/pip global packages
- Tracks manual installations

---

## Recommended: Use AI Agent for Installation

Setting up the Nix ecosystem can be complex. We recommend using an AI agent to help you install step by step. For macOS users, copy and send each prompt to your AI agent to execute:

### Step 1: Install Nix

```text
Please help me install Nix using Determinate Installer.
Refer to: https://github.com/DeterminateSystems/nix-installer
```

### Step 2: Set up nix-darwin

```text
Please help me set up nix-darwin for macOS system configuration.
Refer to: https://github.com/LnL7/nix-darwin
```

### Step 3: Configure home-manager

```text
Please help me configure home-manager for user environment management.
Refer to: https://github.com/nix-community/home-manager
```

### Step 4: Install nix-all

```text
Please help me install nix-all.
Refer to: https://github.com/HeQiQiHe77/nix-all/blob/main/agents.md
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

将Nix无法直接管理的东西纳入Nix统一管理。

- **本项目**: [github.com/HeQiQiHe77/nix-all](https://github.com/HeQiQiHe77/nix-all)
- 管理 bun/npm/pip 全局包
- 记录手动安装项

---

## 推荐：使用 AI Agent 进行安装

设置 Nix 生态可能比较复杂，建议使用 AI agent 帮助你逐步安装。以 macOS 为例，依次复制执行以下提示词发给AI agent执行：

### 第 1 步：安装 Nix

```text
请帮我使用 Determinate Installer 安装 Nix。
参考：https://github.com/DeterminateSystems/nix-installer
```

### 第 2 步：设置 nix-darwin

```text
请帮我设置 nix-darwin 进行 macOS 系统配置。
参考：https://github.com/LnL7/nix-darwin
```

### 第 3 步：配置 home-manager

```text
请帮我配置 home-manager 管理用户环境。
参考：https://github.com/nix-community/home-manager
```

### 第 4 步：安装 nix-all

```text
请帮我安装 nix-all。
参考：https://github.com/HeQiQiHe77/nix-all/blob/main/agents.md
```
