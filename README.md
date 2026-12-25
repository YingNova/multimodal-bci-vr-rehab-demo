# 康游智创 · 脑卒中上肢康复训练平台

**Multimodal BCI-Integrated VR System for Post-Stroke Upper-Limb Rehabilitation**

康游智创是一套面向脑卒中上肢训练的桌面应用和交互游戏原型。系统把抬臂、翻转前臂、对指与握放等动作融入 Unity 场景，并结合头环信号和头动输入设计注意力训练。桌面应用用于选择任务、记录训练前信息和回看训练结果。

**[下载 Windows 单机版 1.2.0 · 约 530 MB](https://github.com/YingNova/multimodal-bci-vr-rehab-demo/releases/download/v1.2.0/Kangyou-Standalone-1.2.0-x64.exe)**　·　[查看全部发布文件](https://github.com/YingNova/multimodal-bci-vr-rehab-demo/releases/tag/v1.2.0)

安装包已包含桌面应用、SQLite 本地数据库和 **5 款原版 Unity 游戏**。完整安装只需下载这一个 EXE。_**APP和游戏都要在英文目录下，否则MediaPipeUnity无法打开摄像头。APP内的脑电分析可以参考releases里面的bdf文件**。_

[安装与使用](#安装与使用) · [单独下载游戏](#单独下载游戏) · [界面截图](#界面截图) · [演示视频](#演示视频) · [系统架构](#系统架构) · [代码与 SQL](#代码与-sql)

## 安装与使用

1. **准备环境**　使用 Windows 10 / 11 x64 和 .NET Framework 4.8，建议预留 3 GB 空间。无需另装 Unity 编辑器、Python 或 MySQL。
2. **选择位置**　退出旧版和游戏，运行 `Kangyou-Standalone-1.2.0-x64.exe`。点击「浏览」选择文件夹，核对实际安装路径后点击「开始安装」。
3. **注册登录**　打开「康游智创单机版」，首次使用时选择患者或医生注册。已有本机单机账号可直接登录。

<details>
<summary>查看安装界面、升级与校验方法</summary>

![安装器中选择安装位置并确认最终目录](media/preview/setup-120.png)

- 例如选择 `E:\康复训练`，程序安装到 `E:\康复训练\KangyouBCI`。原位置可直接更新。换位置后会保留旧程序，请使用新快捷方式启动。
- 同一 Windows 用户的单机数据保存在 `%LOCALAPPDATA%\KangyouBCI\Standalone\Data`。升级前请退出程序并备份整个 Data 文件夹。本地训练库未加密，请勿公开分享。
- 安装包未签名。在下载文件夹打开 PowerShell，运行 `Get-FileHash .\Kangyou-Standalone-1.2.0-x64.exe -Algorithm SHA256`，与 [SHA-256 校验清单](checksums/SHA256SUMS-v1.2.0.txt) 中的值核对。

</details>

| 登录角色 | 首次体验 |
| --- | --- |
| 患者 | 进入「康复训练」完成 10 题自评，查看游戏等级与推荐。选择游戏后可展开玩法说明。训练结束后，在「康复进度」按游戏查看记录。 |
| 医生 | 进入「演示档案」查看 8 份只读示例和 48 场模拟训练。选择一人查看曲线与明细。另可在「患者中心」查看已授权的患者。 |

摄像头任务需要相机权限。使用真实头环时，另需设备、驱动及配套的 HybridBCI 平台。可先在「设置」中选择已安装的平台，连接头环并打开在线采集。

游戏等级只用于选择游戏难度。临床分期由专业人员评估，演示数据仅供了解界面与流程。

## 单独下载游戏

**已安装单机版可跳过此节。** 只想单独运行某款游戏时，下载对应 ZIP 并完整解压，保留同目录的 `UnityPlayer.dll`、`*_Data` 和其他运行文件。若要保存个人训练记录，请从单机版的「康复训练」启动游戏。

| 游戏 | 操作 | 下载 | 解压后运行 |
| --- | --- | --- | --- |
| 大臂时钟 | 抬臂对准刻度并保持 | [ZIP · 48 MB](https://github.com/YingNova/multimodal-bci-vr-rehab-demo/releases/download/v1.2.0/arm-skyclock-windows.zip) | `SkyClock Arm Rehab.exe` |
| 前臂旋前旋后 | 跟随提示翻转手掌 | [ZIP · 125 MB](https://github.com/YingNova/multimodal-bci-vr-rehab-demo/releases/download/v1.2.0/forearm-rotation-windows.zip) | `XuanQianXuanHou.exe` |
| 对指康复 | 按目标完成对指与握放 | [ZIP · 44 MB](https://github.com/YingNova/multimodal-bci-vr-rehab-demo/releases/download/v1.2.0/finger-hands-windows.zip) | `HandsRehab2.exe` |
| 注意力与头动 | 通过头动控制航向、避障与穿环 | [ZIP · 81 MB](https://github.com/YingNova/multimodal-bci-vr-rehab-demo/releases/download/v1.2.0/brain-only-windows.zip) | `BrainRehab2.exe` |
| 多模态融合 | 结合头环输入与上肢动作完成任务 | [ZIP · 116 MB](https://github.com/YingNova/multimodal-bci-vr-rehab-demo/releases/download/v1.2.0/spring-multimodal-bci-windows.zip) | `SpringRehab.exe` |

GitHub 的 **Code → Download ZIP** 包含文档、媒体和示例代码。安装包与游戏运行文件请从上方链接或 [Releases](https://github.com/YingNova/multimodal-bci-vr-rehab-demo/releases/tag/v1.2.0) 下载。

## 界面截图

以下为桌面应用和 Unity 游戏实拍。左图展示 APP 的训练选择页，右图展示本次发布的单机版自评结果。

| APP 2.14.2 · 推荐与玩法 | 单机版 1.2.0 · 等级结果 |
| --- | --- |
| ![APP 训练选择页](media/preview/app-2142.jpg) | ![完成问卷后的游戏等级](media/preview/level.jpg) |

**桌面 APP · 康复训练页**

训练页集中显示五个游戏入口。训练前记录可选填患侧、辅助方式，以及专业人员已评定的 Brunnstrom 分期和 FMA-UE 分数。游戏得分和临床评估分别记录。

![康复训练页包含训练前记录和五个训练入口](media/app-training.jpg)

### 四个独立训练游戏

| 大臂时钟 · 四季天空时钟 | 前臂旋前旋后 · 星光舞台 |
| --- | --- |
| ![大臂时钟春季场景，骨架对准目标刻度后得分](media/game-screenshots/arm-spring.jpg) | ![星光舞台的手部骨架、目标方向和保持进度](media/game-screenshots/forearm-stage.jpg) |
| 侧抬上臂对准目标刻度，按画面提示保持和放下。 | 按提示翻转前臂，查看当前识别方向和保持进度。 |
| **对指康复 · 星光灯塔** | **脑机注意力与头动康复 · 春日草地** |
| ![星光灯塔中的中指对指提示、手部预览和训练明细](media/game-screenshots/hand-lighthouse.jpg) | ![春日草地的头动躲避任务和头环状态](media/game-screenshots/bci-meadow.jpg) |
| 按目标手指完成对指，配合握拳与张开动作。 | 在航行场景中使用注意力和头动完成躲避、穿环等任务。 |

<details>
<summary>查看更多大臂时钟与脑机航行场景</summary>

| 大臂时钟 · 夏天 | 大臂时钟 · 秋天 |
| --- | --- |
| ![夏天场景的 60 度目标和保持条](media/game-screenshots/arm-summer.jpg) | ![秋天场景的右臂活动范围目标](media/game-screenshots/arm-autumn.jpg) |
| **大臂时钟 · 冬天** | **脑机航行 · 秋季星空** |
| ![冬天场景的左臂活动范围目标](media/game-screenshots/arm-winter.jpg) | ![秋季星空的飞船穿环与头环状态](media/game-screenshots/bci-starry.jpg) |
| **脑机航行 · 春季浅青海湾** | **脑机航行 · 夏日雨林** |
| ![春季浅青海湾的浮标航道](media/game-screenshots/bci-bay.jpg) | ![夏日雨林的飞行画面和头环状态](media/game-screenshots/bci-rainforest.jpg) |

</details>

### 多模态融合康复

星空航行的靠星环节将头环注意力输入与前臂旋前、旋后结合。画面可同时呈现头环状态、手部骨架及动作提示。

| 靠星环节 | 前臂旋前提示 |
| --- | --- |
| ![融合游戏中的星空靠星环节和手势画面](media/game-screenshots/fusion-approach.jpg) | ![融合游戏中的手部骨架和左手旋前提示](media/game-screenshots/fusion-palm.jpg) |

## 演示视频

点击播放器即可观看早期演示。新版界面以本页截图为准。

### 桌面 APP 演示 · 29 秒

登录、选择训练项目、前臂旋转与对指示范。

https://github.com/user-attachments/assets/765cd917-97b1-40c8-932d-5c9057a4ff84

### 康复游戏演示 · 47 秒

大臂时钟、星空航行、夏日雨林、星光灯塔与深海破浪。

通过网盘分享的文件：展示视频.mp4
链接: https://pan.baidu.com/s/1uFCUsyrFGWWK4FczPeOgsw?pwd=uv8y 提取码: uv8y 
--来自百度网盘超级会员v1的分享

## 系统架构

从单机版启动游戏后，应用将训练记录保存在当前电脑上。

```mermaid
flowchart LR
    Camera["摄像头<br/>上肢姿态与手势"] --> Games["Unity 训练游戏"]
    Headband["脑机头环<br/>注意力与头动"] --> Games
    App["桌面 APP<br/>选任务、查看记录"] -->|启动训练| Games
    Games -->|写入训练事件与样本| Service["训练记录服务"]
    Service -->|写入与查询| Storage["本地数据库<br/>SQLite"]
    Service -->|返回训练记录| App
```

## 代码与 SQL

- [C# 计分示例](examples/Session.cs) 沿用早期模拟版的任务，展示如何生成任务、避免重复计分、切换场景和生成示例记录。
- [SQLite 训练分析](examples/preview.sql) 用临时表、约束和窗口函数计算同一编号、同一任务的命中率变化。首场没有上次结果，保留空值。
- [离线曲线示例](examples/progress.html) 选取桌面应用的 SVG 绘图函数，使用模拟数据，下载后可直接在浏览器打开。

运行 `python -X utf8 examples/verify_preview.py` 可在内存中检查 8 个编号、48 场记录和 5 项汇总。样例使用 Python 标准库与 SQLite 3.25 或更新版本。

## 运行数据示例

样例来自五款游戏的隔离软件测试。每款游戏从测试会话开始按 2 秒分组，只导出了含样本写入记录的时段和条数。整个测试使用专用的临时账号与空白数据库，CSV 不包含账号、原始信号、动作测量值或临床评估记录。

| CSV 字段 | 含义 | 例值 |
| --- | --- | --- |
| `task` | 游戏代号 | `arm` 大臂时钟 |
| `start_s` | 时段起点，相对会话开始的秒数 | `2` 表示第 2 秒至第 4 秒之前 |
| `samples` | 该时段写入的样本记录数 | `4` |

CSV 共 25 行、71 条样本记录。记录数用于核对软件写入链路。时段长度和写入数量受测试持续时间影响。

### 环境与步骤

浏览截图、视频和 CSV 只需浏览器。运行汇总示例需 Python 3.9 或更新版本，使用自带的 SQLite，无需安装 MySQL、Unity 或连接头环。

```sh
git clone https://github.com/YingNova/multimodal-bci-vr-rehab-demo.git
cd multimodal-bci-vr-rehab-demo
python -X utf8 examples/session_report.py
```

也可从 GitHub 的 **Code → Download ZIP** 下载并解压，再在解压目录中运行最后一条命令。

| 任务 | 有写入的时段数 | 样本记录数 |
| --- | ---: | ---: |
| 大臂时钟 | 5 | 15 |
| 前臂旋前旋后 | 5 | 8 |
| 对指康复 | 5 | 10 |
| 脑机注意力与头动康复 | 5 | 19 |
| 多模态融合康复 | 5 | 19 |

## 目录说明

| 路径 | 内容 |
| --- | --- |
| [`media/`](media/) | APP 与五款游戏的截图、两段演示视频 |
| [`data/test-sample-counts.csv`](data/test-sample-counts.csv) | 按任务和相对时间汇总的测试写入数量 |
| [`examples/session_report.py`](examples/session_report.py) | 读取 CSV、检查字段并运行汇总查询 |
| [`examples/summary.sql`](examples/summary.sql) | 针对示例内存表的汇总查询 |
| [examples/Session.cs](examples/Session.cs) | 早期模拟版的任务与计分示例 |
| [examples/preview.sql](examples/preview.sql) · [数据验证](examples/verify_preview.py) | 合成数据与分组查询 |
| [examples/progress.html](examples/progress.html) | 离线趋势图 |
| [checksums/](checksums/) | 各版本发布文件的 SHA-256 校验值 |
