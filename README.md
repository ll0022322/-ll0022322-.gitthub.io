# 我的一次尝试

个人博客源码（Hexo + Fluid 主题 + GitHub Pages）。

- 线上地址：<https://ll0022322.github.io/>
- 仓库：<https://github.com/ll0022322/ll0022322.github.io>

> 写文章、换主题、开评论的完整操作，见 **[使用说明.md](使用说明.md)**。

## 常用操作

| 想做什么 | 命令 / 脚本 |
| --- | --- |
| 写新文章 | `hexo new "文章标题"`（或 `node .\node_modules\hexo-cli\bin\hexo new "标题"`） |
| 新建页面 | `hexo new page about` |
| 本地预览 | 双击运行 `preview.ps1`，打开 http://localhost:4000 |
| 生成静态文件 | `hexo generate`（输出到 `public/`） |
| 发布上线 | 双击运行 `deploy.ps1` |

脚本里已经用 `node .\node_modules\hexo-cli\bin\hexo` 调用，所以**不需要全局安装 hexo-cli**。

## 目录结构

```
blog/
├── _config.yml          # 站点配置（标题、作者、url、deploy）
├── _config.fluid.yml    # Fluid 主题配置（导航栏、首页文案、关于页等）
├── scaffolds/           # 文章模板
├── source/
│   ├── _posts/          # 文章（Markdown）
│   ├── about/           # 关于页
│   └── images/          # 图片（可用 /images/xxx.png 引用）
├── themes/              # 本地主题目录（当前为空，主题从 node_modules 加载）
├── public/              # 生成结果（部署时推送，已被 git 忽略）
├── deploy.ps1           # 一键发布
└── preview.ps1          # 本地预览
```

## 分支约定

| 分支 | 内容 |
| --- | --- |
| `main` | 生成好的静态站点，GitHub Pages 从这里发布 |
| `source` | Hexo 源码（本仓库的提交走这里） |

## 坑与注意

1. **中文用户名 + Git 自带 ssh**：本机用户目录为 `Admin1（无密码）`，Git 内置的 MSYS ssh 会把路径转义成乱码，报
   `Permission denied (publickey)`。解决办法已内置在 `deploy.ps1`：设置
   `GIT_SSH_COMMAND=C:/Windows/System32/OpenSSH/ssh.exe`（仓库里也已 `git config core.sshCommand`）。
2. **仓库必须叫 `ll0022322.github.io`**：GitHub Pages 用户主页对仓库名要求严格，一个字符都不能错。
3. **node_modules 未提交**：换电脑后先执行 `npm install --ignore-scripts`（沙箱/杀软下 postinstall 可能被拦，hexo-util 的脚本可跳过）。
4. **图片引用**：把图片放进 `source/images/`，Markdown 里写 `![](/images/图片名.png)`。
5. **发布延迟**：推送后 GitHub Pages 构建约需 30–90 秒。

## 修改站点信息

- 标题 / 副标题 / 作者 / 描述：`_config.yml` 顶部 `title`、`subtitle`、`author`、`description`
- 导航栏标题、首页大字：`_config.fluid.yml` 中 `navbar.blog_title`、`index.slogan.text`
- 关于页头像与简介：`_config.fluid.yml` 中 `about.avatar`、`about.name`、`about.intro`
