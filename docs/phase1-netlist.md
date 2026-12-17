# AetherPO Phase 1（`AetherPO-Dev`）引脚级原理图连接表（Netlist 检查表）

> **用途**：直接在立创 EDA 专业版 / KiCad 中按表连线并逐项打勾复核，与 [phase1-devboard-spec.md](phase1-devboard-spec.md)、[phase1-bom-jlc-smt.csv](../hardware/phase1-bom-jlc-smt.csv) 严格一致。  
> **规则**：所有 IC 均先按立创编号导入官方符号，**连线以引脚名称为准**（括号内为核对过的标准引脚号；未标引脚号的器件请以立创官方符号为准）。

---

## 0. 全局电源与地网络总览

| 网络名 | 电压 | 来源 | 供往目标 |
| :--- | :---: | :--- | :--- |
| `VBUS_RAW` | 5.0V | `J1` USB-C `VBUS` | 经 `F1`（`PPTC 1A`）→ `VBUS_5V` |
| `VBUS_5V` | 5.0V | `F1` 输出端 | `U4`（`SY8089`）、`U5`（`SGM2036`）、`U3`（`NS4150B`）、`U11`（`VCCB`）、`LED1~16`、`LED_PWR` |
| `VDD_3V3_DIG` | 3.32V | `U4`（`SY8089AAAC`） | `U1`（`ESP32-S3`）、`U2`（`PVDD/DVDD`）、`U7~U10`（`74HC165D`）、`U11`（`VCCA/DIR`）、`J4`（`VDD`）、`Q2`（`S` 背光）、`J6`（`UART0`）、全部上拉电阻 |
| `AVDD_3V3` | 3.30V | `U5`（`SGM2036S-3.3`） | `U2`（`ES8311 AVDD`）、`MK1`（模拟 MEMS 硅麦经 `1kΩ/10uF` 滤波） |
| `GND` | 0V | 数字主地平面（L2） | 全板数字电路、电源、`NS4150B`、`LED1~16`、`USB-C`、`Q3`（`Sync`） |
| `AGND` | 0V | 模拟音频孤岛地（L2 分割） | `U2`（`ES8311`）、`U5`（`SGM2036`）、`MK1`、`J2/J3` 音频地；**仅在 `U2` 底部 `EP` 附近用 1 个短桥（或 `0Ω` 电阻）单点连至 `GND`** |

---

## 1. `J1` USB-C（`C165948`）+ 电源保护与稳压（`U4` / `U5`）

| 器件 | 引脚 / 名称 | 连接网络 / 器件 | 备注 |
| :--- | :--- | :--- | :--- |
| **`J1`** (`TYPE-C-31-M-12`) | `VBUS` (全部并联) | `VBUS_RAW` | 经 `F1`（`PPTC 1A 1206`）→ `VBUS_5V` |
| | `GND` + 外壳固定脚 `SHIELD` | `GND` | — |
| | `CC1` | 经 **`5.1kΩ`** → `GND` | **必须独立电阻，不可与 CC2 共用** |
| | `CC2` | 经 **`5.1kΩ`** → `GND` | 同上 |
| | `DP1` & `DP2`（短接） | `D1` `I/O1` | 经 `USBLC6-2SC6` 保护 |
| | `DN1` & `DN2`（短接） | `D1` `I/O2` | 同上 |
| | `SBU1`, `SBU2` | `NC` | 悬空 |
| **`D1`** (`USBLC6-2SC6`) | `VBUS` (Pin 5) | `VBUS_RAW` | 紧靠 `J1` 放置 |
| | `GND` (Pin 2) | `GND` | — |
| | `I/O1` (Pin 1/6 穿通) | `USB_DP` → `U1 GPIO 20` | 差分短直走线 |
| | `I/O2` (Pin 3/4 穿通) | `USB_DN` → `U1 GPIO 19` | 同上 |
| **`VBUS_5V` 入口** | — | `22uF`（0805）→ `GND` | 入口储能退耦 |
| **`LED_PWR`** | 阳极 / 阴极 | `VBUS_5V` → **`1kΩ`** → 阳极；阴极 → `GND` | 5V 上电指示灯（约 `3 mA`） |
| **`U4`** (`SY8089AAAC`) | `VIN` (Pin 4) | `VBUS_5V` | 就近并 **`22uF` + `100nF`** → `GND` |
| | `EN` (Pin 1) | `VBUS_5V` | 上电即开启 |
| | `GND` (Pin 2) | `GND` | — |
| | `LX/SW` (Pin 3) | 接 **`L1`（`2.2uH`）** 一端 | `L1` 另一端接 `VDD_3V3_DIG`（粗短走线） |
| | `FB` (Pin 5) | `VDD_3V3_DIG` → **`100kΩ`** → `FB` → **`22kΩ`** → `GND` | 输出 $0.6 \times (1 + 100/22) \approx \mathbf{3.32\text{ V}}$ |
| | `VDD_3V3_DIG` 输出端 | **`22uF` + `100nF`** → `GND` | 紧靠 `L1` 输出端 |
| **`U5`** (`SGM2036S-3.3`) | `IN` (Pin 1) | `VBUS_5V` | 就近并 **`1uF` + `100nF`** → `AGND` |
| | `GND` (Pin 2) | `AGND` | — |
| | `EN` (Pin 3) | `VBUS_5V` | 上电即开启 |
| | `BP/NC` (Pin 4) | `NC`（按立创符号确认） | 若为 `BP` 脚可空置或接 `10nF` |
| | `OUT` (Pin 5) | `AVDD_3V3` | 就近并 **`1uF` + `100nF`** → `AGND` |

