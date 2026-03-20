# calc-nim
# Copyright (c) 2026 Advaita Saha
# Licensed and distributed under the
#   MIT license (license terms in the root directory or at https://opensource.org/licenses/MIT).
# This file may not be copied, modified, or distributed except according to those terms.

# Package

packageName   = "calcnim"
version       = "0.1.0"
author        = "advaita-saha"
description   = "Nim port of calc.py using nim-rah for FPGA <-> CPU communication"
license       = "MIT"
bin           = @["calc"]


# Dependencies

requires "nim >= 2.2.4"
