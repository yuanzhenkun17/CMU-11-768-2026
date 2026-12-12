# CMU 11-768: AI Agents (2026)

个人学习笔记和作业。课程官网：https://www.cmu-agents.com/

课程资料保存在此目录，可从 `课程资源索引.md` 开始学习。这些资料不会自动上传；请遵守课程资料与作业的授权和公开政策，不要提交密钥、令牌或私人数据。`assignment-1` 是独立 Git 仓库，不能通过外层仓库直接提交其内部更改。

## 提交与推送

在 PowerShell 中运行：

```powershell
cd E:\desktop\testLearn\CMU-11-768-2026
git status
git add -- "要提交的文件路径"
powershell -NoProfile -ExecutionPolicy Bypass -File .\提交.ps1
```

脚本只提交已经暂存的文件，显示清单并要求确认。首次推送前需创建同名 GitHub 仓库；如果远端已有初始提交，先同步历史，避免覆盖。
