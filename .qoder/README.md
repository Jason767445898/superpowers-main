# Superpowers for Qoder

完整的软件开发工作流技能系统,现已支持 [Qoder](https://qoder.com)。

## 快速安装

### 方式 1: 项目级安装(推荐)

如果你只想在当前项目使用 Superpowers:

```bash
# 克隆项目到本地
git clone https://github.com/obra/superpowers.git

# 进入项目目录
cd superpowers

# 运行安装脚本
.qoder/setup-skills.sh

# 重启 Qoder IDE
```

### 方式 2: 全局安装

如果你想在所有项目中使用 Superpowers:

```bash
# 克隆到 Qoder 配置目录
git clone https://github.com/obra/superpowers.git ~/.qoder/superpowers

# 创建符号链接
mkdir -p ~/.qoder/skills
cd ~/.qoder/superpowers/skills
for skill in */; do
    ln -sf "$(pwd)/${skill}" ~/.qoder/skills/"${skill%/}"
done

# 重启 Qoder IDE
```

## 验证安装

重启 Qoder 后,在对话框中输入 `/`,你应该能看到所有可用的技能:

- `/brainstorming` - 交互式设计优化
- `/test-driven-development` - TDD 开发流程
- `/systematic-debugging` - 系统化调试方法
- `/writing-plans` - 创建实施计划
- `/executing-plans` - 批量执行计划
- 等等...

## 使用方式

### 自动触发

直接描述你的需求,AI 会自动选择合适的技能:

```
我想添加一个用户登录功能
```

AI 会自动调用 `brainstorming` 技能来设计功能。

```
这个 bug 需要修复
```

AI 会自动调用 `systematic-debugging` 技能进行调试。

### 手动触发

使用 `/技能名` 手动触发特定技能:

```
/brainstorming
/test-driven-development
/systematic-debugging
```

## 可用技能

### 测试
- **test-driven-development** - RED-GREEN-REFACTOR 循环

### 调试
- **systematic-debugging** - 4 阶段根因分析流程
- **verification-before-completion** - 确保问题真正解决

### 协作
- **brainstorming** - 苏格拉底式设计优化
- **writing-plans** - 详细实施计划
- **executing-plans** - 批量执行与检查点
- **dispatching-parallel-agents** - 并发子代理工作流
- **requesting-code-review** - 代码审查清单
- **receiving-code-review** - 响应反馈
- **using-git-worktrees** - 并行开发分支
- **finishing-a-development-branch** - 合并/PR 决策流程
- **subagent-driven-development** - 快速迭代与两阶段审查

### 元技能
- **writing-skills** - 创建新技能的最佳实践
- **using-superpowers** - 技能系统介绍

## 核心工作流

1. **brainstorming** - 在编写代码前激活,通过提问优化设计
2. **using-git-worktrees** - 设计批准后激活,创建隔离工作空间
3. **writing-plans** - 将工作分解为 2-5 分钟的小任务
4. **subagent-driven-development** 或 **executing-plans** - 执行计划
5. **test-driven-development** - 在实施期间强制执行 TDD
6. **requesting-code-review** - 任务间审查代码
7. **finishing-a-development-branch** - 完成后验证并合并

## 哲学

- **测试驱动开发** - 始终先写测试
- **系统化而非临时** - 流程优于猜测
- **降低复杂性** - 简单性是首要目标
- **证据而非声明** - 在宣布成功前验证

## 更新

```bash
# 项目级安装
cd /path/to/superpowers
git pull

# 全局安装
cd ~/.qoder/superpowers
git pull
```

重启 Qoder IDE 以加载更新。

## 故障排查

### 技能未显示

1. 检查符号链接:
```bash
ls -la .qoder/skills/
```

2. 确保每个技能目录都包含 `SKILL.md` 文件

3. 重启 Qoder IDE

### 技能无法触发

1. 尝试手动触发: `/技能名`
2. 检查 Qoder 日志查看错误信息
3. 确保使用正确的技能名称(小写,连字符分隔)

## 创建自定义技能

在 `.qoder/skills/` 创建你自己的技能:

```bash
mkdir -p .qoder/skills/my-custom-skill
```

创建 `.qoder/skills/my-custom-skill/SKILL.md`:

```markdown
---
name: my-custom-skill
description: 在 [条件] 时使用 - [功能说明]
---

# 我的自定义技能

[技能内容]
```

## 支持

- **问题反馈**: https://github.com/obra/superpowers/issues
- **主文档**: https://github.com/obra/superpowers
- **Qoder 文档**: https://docs.qoder.com

## 许可证

MIT License - 详见 LICENSE 文件
