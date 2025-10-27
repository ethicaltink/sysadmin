# 🧰 Sysadmin Toolbox (Debian-Based)

A lightweight, Debian Bookworm–based container image providing a curated collection of **essential system administration and troubleshooting tools**.  
This image offers a consistent, portable environment for everyday Linux maintenance, diagnostics, and scripting tasks.

---

## 🌐 Overview

**Sysadmin Toolbox** is built for administrators, engineers, and enthusiasts who want a no-frills container packed with useful CLI utilities — everything from networking and process inspection to file management and scripting.

It includes a preconfigured non-root user, a timestamped and colorized shell prompt, and a collection of packages commonly used in production and lab environments.

---

## ✨ Features

- **Base:** `debian:bookworm-slim`
- **Preinstalled Tools:**
  - System: `bash`, `sudo`, `htop`, `lsof`, `strace`, `tmux`, `ncdu`
  - Networking: `ping`, `traceroute`, `tcpdump`, `ethtool`, `whois`, `dig`, `netcat`
  - File/Text: `grep`, `sed`, `awk`, `find`, `tar`, `zip`, `less`, `vim-tiny`
  - Scripting/Parsing: `python3`, `pip`, `jq`, `yq`, `ripgrep`, `fd`
  - Version control & transfer: `git`, `rsync`, `sshpass`, `openssh-client`
- **User Setup:**
  - Non-root `sysadmin` user with passwordless `sudo`
  - Persistent directories `/data` and `/home/sysadmin/config`
- **Shell Experience:**
  - Timestamped and colorized Bash prompt
  - Pager configured for color-aware output (`less -R`)
- **Timezone:** Defaults to `America/Chicago`, configurable via `TZ` variable.

---

## 🚀 Getting Started

Run an interactive container session:

```bash
docker run -it --rm   -v $(pwd):/data   tmtinktink/sysadmin
```

Or start a Bash shell directly:

```bash
docker run -it tmtinktink/sysadmin bash
```

### Default User

| Property | Value |
|-----------|--------|
| Username | `sysadmin` |
| Privileges | `sudo` (no password required) |
| Home | `/home/sysadmin` |

---

## ⚙️ Configuration

| Environment Variable | Description | Default |
|----------------------|-------------|----------|
| `TZ` | Container timezone | `America/Chicago` |
| `LANG`, `LC_ALL` | Locale settings | `C.UTF-8` |

---

## 📁 Directory Layout

| Path | Purpose |
|------|----------|
| `/home/sysadmin` | Default working directory |
| `/home/sysadmin/config` | User config files |
| `/data` | Persistent or shared data volume |

---

## 🔧 Extending the Image

You can build on this base image to include additional tools or custom scripts:

```dockerfile
FROM tmtinktink/sysadmin
RUN sudo apt-get update && sudo apt-get install -y <extra-package>
```

---

## 🧩 Example Use Cases

- Lightweight admin shell for containerized environments  
- Network diagnostics and system debugging  
- File parsing, scripting, and data inspection  
- Teaching or sandboxing Linux CLI utilities  

---

## 📝 License

This image is distributed under the **MIT License**.  
See the [LICENSE](./LICENSE) file for details.
