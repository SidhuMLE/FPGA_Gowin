# Tang Nano 20K Hardware Reference

## FPGA Chip
- **Part**: Gowin GW2AR-LV18QN88C8/I7
- **Device name**: GW2AR-18C
- **LUTs**: ~20,000 (actually 20736 4-input LUTs)
- **Flip-flops**: ~15,552
- **Block RAM**: 828 Kbits
- **DSPs**: 48
- **Package**: QFN88

## Peripherals (on-board)
| Peripheral | Pins | Notes |
|-----------|------|-------|
| 27 MHz clock | 4 | `clk27` |
| 6x LEDs (active-low) | 15–20 | `led_n[0:5]` |
| WS2812 RGB LED | 79 | `rgb_led`, addressable |
| Button 0 | 88 | `btn[0]` |
| Button 1 | 87 | `btn[1]` |
| HDMI (diff pairs) | 33–40 | True LVDS, clk+data |
| SDRAM (in SIP) | special | SDR, 32-bit, embedded |
| SPI Flash | 59–62 | XT25F64B, 64Mbit |
| SD Card | 81–85 | SPI or SDIO mode |
| Serial RX/TX | 70, 69 | LVCMOS33 |
| GPIO headers J5, J6 | various | expansion pins |

## IO Standard
Most pins: `LVCMOS33` (3.3V)
HDMI HDP/CEC: `LVCMOS18` (1.8V)

## LiteX Platform File
`~/toolchains/litex/litex-boards/litex_boards/platforms/sipeed_tang_nano_20k.py`

## LiteX Target File
`~/toolchains/litex/litex-boards/litex_boards/targets/sipeed_tang_nano_20k.py`

## Programmer
- **Tool**: OpenFPGALoader
- **Cable**: ft2232 (built into the board via USB)
- **Command**: `openFPGALoader -b tangnano20k <bitstream.fs>`

## Default Build Config (LiteX BaseSoC)
- System clock: 48 MHz (PLL from 27 MHz)
- LED chaser enabled by default
- Buttons enabled by default
- SDRAM enabled unless `--integrated-main-ram-size` is set
- CPU: VexRiscv (default) or configurable