---

## 2. `U1` 主控 `ESP32-S3-WROOM-1-N8R2`（`C2913204`）

| 符号引脚名 | 所属子系统 | 目标网络 | 串接 / 外围元件 |
| :--- | :--- | :--- | :--- |
| `3V3` (Pin 2) | 供电 | `VDD_3V3_DIG` | 紧贴 **`22uF` + `100nF`** → `GND` |
| `GND` (Pin 1, 40, `EP` 41) | 地 | `GND` | 底部散热焊盘打过孔连至 L2 `GND` |
| `EN` (Pin 3) | 复位 | `MCU_EN` | **`10kΩ`** 上拉至 `VDD_3V3_DIG` + **`1uF`** → `GND` + `SW_RST` → `GND` |
| `IO0` (Pin 27) | 下载模式 | `MCU_BOOT` | **`10kΩ`** 上拉至 `VDD_3V3_DIG` + `SW_BOOT` → `GND` |
| `IO1` | 预留 | `NC` / `TP_IO1` | 原 `VBAT_ADC`，Phase 1 空闲 |
| `IO2` | 编码器 1 | `ENC1_A` | `10kΩ` 上拉 + `10nF` → `GND` |
| `IO3` | 屏幕复位 | `LCD_RST` | → `J4` Pin 3（`RESX`） |
| `IO4` | 音频 I2S | `I2S_MCLK` | 经 **`33Ω`** → `U2` Pin 2（`MCLK`） |
| `IO5` | 音频 I2S | `I2S_BCLK` | 经 **`33Ω`** → `U2` Pin 6（`SCLK`） |
| `IO6` | 音频 I2S | `I2S_WS` | 经 **`33Ω`** → `U2` Pin 8（`LRCK`） |
| `IO7` | 音频 I2S | `I2S_DOUT` | 经 **`33Ω`** → `U2` Pin 9（`DSDIN`） |
| `IO8` | 音频 I2C | `I2C_SDA` | **`4.7kΩ`** 上拉至 `VDD_3V3_DIG` → `U2` Pin 19（`CDATA`） |
| `IO9` | 音频 I2C | `I2C_SCL` | **`4.7kΩ`** 上拉至 `VDD_3V3_DIG` → `U2` Pin 1（`CCLK`） |
| `IO10` | 屏幕 SPI | `LCD_CS` | → `J4` Pin 8（`CSX`） |
| `IO11` | 屏幕 SPI | `LCD_MOSI` | → `J4` Pin 5（`SDA`） |
| `IO12` | 屏幕 SPI | `LCD_SCLK` | → `J4` Pin 6（`SCL`） |
| `IO13` | 屏幕 SPI | `LCD_DC` | → `J4` Pin 4（`D/CX`） |
| `IO14` | 编码器 4 | `ENC4_B` | `10kΩ` 上拉 + `10nF` → `GND` |
| `IO15` | 音频 I2S | `I2S_DIN` | 经 **`33Ω`** → `U2` Pin 7（`ASDOUT`） |
| `IO16` | 编码器 3 | `ENC3_B` | `10kΩ` 上拉 + `10nF` → `GND` |
| `IO17` | 耳机检测 | `HP_DET` | 接 `J3` `TN` RC 滤波节点与 `Q4` `G` |
| `IO18` | 编码器 2 | `ENC2_B` | `10kΩ` 上拉 + `10nF` → `GND` |
| `IO19` | 原生 USB | `USB_DN` | → `D1` `I/O2` → `J1 DN` |
| `IO20` | 原生 USB | `USB_DP` | → `D1` `I/O1` → `J1 DP` |
| `IO21` | 编码器 4 | `ENC4_A` | `10kΩ` 上拉 + `10nF` → `GND` |
| `IO35` | PO-33 Sync | `SYNC_IN` | 接 `Q3`（`MMBT3904`）集电极 `C`（带 `10kΩ` 上拉） |
| `IO36` | Line In 检测 | `LINE_IN_DET` | 接 `J2` `TN`（带 `100kΩ` 上拉至 `VDD_3V3_DIG`） |
| `IO37` | 预留 | `NC` / `TP_IO37` | 原 `PWR_HOLD`，Phase 1 空闲（固件拉高无影响） |
| `IO38` | 按键扫描 | `KEY_PL` | 并联接 `U7~U10` Pin 1（`SH/LD`） |
| `IO39` | 按键扫描 | `KEY_CLK` | 并联接 `U7~U10` Pin 2（`CLK`） |
| `IO40` | 按键扫描 | `KEY_DATA` | 接末级 `U10` Pin 9（`QH`） |
| `IO41` | 编码器 2 | `ENC2_A` | `10kΩ` 上拉 + `10nF` → `GND` |
| `IO42` | 编码器 1 | `ENC1_B` | `10kΩ` 上拉 + `10nF` → `GND` |
| `TXD0 / IO43` (Pin 37) | 调试串口 | `UART0_TX` | → `J6` Pin 1 |
| `RXD0 / IO44` (Pin 36) | 调试串口 | `UART0_RX` | → `J6` Pin 2 |
| `IO45` | 屏幕背光 | `LCD_BL` | **Strapping 脚**：`10kΩ` 下拉 → `GND`；经 **`330Ω`** → `Q5` `G` |
| `IO46` | 功放使能 | `AMP_SHDN` | **Strapping 脚**：`10kΩ` 下拉 → `GND`；经 **`10kΩ`** → `U3` Pin 1（`CTRL`） |
| `IO47` | 编码器 3 | `ENC3_A` | `10kΩ` 上拉 + `10nF` → `GND` |
| `IO48` | RGB 灯链 | `LED_DATA` | → `U11`（`SN74LVC1T45`）`A` 脚 |

