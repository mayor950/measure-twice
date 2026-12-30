# Measure Twice

**Measure twice, cut once — 量两次，切一次（三思而后行）。给任何 AI 编程工具用的规格驱动开发。**

Measure Twice 是一个能装进任何 AI 编程工具（Claude Code、Codex、Cursor、Kiro、Amazon Quick 等）的 Agent Skill：先分级，先写规格（需求 / 设计 / 任务），在关卡等人批准，再一次做一个任务并跑真实的构建和测试，最后对照验收标准逐条拿证据审查。

名字来自木匠的老话：下刀前先量两遍。量错了再量一次只花一分钟，切错了整块木料就废了。对应到写代码：先写规格、过关卡，再写代码。

你给它一个功能需求或 bug，AI 会：

1. **先分级**：直接改 / 快速 Spec / 功能 Spec / Bugfix Spec。凡是碰到数据库、钱、登录权限、删除数据的，一律走完整关卡。
2. **写规格**：`requirements.md`（EARS 格式验收标准）或 `bugfix.md`、`design.md`、`tasks.md`，文件格式和 Kiro 完全一致。
3. **先看参考、先找开源**：做新页面前先研究几个好的参考（竞品、Framer 模板市场这类模板库），写清学什么、避开什么；通用能力先去开源社区找现成的，核对许可证、维护情况和体积，每个新依赖都要你批准。
4. **先给你看画面**：凡是用户看得到的改动，在设计关卡给一份能点的 `prototype.html`，各种状态、宽度、主题、语言都能切换。
5. **在关卡停下**：5 行以内的摘要，最多 3 个问题，每个都附推荐答案。
6. **按 Loop Engineering 开发**：一次一个任务，理解 → 执行 → 验证（机器检查 + AI 改不了的固定清单）→ 最多修 3 轮 → 留档。AI 不能执行命令也能跑。
7. **搭一个只在开发时出现的预览页**：用假数据把每种状态都摆出来，不用等真实数据就能检查真实组件。
8. **由"新裁判"审查**：每条验收标准 ✅ 或 ❌ 附证据，每种状态附截图，计划外改动的文件一律列出。

> 状态：v0.1，早期版本。完整流程正在一个真实项目里试用，欢迎反馈。

## 它从哪来

1. **Kiro 公开文档里的 Spec 工作流**：需求、设计、任务，EARS 验收标准，Bugfix Spec，Quick Spec，steering。按公开文档重新实现成通用 Skill，与 Kiro / AWS 无关。
2. **作者独自开发并上线的一个真实全栈网站里摸索出的做法**：Loop Engineering；设计系统预览页 + 每个 Spec 一份能点的设计稿 + 代码里的预览脚手架；先看参考再设计；先找开源再自己写；给不能执行命令的 AI 用的验证监视程序。详见 [loop.md](skills/measure-twice/references/loop.md)、[visual.md](skills/measure-twice/references/visual.md)、[inspiration.md](skills/measure-twice/references/inspiration.md)、[reuse.md](skills/measure-twice/references/reuse.md)。

## 和 Kiro 比，多了什么

| 能力 | 说明 |
|---|---|
| Loop Engineering | 每个任务走「理解 → 执行 → 验证 → 修正（最多 3 轮）→ 留档」；固定清单 AI 改不了，结果只有 ✅ / ❌，任务之间清理上下文，报错写成能直接执行的指令 |
| 视觉层 | 设计系统作为视觉最高依据；每个 Spec 一份能点的设计稿，每种状态都有直达链接；代码里有只在开发时出现的预览页和假数据 |
| 先看参考再设计 | 新页面画设计稿前先研究 3–8 个参考，写清每个值得学的地方和反面例子，设计稿注明依据；只学结构和节奏，不抄图片、文案和代码 |
| 先找开源再自己写 | 通用能力先查开源项目，列候选表（许可证、维护时间、体积）；许可证白名单写在配置里；每个新依赖都要在关卡由你批准 |
| 自动分级 | 一个入口，小改动不折腾，高风险改动一定过关卡，界面改动自动打开视觉层 |
| 给非程序员的关卡 | 5 行摘要、最多 3 个问题、推荐答案放第一个，手机上就能批 |
| 不偷偷猜 | 没定的事标 `[NEEDS CONFIRMATION]` 并附推荐答案 |
| 变更请求 | 开发中发现规格行不通，AI 停下来提带版本号的修改，等你批准 |
| 审计日志 | 每道关卡、关卡之间的每个判断、每次构建结果都有记录，换个对话也能接着做 |
| 新裁判审查 | 由没看过开发过程的子 AI（或「冷读」）来审；每行有证据，状态逐个对截图，查越界修改；同一条检查失败两次，就建议改成代码检查规则 |
| 不能执行命令也能验证 | 一个小监视程序只执行白名单里的命令 |
| 尊重已有文档 | 规格引用你项目里的决策文档并回写，不另起一套 |
| 人工专属清单 | 生产库、部署、付款、密钥、删除真实数据：只写步骤，绝不执行 |
| 兼容 Kiro | 同样的目录、文件名和任务格式，可以在 Kiro 和其他工具之间随意切换 |

完整对照见 [docs/compared-with-kiro.md](docs/compared-with-kiro.md)。

## 快速开始

1. 获取代码：`git clone https://github.com/mayor950/measure-twice`，把 `skills/measure-twice/` 复制到你的 AI 工具的 skills 目录（各工具的位置见 [adapters/README.md](adapters/README.md)，包括 Claude Code、Codex、Cursor、Kiro、Amazon Quick）。
2. 可选：把 `skills/measure-twice/templates/config.md` 复制到 `<项目>/.measure-twice/config.md`，填上你的依据文档、验证命令和人工专属清单。
3. 对 AI 说：

```
用 measure-twice：让用户可以把最多 10 条笔记置顶。
```

也可以说：「用 spec 修这个 bug：……」「快速 spec：……」「继续 note-pinning」「note-pinning 做到哪了」。

## 不能执行命令的 AI 怎么跑测试

云端 AI（比如 Amazon Quick）、浏览器里的助手、公司电脑上被禁掉命令行的 AI，都只能写文件。Measure Twice 用一个请求文件解决：

```
AI     ─写─▶ .measure-twice/requests/run.request   「pin-t03-1 check」
监视程序 ─跑─▶ 只执行 .measure-twice/watch.json 里 check 对应的命令
AI     ◀读─ .measure-twice/requests/status.json 和日志
```

[tools/watcher](tools/watcher) 里有 Python 版（任何系统）和 PowerShell 版（Windows，不用装 Python）。请求文件里的内容永远不会被执行。

## 免责声明

Measure Twice 是独立项目，与 Amazon、AWS、Kiro 团队没有任何关联，也未获其认可或赞助。文中提到 Kiro 只是为了说明文件格式兼容；工作流程是根据 Kiro 公开文档重新实现的。

## 许可证

MIT，见 [LICENSE](LICENSE)。
