# 来源与声明

本仓库是 **Freefall 的非官方简体中文社区版**，基于
[walidboulanouar/freefall](https://github.com/walidboulanouar/freefall) 改写，
便于中文用户了解、安装和使用。

- 上游项目：<https://github.com/walidboulanouar/freefall>
- 同步基线：上游 `main` 分支的提交 `4ddb9ab5ba59b7576f63ae4d8a7423344bd25bee`
- 开源许可证：[MIT](LICENSE)
- 社区维护者：[@questionjie-max](https://github.com/questionjie-max)
- 上游中文 PR：<https://github.com/walidboulanouar/freefall/pull/874>

本项目与上游作者及官方项目没有隶属、赞助或背书关系。“Freefall”名称与图标仅用于
说明本项目基于哪个上游项目，相关权利归其原作者或上游项目所有。

## 本社区版的主要改动

- 为 macOS 应用界面、引导流程、设置、提示、权限说明和辅助功能文本提供简体中文。
- 中文字符串由 `L10n` / `L` / `Lf` 统一查找，系统首选语言为简体中文时启用；其他语言回退英文。
- 使用独立的应用标识 `io.github.questionjie-max.freefall-zh` 和同名 Keychain 服务，
  避免占用官方版的应用身份或读写官方版保存在 Keychain 中的密钥。
- 更新检查指向本社区仓库，而不是上游官方发行页，避免中文版被官方英文版自动替换。
- 保留上游 MIT 许可证、版权声明与安全设计；未改变上游的安全策略、确认规则和输入执行逻辑。

## 与上游保持同步

本仓库以尽量小的差异维护中文界面。上游修复安全问题时，社区版应同步更新。
发现漏洞时，请优先通过 GitHub 仓库的私密安全公告（Security → Advisories）报告；
如果问题来自上游代码，也请关注上游仓库的安全公告流程。