---

## 3. 音频链路（`U2` `ES8311` + `U3` `NS4150B` + `MK1` + `J2/J3` + `J5`）

### 3.1 `U2` `ES8311`（`C962342`，QFN-20-EP）
| Pin | 名称 | 连接 | 备注 |
| :---: | :--- | :--- | :--- |
| 1 | `CCLK` | `I2C_SCL`（`IO9`，`4.7kΩ` 上拉） | — |
| 2 | `MCLK` | 经 `33Ω` 接 `IO4` | `33Ω` 靠近 `U1` 放置 |
| 3 | `PVDD` | `VDD_3V3_DIG` | 就近 **`100nF`** → `GND` |
| 4 | `DVDD` | `VDD_3V3_DIG` | 就近 **`100nF`** → `GND` |
| 5 | `DGND` | `AGND` | 与 Pin 10 / `EP` 汇接后单点连 `GND` |
| 6 | `SCLK` | 经 `33Ω` 接 `IO5` | — |
| 7 | `ASDOUT` | 经 `33Ω` 接 `IO15` | — |
| 8 | `LRCK` | 经 `33Ω` 接 `IO6` | — |
| 9 | `DSDIN` | 经 `33Ω` 接 `IO7` | — |
| 10 | `AGND` | `AGND` | — |
| 11 | `AVDD` | `AVDD_3V3` | 就近 **`10uF` + `1uF` + `100nF`** → `AGND` |
| 12 | `OUTP` | 分两路：① 经 `100nF` + **`100kΩ`** → `U3` Pin 3（`INP`）；② 经 **`47uF ∥ 47uF`** → `LINE_OUT_AC` | `LINE_OUT_AC` 见 3.4 节 |
| 13 | `OUTN` | 经 `100nF` + **`100kΩ`** → `U3` Pin 4（`INN`） | **严禁接耳机 `Ring` 或 `GND`！** |
| 14 | `DACVREF` | 就近 **`1uF`** → `AGND` | 不可省略 |
| 15 | `ADCVREF` | 就近 **`1uF`** → `AGND` | 不可省略 |
| 16 | `VMID` | 就近 **`1uF`** → `AGND` | 不可省略 |
| 17 | `MIC1N` | 经 **`1uF`** → `AGND` | 单端输入参考 |
| 18 | `MIC1P` | 经 **`1uF`** → `J2` `R`（Ring） | — |
| 19 | `CDATA` | `I2C_SDA`（`IO8`，`4.7kΩ` 上拉） | — |
| 20 | `CE` | `AGND`（直接接地） | **I2C 7-bit 地址固定为 `0x18`** |
| 21 | `EP` | `AGND` | 在此处做 **`AGND` ↔ `GND` 单点桥接** |

