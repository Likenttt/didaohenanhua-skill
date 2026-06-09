# 地地道道河南话，中 🌾

> 河南方言与本地化表达助手 Skill

将普通话转换为地道河南口吻，解释方言词汇，生成本地短视频文案和评论。

## 功能特性

- **普通话→河南口吻改写**：3档方言强度可调
- **方言词解释**：149个精选词汇，带拼音和例句
- **本地短视频脚本**：口播、评论区、生活吐槽
- **品牌本地化文案**：河南市场专属表达
- **地市语气差异**：郑州、洛阳、开封等18地市特色

## 词库规模

| 分类 | 数量 |
|------|------|
| 基础词汇（强度1） | 18 |
| 进阶词汇（强度2） | 28 |
| 高级词汇（强度3） | 20 |
| 常用句式 | 20 |
| 语气词 | 20 |
| 特色食物 | 15 |
| 地名地标 | 18 |
| 俗语歇后语 | 10 |
| **总计** | **149** |

---

## 安装

### 一键安装（推荐）

```bash
npx didaodidao-henan-hua
```

交互式选择要安装的 AI 编程工具，或使用命令行参数：

```bash
# 安装到 OpenClaw (龙虾 🦞)
npx didaodidao-henan-hua --openclaw

# 安装到 Claude Code
npx didaodidao-henan-hua --claude

# 安装到所有支持的工具
npx didaodidao-henan-hua --all

# 查看所有选项
npx didaodidao-henan-hua --help
```

### 支持的 AI 编程工具

| 工具 | 命令参数 | 安装路径 |
|------|----------|----------|
| **OpenClaw (龙虾 🦞)** | `--openclaw` | `~/.openclaw/workspace/skills/` |
| **Claude Code** | `--claude` | `~/.claude/skills/` |
| **OpenCode** | `--opencode` | `~/.opencode/skills/` |
| **Cursor** | `--cursor` | `~/.cursor/skills/` |
| **Windsurf** | `--windsurf` | `~/.windsurf/skills/` |
| **Aider** | `--aider` | `~/.aider/skills/` |
| **Cline** | `--cline` | `~/.cline/skills/` |
| **Continue** | `--continue` | `~/.continue/skills/` |
| **Codeium** | `--codeium` | `~/.codeium/skills/` |
| 自定义目录 | `--dir <path>` | 你指定的路径 |

### 手动安装

```bash
# 克隆仓库
git clone https://github.com/Likenttt/didaohenanhua-skill.git

# 复制到对应工具的 skills 目录
# OpenClaw (龙虾)
cp -r didaodidao-henan-hua ~/.openclaw/workspace/skills/

# Claude Code
cp -r didaodidao-henan-hua ~/.claude/skills/

# OpenCode
cp -r didaodidao-henan-hua ~/.opencode/skills/

# 其他工具类似，复制到对应 ~/.<tool>/skills/ 目录即可
```

---

## 使用示例

### OpenClaw (龙虾)

```bash
openclaw agent --message "把'这个产品很好用'改成河南口吻"
openclaw agent --message "用河南话解释一下'得劲'是啥意思"
```

### Claude Code

```bash
claude "把'这个产品很好用'改成河南口吻"
```

### 其他工具

在对应的 AI 编程工具中，直接输入以下提示词：

- "把这段话改成河南口吻"
- "用河南话解释一下这个方言词"
- "写一个河南风格的短视频文案"
- "用河南口吻锐评一下加班文化"

### 改写示例

**轻度改写（强度1）**
```
输入：这个产品很好用，价格也合适。
输出：这东西用着怪得劲，价儿也不算虚，属于买了不后悔那种，中。
```

**中度改写（强度2）**
```
输入：加班太累了，老板天天让加班。
输出：加班这事儿吧，偶尔赶项目中，天天赶项目就不中了。老板嘴上说奋斗，员工身上是电量告急。人不是烩面坯子，不能一直搁锅里煮。
```

**方言词解释**
```
输入："得劲"是啥意思？
输出：得劲就是舒服、爽、好用的意思。比如"这椅子坐着怪得劲"，就是说这椅子坐着很舒服。
```

---

## 方言强度说明

| 强度 | 描述 | 适用场景 |
|------|------|----------|
| 1 | 轻微河南味，外地人也能看懂 | 商务、正式场合 |
| 2 | 河南普通话，有明显口吻（默认） | 短视频、社交平台 |
| 3 | 方言浓度高，保留土话 | 本地生活、亲戚聊天 |

## 高频词汇 Top 10

| 排名 | 词汇 | 含义 | 使用频率 |
|------|------|------|----------|
| 1 | 中 | 可以、行、没问题 | ★★★★★ |
| 2 | 得劲 | 舒服、爽、好用 | ★★★★★ |
| 3 | 嘞 | 的、了 | ★★★★☆ |
| 4 | 咋 | 怎么 | ★★★★☆ |
| 5 | 啥 | 什么 | ★★★★☆ |
| 6 | 搁 | 在、从 | ★★★★☆ |
| 7 | 恁 | 你、你们 | ★★★☆☆ |
| 8 | 怪 | 很、挺 | ★★★☆☆ |
| 9 | 可 | 真、很 | ★★★☆☆ |
| 10 | 弄啥嘞 | 干什么呢 | ★★★☆☆ |

---

## 目录结构

```
didaodidao-henan-hua/
├── SKILL.md                    # Skill 主文件
├── README.md                   # 本文件
├── install.sh                  # 安装脚本
├── package.json                # npm 包配置
├── wordcloud_data.json         # 词云数据（用于宣传图）
├── resources/
│   ├── henan_lexicon.md        # 完整词库（149词）
│   ├── style_examples.md       # 风格示例
│   ├── city_tone_notes.md      # 地市语气差异
│   └── safety_rules.md         # 安全规则
└── tests/
    └── rewrite_cases.md        # 改写测试用例
```

---

## 核心原则

- ✅ 保留原意，不改变事实
- ✅ 输出自然、接地气、不恶俗
- ✅ 外地人基本能看懂
- ❌ 绝不输出地域歧视、地域攻击
- ❌ 不把"河南人"描述成固定性格
- ❌ 不使用攻击性刻板印象

## 适用场景

- 将普通话改写成河南口吻
- 解释河南方言词
- 写河南本地短视频脚本
- 写评论区锐评、生活吐槽
- 品牌/产品在河南市场的本地化文案

---

## 词云数据

`wordcloud_data.json` 包含完整词云数据，可用于生成宣传图：

```json
{
  "word": "中",
  "weight": 100,
  "category": "基础词汇"
}
```

支持的分类：基础词汇、进阶词汇、高级词汇、语气词、食物、地名、俗语

---

## License

MIT

## 贡献

欢迎提交 Issue 和 PR，一起完善河南方言词库！

GitHub: https://github.com/Likenttt/didaohenanhua-skill
