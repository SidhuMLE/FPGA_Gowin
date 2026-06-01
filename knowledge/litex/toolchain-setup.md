# LiteX Toolchain Setup

## Installation Location
- **LiteX venv**: `~/toolchains/litex/venv/`
- **Activate**: `source ~/toolchains/litex/venv/bin/activate`
- **All repos cloned to**: `~/toolchains/litex/` (litex, migen, litex-boards, litedram, litespi, etc.)

## Verify Installation
```bash
source ~/toolchains/litex/venv/bin/activate
python -c "import litex; import migen; import litex_boards; print('OK')"
```

## Using LiteX Commands
After activating the venv, these commands are available:
- `litex_sim` — simulate a SoC design
- `litex_json2dts` — generate device tree from SoC JSON
- `lxterm` — LiteX serial terminal (like miniterm but knows LiteX)

## Building for Tang Nano 20K
```bash
source ~/toolchains/litex/venv/bin/activate
python ~/toolchains/litex/litex-boards/litex_boards/targets/sipeed_tang_nano_20k.py \
    --build \
    --toolchain gowin \
    --sys-clk-freq 48e6
```

## Flashing to Board
OpenFPGALoader is installed (`/usr/bin/openFPGALoader`). The Tang Nano 20K is board name `tangnano20k`.

Flash to SRAM (volatile, lost on power off):
```bash
openFPGALoader -b tangnano20k build/sipeed_tang_nano_20k/gateware/sipeed_tang_nano_20k.fs
```

Flash to SPI flash (persistent across power cycles):
```bash
openFPGALoader -b tangnano20k --write-flash build/sipeed_tang_nano_20k/gateware/sipeed_tang_nano_20k.fs
```

Or pass `--flash` to the LiteX build script and it calls openFPGALoader for you.

## Synthesis Toolchain
Using the **open-source flow** (installed):
- `yosys` 0.33 — `/usr/bin/yosys`
- `nextpnr-gowin` 0.6 — `/usr/bin/nextpnr-gowin`
- Use with LiteX: `--toolchain yosys_nextpnr`

Full build command:
```bash
source ~/toolchains/litex/venv/bin/activate
python ~/toolchains/litex/litex-boards/litex_boards/targets/sipeed_tang_nano_20k.py \
    --build \
    --toolchain yosys_nextpnr \
    --sys-clk-freq 48e6
```

## Key Repos (all in ~/toolchains/litex/)
| Repo | Purpose |
|------|---------|
| `litex/` | Core framework |
| `migen/` | Python HDL (what LiteX uses) |
| `litex-boards/` | Board support (including sipeed_tang_nano_20k) |
| `litedram/` | DRAM controller |
| `litespi/` | SPI flash controller |
| `litescope/` | Logic analyzer |
| `pythondata-cpu-vexriscv/` | VexRiscv RISC-V CPU |

## Useful Paths
- Tang Nano 20K platform: `~/toolchains/litex/litex-boards/litex_boards/platforms/sipeed_tang_nano_20k.py`
- Tang Nano 20K target: `~/toolchains/litex/litex-boards/litex_boards/targets/sipeed_tang_nano_20k.py`
