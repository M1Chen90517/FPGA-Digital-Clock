# FPGA Digital Clock · 六位数字钟

Cyclone IV E · Verilog · Quartus · ModelSim

下载后双击 **index.html**，点击「跨午夜」观察进位，点击「慢放扫描」查看每一位的选通与低有效段码。网页是教学模型，RTL 验证结果见下表。

```mermaid
flowchart LR
 A[50 MHz] --> B[clk_div]
 B -->|1 Hz| C[clk_count]
 C --> D[dis_ctl 十进制拆位]
 D --> E[dis_scan]
 B -->|1 kHz| E
 E --> F[六位数码管]
```

## 工程与维护

打开 test1224.qpf。基于 12 月 25 日的完整顶层，保留原模块名与 11:26:37 低有效复位值。目标 EP4CE6E22C8，时钟 PIN_23，复位 PIN_24。scan[0] 为秒个位，位选高有效，seg 从高到低为 dp g f e d c b a。换板时先核对 QSF 的 18 根信号线。

修正 dis_ctl 秒十位的 30 秒判断误读分钟信号，并扩展减法常量位宽。原始工程不受影响。

## 自检

将 ModelSim 加入 PATH，在英文路径运行 tb_script/sim.bat。检查 vlog.log 和 vsim.log。按确认的设计目标检查复位、分时进位、午夜回绕和逐位扫描。

|加速秒数|观察时间|
|---:|---|
|0|11:26:37|
|45203|00:00:00|
|86400|11:26:37|

ModelSim 10.5b 编译零错误、零警告。先测扫描分频首次翻转并预置秒分频计数器检查边界，再强制内部两路时钟加速，逐秒核对 86401 个时间点、518406 个位选与段码组合。只检查稳定后的显示值。未做板级测试、静态时序分析或跨时钟域签核。部分环境在仿真退出时会报告 FileWatch 清理错误，请结合 checks.log 的结束标志和错误行判断。
