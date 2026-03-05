# offline-aider

在**永远离线的 Windows 电脑**上安装并运行 [Aider](https://aider.chat/)（AI 编程助手），配合本机 **Ollama + Qwen** 模型，无需 Git、无需联网。

---

## 特点

- **完全离线**：安装与运行均不联网，已禁用统计、更新检查与发行说明拉取
- **无需 Git**：`no-git` 配置，适合无 Git 环境
- **一键安装**：提供 `install.bat` 与预置 wheels，支持仅 Python 3.12 的离线安装
- **配置一次即可**：按说明执行两行 `setx` 并复制配置文件到用户主目录，之后任意目录输入 `aider` 即可运行

---

## 环境要求

| 项目 | 要求 |
|------|------|
| 系统 | Windows 10/11（64 位），含 LTSC |
| Python | **仅支持 3.12**（本仓库提供 python-3.12-windows 安装包） |
| Ollama | 已安装并已拉取模型（如 `qwen3-vl:4b` 或 `qwen2.5-coder:7b`） |
| Git | 不需要 |

---

## 目录结构

```
.
├── README.md
├── 请先看这里.txt              # 根目录简要说明
├── aider-offline-windows/      # 离线安装包主目录
│   ├── install.bat             # 离线安装脚本（双击运行）
│   ├── 配置一次.txt             # 配置步骤（setx + 复制 .aider.conf.yml）
│   ├── 使用说明.txt             # 完整使用与常见问题
│   ├── .aider.conf.yml         # Aider 配置（复制到用户主目录）
│   └── wheels/                 # 预置 .whl，供 pip 离线安装
└── python-3.12-windows/        # Python 3.12 离线安装
    ├── python-3.12.9-amd64.exe
    └── 使用说明.txt
```

---

## 快速开始

### 1. 准备离线电脑

- 将本仓库**整个文件夹**复制到离线电脑（或 U 盘直接使用）。
- 若本机没有 Python 3.12：进入 `python-3.12-windows`，运行 `python-3.12.9-amd64.exe`，安装时勾选 **Add Python to PATH**。
- 确保已安装 Ollama 并已拉取模型（需在可联网环境先执行 `ollama pull qwen3-vl:4b` 等，再将 Ollama 与模型拷到离线机）。

### 2. 安装 Aider

- 进入 `aider-offline-windows`，双击运行 **install.bat**，等待出现「安装完成」。
- 或在本目录打开 cmd，执行：
  ```bat
  py -3.12 -m pip install --no-index --find-links=wheels aider-chat
  ```

### 3. 配置一次（仅需一次）

在 cmd 中执行（复制一行、粘贴、回车，再下一行）：

```bat
setx OLLAMA_API_BASE "http://127.0.0.1:11434"
setx PYTHONUTF8 "1"
```

将 `aider-offline-windows` 内的 **.aider.conf.yml** 复制到用户主目录，例如：

- `C:\Users\你的用户名\.aider.conf.yml`

（资源管理器中需勾选「隐藏的项目」才能看到以 `.` 开头的文件。）

### 4. 使用

关闭当前 cmd，**新开一个 cmd**，在任意目录输入：

```bat
aider
```

即可使用本机 Ollama 模型进行对话与代码编辑。

---

## 配置说明

`.aider.conf.yml` 中已包含：

- **model**：`ollama_chat/qwen3-vl:4b`（可改为 `qwen2.5-coder:7b` 等以更好支持代码）
- **OLLAMA_API_BASE**：`http://127.0.0.1:11434`（Ollama 在本机时的默认地址）
- **PYTHONUTF8=1**：减轻中文路径/配置的 GBK 解码问题
- **no-git / analytics-disable / no-check-update**：完全离线、无统计、不检查更新

---

## 常见问题

- **「aider 不是内部或外部命令」**：新开 cmd 再试，或使用 `python -m aider`；确认安装时已勾选 Add Python to PATH。
- **连接 Ollama 失败**：确认 Ollama 已启动；浏览器访问 `http://127.0.0.1:11434` 应有页面。
- **启动时出现 raw.githubusercontent.com 解析错误**：离线环境下程序会尝试拉取模型信息并失败，可忽略，不影响本地使用。
- **出现 codec / GBK 解码错误**：用记事本打开主目录下的 `.aider.conf.yml`，另存为时编码选 **UTF-8** 覆盖原文件。

更多见：`aider-offline-windows/使用说明.txt`。

---

## 许可证与免责

- Aider 等第三方软件遵循其各自许可证。
- 本仓库仅提供离线安装与配置说明，供在无网络环境中使用 Aider + Ollama。