### 3.2 `MK1` 顶进音模拟 MEMS 硅麦（`C7566905`，核对 `VDD_max ≥ 3.3V`）
- `AVDD_3V3` → **`1kΩ`** → `MIC_VDD`（并 **`10uF` + `100nF`** → `AGND`）→ `MK1 VDD`（**无 `2.2kΩ` 偏置电阻**）。
- `MK1 GND`（及金属壳脚）→ `AGND`。
- `MK1 OUT` → **`1uF`** 隔直 → `J2` `RN`（Ring-NC）。

### 3.3 `J2` Line In（`PJ-327A` 5P SMD）+ `SYNC_IN` 整形
| `J2` 触点 | 连接 | 备注 |
| :--- | :--- | :--- |
| `S` (Sleeve) | `AGND` | 核对 `PJ-327A` 规格书脚号 |
| `T` (Tip) | ① **`10kΩ`** → `GND`；② **`10kΩ`** → `Q3`（`MMBT3904`）基极 `B` | PO-33 Sync 脉冲输入（L 声道） |
| `TN` (Tip-NC) | `LINE_IN_DET`（`IO36`）+ **`100kΩ`** 上拉至 `VDD_3V3_DIG` | 未插 `~0.30V`（LOW），插入 `3.3V`（HIGH） |
| `R` (Ring) | ① **`100kΩ`** → `AGND`；② 经 **`1uF`** → `U2` Pin 18（`MIC1P`） | 单声道音频输入（R 声道） |
| `RN` (Ring-NC) | ① **`100kΩ`** → `AGND`；② 接 `MK1 OUT` 隔直电容 | 插入后自动物理断开内置麦 |
| **`Q3`** (`MMBT3904`) | `B` 接 `D3`（`1N4148W`）阴极（阳极接 `GND`）及 **`100kΩ`** → `GND`；`E` → `GND`；`C` → `SYNC_IN`（`IO35`）+ **`10kΩ`** 上拉至 `VDD_3V3_DIG` | 阈值 `~0.76V`，固件配下降沿中断 |

