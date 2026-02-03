# Superpowers 快速安装 - Qoder

## 一键安装(推荐)

在任意目录运行以下命令:

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/obra/superpowers/refs/heads/main/.qoder/install.sh)
```

该脚本会:
1. 自动克隆 Superpowers 仓库到 `~/.qoder/superpowers`
2. 询问你选择项目级还是用户级安装
3. 创建所有必要的符号链接
4. 安装规则文件

## 手动安装

### 步骤 1: 克隆仓库

```bash
# 克隆到本地
git clone https://github.com/obra/superpowers.git
cd superpowers
```

### 步骤 2: 运行安装脚本

```bash
# 在 superpowers 目录中运行
.qoder/setup-skills.sh
```

### 步骤 3: 配置规则

1. 打开 Qoder IDE
2. 点击右上角用户图标(或 ⌘⇧, / Ctrl+Shift+,)
3. 选择 "Qoder Settings"
4. 左侧导航点击 "Rules"
5. 找到 "superpowers-core" 规则
6. 设置类型为 "Always Apply"(始终应用)

### 步骤 4: 重启 Qoder

重启 Qoder IDE 使技能生效。

## 验证安装

重启后,在对话框中输入 `/`,你应该看到:

- `/brainstorming`
- `/test-driven-development`
- `/systematic-debugging`
- `/writing-plans`
- `/executing-plans`
- 等 14 个技能...

## 使用示例

### 自动触发

```
我想添加一个用户登录功能
```

AI 会自动调用 `/brainstorming` 技能。

### 手动触发

```
/brainstorming
```

直接调用特定技能。

## 全局安装(所有项目可用)

如果你想在所有项目中使用 Superpowers:

```bash
# 克隆到全局位置
git clone https://github.com/obra/superpowers.git ~/.qoder/superpowers

# 创建全局技能目录
mkdir -p ~/.qoder/skills

# 创建符号链接
cd ~/.qoder/superpowers/skills
for skill in */; do
    ln -sf "$(pwd)/${skill}" ~/.qoder/skills/"${skill%/}"
done

# 复制规则文件
mkdir -p ~/.qoder/rules
cp ~/.qoder/superpowers/.qoder/rules/superpowers-core.md ~/.qoder/rules/

# 在 Qoder 设置中启用 superpowers-core 规则
```

## 在其他项目中使用

如果你已经全局安装,在任何项目中:

```bash
# 进入你的项目
cd your-project

# 创建项目级符号链接(可选)
mkdir -p .qoder/skills
cd .qoder/skills
ln -sf ~/.qoder/superpowers/skills/* .
```

## 更新

### 项目级安装

```bash
cd superpowers
git pull
```

### 全局安装

```bash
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

2. 确保每个技能目录都有 `SKILL.md` 文件:
   ```bash
   ls -la .qoder/skills/*/SKILL.md
   ```

3. 重启 Qoder IDE

### 规则未生效

1. 打开 Qoder Settings → Rules
2. 确保 "superpowers-core" 设置为 "Always Apply"
3. 重启 Qoder IDE

### 符号链接失败

如果符号链接创建失败,尝试使用绝对路径:

```bash
ln -sf /Users/你的用户名/path/to/superpowers/skills/brainstorming .qoder/skills/brainstorming
```

## 下一步

查看完整文档: [.qoder/README.md](README.md)

开始使用:
- 需要设计功能? 试试 `/brainstorming`
- 需要修复 bug? 试试 `/systematic-debugging`
- 需要写代码? 试试 `/test-driven-development`
