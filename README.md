# 康游智创 · 脑卒中上肢康复公开演示

**Multimodal BCI-Integrated VR System for Post-Stroke Upper-Limb Rehabilitation**

康游智创是一套面向脑卒中上肢训练的桌面应用和交互游戏原型。系统把抬臂、翻转前臂、对指与握放等动作融入 Unity 场景，并结合头环信号和头动输入设计注意力训练。桌面应用用于选择任务、记录训练前信息和回看训练结果。

[界面截图](#界面截图) · [演示视频](#演示视频) · [系统架构](#系统架构) · [运行数据示例](#运行数据示例)

## 界面截图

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

点击播放器上的播放按钮即可在线看。

### 桌面 APP 演示 · 29 秒

登录、选择训练项目、前臂旋转与对指示范。

https://github.com/user-attachments/assets/765cd917-97b1-40c8-932d-5c9057a4ff84

### 康复游戏演示 · 47 秒

大臂时钟、星空航行、夏日雨林、星光灯塔与深海破浪。

https://github.com/user-attachments/assets/a111d015-87f8-4511-97eb-310dc590f2ca

## 系统架构

下图展示完整原型的功能关系。公开仓库提供训练截图、演示视频、测试汇总和数据分析示例。

```mermaid
flowchart LR
    Camera["摄像头<br/>上肢姿态与手势"] --> Games["Unity 训练游戏"]
    Headband["脑机头环<br/>注意力与头动"] --> Games
    App["桌面 APP<br/>选任务、查看记录"] -->|启动训练| Games
    Games -->|写入训练事件与样本| Service["训练记录服务"]
    Service -->|写入与查询| Storage["数据存储<br/>SQLite 单机版 / MySQL 版"]
    Service -->|返回训练记录| App
```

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
