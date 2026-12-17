# Freefall 中文社区版

> **非官方简体中文社区版**：本项目基于
> [walidboulanouar/freefall](https://github.com/walidboulanouar/freefall)，不是官方发行版，
> 也未获得上游作者背书。完整上游说明保留在 [README.upstream.md](README.upstream.md)，
> 来源与改动说明见 [NOTICE.md](NOTICE.md)。

Freefall 是一个面向 macOS 的开源语音与屏幕代理：按住快捷键说话，Freefall 观察屏幕、
规划步骤，并在安全确认下操作鼠标和键盘。它支持 OpenAI、Anthropic、Gemini、OpenRouter、
DeepSeek、本地 Ollama，以及 OpenAI 兼容网关（例如 Magpie）。

## 中文社区版做了什么

- 应用界面、引导流程、设置页、错误提示、系统权限提示与辅助功能文本已翻译为简体中文。
- 使用独立应用标识 `io.github.questionjie-max.freefall-zh` 和同名 Keychain 服务。
- 更新检查只指向本社区仓库；当前未配置签名更新密钥，因此不会自动安装更新，也不会被官方更新覆盖。
- 保留上游 MIT 许可证、版权与署名；没有改动上游的安全策略和默认安全行为。

> 社区版与官方版共用 `~/.freefall` 本地数据目录、模型缓存和安全操作锁，请只运行其中一个版本。
> 两者使用不同 Keychain 服务，社区版首次启动时需要重新填写模型 API Key。

## 系统要求

- macOS 14 或更高版本
- Apple Silicon（M 系列）Mac
- 从源码构建需要：Swift 6 / Command Line Tools、Python 3.11+（或 `uv`）

## 从源码安装

```bash
git clone https://github.com/questionjie-max/freefall-zh.git
cd freefall-zh
make app
open app/build/Freefall.app
```

`make app` 会在仓库内创建 `.venv`，安装固定版本的 Python 依赖，并构建
`app/build/Freefall.app`；不会安装系统级软件。

## 首次使用

1. 打开应用后，按引导授予“屏幕录制”“辅助功能”和“麦克风”权限。
2. 选择模型供应商并填写 API Key；密钥只保存在当前登录用户的 Keychain 中。
3. 想先不填密钥体验，可以选择内置的 **Demo** 模型；它只做离线脚本演示，不会真正点击。
4. 默认先执行安全演练（Dry run）。真正操作前，请确认屏幕共享范围、隐私说明和当前模式。
5. 按两次 `Esc` 可随时停止；真实鼠标或键盘输入也会立即暂停代理。

### 接入 Magpie 等 OpenAI 兼容网关

Freefall 的供应商适配器支持 OpenAI 兼容接口。可在用户配置
`~/.config/freefall/config.toml` 的 `[base_urls]` 中把对应供应商的地址指向本机入口；
例如把 `openai` 指向本机 OpenAI 兼容网关，然后在应用中选择 OpenAI 并填写对应模型：

```toml
[base_urls]
openai = "http://127.0.0.1:YOUR_PORT/v1"
```

命令行也可以直接使用 `openai-compatible:<模型名>` 规格。网关密钥不要写入仓库、
提交到 Git 或发送给不可信的远程服务。

## 构建 DMG

```bash
make dmg
```

产物位于 `dist/Freefall.dmg`。没有配置 Developer ID 时，构建结果使用临时签名；
在其他 Mac 上首次打开会触发 Gatekeeper，需要在“系统设置 > 隐私与安全性”中允许打开。
公开发布二进制前，应自行配置 Apple Developer ID 签名与公证。

## 测试

```bash
make test-swift
.venv/bin/python -m pytest -p no:cacheprovider
```

Swift 测试覆盖中文资源加载、格式化参数和回退逻辑；Python 测试覆盖上游全部安全与运行时行为。
完整开发与提交规则请参考 [CONTRIBUTING.md](CONTRIBUTING.md)。

## 许可证与上游

本项目遵循 [MIT License](LICENSE)，保留上游项目的许可声明。上游项目及官方下载：

- <https://github.com/walidboulanouar/freefall>
- <https://github.com/walidboulanouar/freefall/pull/874>

如果你只需要官方英文版或希望使用官方发行包，请直接访问上游仓库。