### 3.4 `J3` Line Out（`PJ-327A` 5P SMD）+ 硬件静音
| 节点 / 触点 | 连接 | 备注 |
| :--- | :--- | :--- |
| `LINE_OUT_AC` | `U2 OUTP` 经 **`47uF ∥ 47uF`**（1206）后节点；接 **`4.7kΩ`** → `AGND` | 泄放防拔插爆音 |
| `J3 T` (Tip) | `LINE_OUT_AC` 经 **`22Ω`** → `T` | 同相双单声道 |
| `J3 R` (Ring) | `LINE_OUT_AC` 经 **`22Ω`** → `R` | 同上 |
| `J3 S` (Sleeve) | `AGND` | — |
| `J3 RN` | `NC` | 空置 |
| `J3 TN` (Tip-NC) | **`100kΩ`** 上拉至 `VDD_3V3_DIG`；再经 **`100kΩ`** 串联 → `HP_DET_FILT`（并 **`1uF`** → `GND`） | `f_c ≈ 1.6 Hz` 防音频误触发 |
| `HP_DET_FILT` | 同时接 `U1 IO17`（`HP_DET`）与 **`Q4`（`AO3400A`）`G`** | 插入后 `Q4` 导通拉死功放 `CTRL` |
| **`Q4`** (`AO3400A`) | `D` → `U3` Pin 1（`CTRL`）；`S` → `GND` | 硬件强制静音喇叭 |

### 3.5 `U3` `NS4150B`（`C189961`，MSOP-8）+ `J5` `PH2.0-2P-LT`（`C722761`）
| Pin | 名称 | 连接 | 备注 |
| :---: | :--- | :--- | :--- |
| 1 | `CTRL` | 经 **`10kΩ`** 接 `IO46`（`IO46` 端另接 `10kΩ` → `GND`），并接 `Q4 D` | 高电平开启 |
| 2 | `BYPASS` | **就近 `1uF` → `GND`** | **⚠️ 必接！内部共模旁路防爆音** |
| 3 | `INP` | `U2 OUTP` → **`100nF`** → **`100kΩ`** → `INP` | **`100kΩ` 降增益保护 `8Ω 0.5W` 喇叭**（`f_c ≈ 16 Hz`） |
| 4 | `INN` | `U2 OUTN` → **`100nF`** → **`100kΩ`** → `INN` | 同上 |
| 5 | `VoN` | 粗线（`≥0.5 mm`）→ `J5` Pin 2 | 差分 BTL 负极 |
| 6 | `VDD` | `VBUS_5V` | 就近 **`10uF` + `100nF`** → `GND` |
| 7 | `GND` | `GND` | — |
| 8 | `VoP` | 粗线（`≥0.5 mm`）→ `J5` Pin 1 | 差分 BTL 正极（单喇叭不惧正反插） |

> **⚠️ `8Ω 0.5W` 喇叭保护**：`5V` 供电下 `NS4150B` 峰值理论可达 `~1.5~1.8W`，已将输入串联电阻调大至 **`100kΩ`**（复用基础库）大幅压低硬件增益；**固件仍需对 `ES8311` 喇叭预设音量加软件限幅（输出 `≤ 2.0 Vrms`）**。

---

## 4. `J4` 8pin FPC 屏幕（`T225X7-C08-07-TP-GAA`）+ 高侧背光

| `J4` Pin | 屏幕定义 | 连接 |
| :---: | :--- | :--- |
| 1 | `LED-A` | `Q2 D` → **`10Ω ∥ 10Ω`（等效 `5Ω`）** → Pin 1（约 `64 mA` @ `3.32V`） |
| 2 | `GND` | `GND` |
| 3 | `RESX` | `LCD_RST`（`IO3`） |
| 4 | `D/CX` | `LCD_DC`（`IO13`） |
| 5 | `SDA` | `LCD_MOSI`（`IO11`） |
| 6 | `SCL` | `LCD_SCLK`（`IO12`） |
| 7 | `VDD` | `VDD_3V3_DIG`（紧贴 **`100nF`** → `GND`） |
| 8 | `CSX` | `LCD_CS`（`IO10`） |

- **高侧 PWM 背光**：
  - `Q5`（`AO3400A`）：`G` 经 `330Ω` 接 `IO45`（`IO45` 另接 `10kΩ` → `GND`）；`S` → `GND`；`D` → `Q2 G`。
  - `Q2`（`AO3401A`）：`S` → `VDD_3V3_DIG`；`G` 经 **`10kΩ`** 上拉至 `VDD_3V3_DIG` 并接 `Q5 D`；`D` → `10Ω ∥ 10Ω` → `J4` Pin 1。

