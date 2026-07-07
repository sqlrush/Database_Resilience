# Database_Resilience

存放数据库韧性测试基准 **ResBench v1.0.0**（`resbench-v1.0.0.rar`，343 MB）。

由于 GitHub 单文件上限为 100 MB，原压缩包已按 **45 MB / 卷** 拆分为多个分卷存放于 [`parts/`](parts/)。
下载后可通过脚本一键还原为原始 `.rar` 并自动做完整性校验。

| 项目 | 值 |
| --- | --- |
| 原文件 | `resbench-v1.0.0.rar` |
| 大小 | 343 MB |
| 分卷数 | 8（`partaa` … `partah`） |
| 每卷大小 | 45 MB（末卷 28 MB） |
| SHA-256 | `345a5d0c478743d1175c9c092b28f7547e8b28aaa9a989a3ba7f6e8a9fca5bc6` |

## 下载并还原

### 1. 获取仓库

```bash
git clone https://github.com/sqlrush/Database_Resilience.git
cd Database_Resilience
```

> 也可以在网页上点 **Code → Download ZIP**，解压后进入目录。

### 2. 还原

**macOS / Linux（推荐）**

```bash
bash restore.sh
```

脚本会自动合并所有分卷并校验 SHA-256，成功后生成 `resbench-v1.0.0.rar`。

**手动合并（任意 Unix 环境）**

```bash
cat parts/resbench-v1.0.0.rar.part* > resbench-v1.0.0.rar
shasum -a 256 -c resbench-v1.0.0.rar.sha256   # 校验（应输出 OK）
```

**Windows（PowerShell）**

```powershell
cmd /c "copy /b parts\resbench-v1.0.0.rar.part* resbench-v1.0.0.rar"
# 校验
(Get-FileHash resbench-v1.0.0.rar -Algorithm SHA256).Hash.ToLower()
# 应等于 345a5d0c478743d1175c9c092b28f7547e8b28aaa9a989a3ba7f6e8a9fca5bc6
```

> Windows 也可直接安装 Git Bash，然后执行 `bash restore.sh`。

### 3. 解压

得到 `resbench-v1.0.0.rar` 后用任意解压工具打开：

```bash
unrar x resbench-v1.0.0.rar
```

或使用 **The Unarchiver（macOS）** / **7-Zip、WinRAR（Windows）**。

## 原理说明

- 拆分：`split -b 45m resbench-v1.0.0.rar parts/resbench-v1.0.0.rar.part`
- 分卷后缀按 `aa, ab, ac …` 字典序排列，`cat ...part*` 通配展开即为正确顺序，合并后与原文件**逐字节一致**。
- `resbench-v1.0.0.rar.sha256` 用于验证还原文件与原文件完全相同。
