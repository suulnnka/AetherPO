# AetherPO

开源、零开模、可手搓的便携单声道采样器与步进音序器（科学计算器尺寸，ESP32-S3 驱动）。

![AetherPO Hero Render](docs/renders/aetherpo_mjf_dark.jpg)

## 核心硬件规格
- **尺寸与外观**：`84.4 × 154.0 × 16.8 mm`（TE OP-XY / Braun ET66 黑武士计算器工业风，R2.2 锐利倒角 + 三段阶梯沉台 + 5×7 竖向圆点阵喇叭孔，全 3D 打印免支撑双壳）
- **主控**：`ESP32-S3-WROOM-1-N8R2`（8MB Flash + 2MB Quad PSRAM，无 TF 卡，USB-C 直连管理采样）
- **音频链路**：`ES8311`（24-bit 单声道 Codec）+ `NS4150B` 功放 + `1511` 封闭音腔喇叭 + `4015` 硅胶减震麦 + 双 5 脚带开关 3.5mm TRS（Line In：**R=单声道音频 / L=PO-33 Sync 2 PPQN**，插入后硬件断开内置麦；Line Out：单声道，插入后硬件静音内置喇叭）
- **交互界面**：`2.25"` 全彩长条屏（`76×284`，横置 `284×76`，`ST7789P3`，焊接 10pin FPC）+ 屏幕上下 **4+6 颗辅助小按键**（上 4 + 下左 4 对齐屏幕 4 栏 + 下右 2 颗固定功能键）+ `4 × EC11` 无按压纯旋转编码器（曜石黑/枪灰/暖钛灰 + 1 颗焦橙点缀）+ `4 × 4` 高特 MX 兼容矮轴（**亮黑色无刻键帽** + 背面反贴 `SK6812-MINI-E` RGB 边缘光晕）
- **制造方式**：主板 **100% 背面单面贴片（JLC 经济型 SMT）** + 正面直插手焊 + 哑光黑 3D 打印上下壳（MJF PA12 / 哑光 PLA-CF）+ `503450` 软包锂电池

## 仓库目录
- [docs/hardware-spec.md](docs/hardware-spec.md) — 整机硬件架构、引脚分配表与总体规划
- [docs/pre-schematic-design.md](docs/pre-schematic-design.md) — 原理图前 6 大子电路精确参数与 Layout 避坑规则
- [docs/mechanical-design.md](docs/mechanical-design.md) — 3D 打印结构堆叠、紧固件清单与装机顺序
- [hardware/bom-jlc-smt.csv](hardware/bom-jlc-smt.csv) — 嘉立创背面单面 SMT BOM 清单（含立创编号与基础库标注）
- [cad/aetherpo_enclosure.scad](cad/aetherpo_enclosure.scad) — 参数化 OpenSCAD 外壳源码
- [cad/aetherpo_controls.scad](cad/aetherpo_controls.scad) — 参数化 OpenSCAD 操作件源码（MX 矮键帽 / EC11 旋钮帽 / 防脱落小键帽）
- [cad/stl/](cad/stl/) — 可直接零支撑切片打印的上壳、底壳、键帽、旋钮、小键帽及合盘 STL 文件
- [cad/dxf/aetherpo_top_plate.dxf](cad/dxf/aetherpo_top_plate.dxf) — 2D 精确开孔参考图（用于立创 EDA / KiCad 器件对齐）
- [docs/3d-viewer.html](docs/3d-viewer.html) — 交互式 3D 效果图网页（Three.js，支持旋转缩放、炭黑/哑光白切换、爆炸图层级、点击按键与旋钮实时联动 2.25" 屏幕波形）
- [docs/renders/](docs/renders/) — 炭黑 MJF 尼龙、哑光白与内部结构爆炸效果图