---

## 5. 按键扫描（`U7~U10` `74HC165D`）、编码器与 RGB 灯链

### 5.1 `4× 74HC165D`（`C61060`，SOP-16）级联
- **公共脚（4 颗相同）**：`VCC` (16) → `VDD_3V3_DIG`（每颗并 **`100nF`** → `GND`）；`GND` (8) → `GND`；`SH/LD` (1) → `KEY_PL`（`IO38`）；`CLK` (2) → `KEY_CLK`（`IO39`）；`CLK_INH` (15) → `GND`；`QH_N` (7) → `NC`。
- **级联链**：`U7 SER` (10) → `GND`；`U7 QH` (9) → `U8 SER` (10)；`U8 QH` (9) → `U9 SER` (10)；`U9 QH` (9) → `U10 SER` (10)；`U10 QH` (9) → `KEY_DATA`（`IO40`）。
- **26 路按键映射**（每路均配 **`10kΩ`** 上拉至 `VDD_3V3_DIG`，按键另一端接 `GND`）：
  - `U7`（`A..H` = Pin `11,12,13,14,3,4,5,6`）：`SW01 ~ SW08`
  - `U8`（`A..H`）：`SW09 ~ SW16`
  - `U9`（`A..H`）：`F1, F2, F3, F4, S1, S2, S3, S4`
  - `U10`（`A, B` = Pin `11, 12`）：`SW_ON`（直接接入，无隔离二极管）、`SW_SHF`；**`U10` 其余 6 脚（`C..H` = Pin `13,14,3,4,5,6`）直接接 `GND`**。

### 5.2 `4× EC11` SMD 编码器（`ENC1~ENC4`）
- 公共脚 `C` → `GND`；若带按压开关脚 `SW1/SW2` → `NC`（悬空）；金属外壳/固定脚 → `GND`。
- 每路 `A`、`B` 均接 **`10kΩ`** 上拉至 `VDD_3V3_DIG` + **`10nF`** → `GND`，连至：
  - `ENC1`: `IO2` / `IO42` | `ENC2`: `IO41` / `IO18` | `ENC3`: `IO47` / `IO16` | `ENC4`: `IO21` / `IO14`。

### 5.3 `U11` 电平转换 + `16× WS2812B-2020-V6`（`C52917434`）
- **`U11`**（`SN74LVC1T45DCKR`）：`VCCA` & `DIR` → `VDD_3V3_DIG`（并 **`100nF`** → `GND`）；`VCCB` → `VBUS_5V`；`GND` → `GND`；`A` → `LED_DATA`（`IO48`）；`B` → 经 **`330Ω`** → `LED01 DIN`。
- **`LED01~LED16`**：所有 `VDD` → `VBUS_5V`（灯链首端放 **`47uF ∥ 47uF`**，每颗旁放 **`100nF`** → `GND`）；所有 `GND` → `GND`；`LED01 DOUT → LED02 DIN → ... → LED16 DIN`，`LED16 DOUT → NC`。

---

## 6. `J6` `UART0` 调试口（`C3008580`）与测试点

| `J6` Pin | 网络 | 说明 |
| :---: | :--- | :--- |
| 1 | `UART0_TX` (`IO43`) | 接 `USB-TTL` 的 `RX` |
| 2 | `UART0_RX` (`IO44`) | 接 `USB-TTL` 的 `TX` |
| 3 | `GND` | 共地 |
| 4 | `VDD_3V3_DIG` | 仅作参考，USB-C 已供电时勿外接 3.3V |

- **正面圆焊盘测试点（`Ø1.0~1.2 mm`）**：`TP_5V`、`TP_3V3D`、`TP_3V3A`、`TP_GND`（×2）、`TP_SYNC`、`TP_LIDET`、`TP_HPDET`、`TP_MCLK`、`TP_BCLK`、`TP_WS`、`TP_DOUT`、`TP_DIN`、`TP_IO1`、`TP_IO37`。
