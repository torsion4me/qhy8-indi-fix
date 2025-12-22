# QHY8 Support for INDI 2.1.5+

## Firmware
- File: v2QHY8.HEX (or your specific firmware name)
- VID:PID: 1618:6001
- Source: INDI Forum user JCASTRO (2022)

## Installation
```bash
sudo cp v2QHY8.HEX /lib/firmware/qhy/QHY8.HEX
sudo udevadm control --reload-rules
```

## Features
- ✅ Exposure control
- ✅ Gain (0-63)
- ✅ Offset (0-255)
- ✅ Binning (1x1, 2x2, 4x4)
- ✅ Dual speed modes
- ❌ ROI/Subframing (full frame only)
- ❌ Exposure abort (must complete)
- ❌ Live streaming

## Usage Notes
1. Exposures cannot be aborted - they must complete
2. Only full-frame imaging supported
3. Works alongside other QHY cameras (QHY5LII, etc.)