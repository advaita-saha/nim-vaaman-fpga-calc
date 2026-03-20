# calc-nim

A Nim implementation of the FPGA calculator example, using [nim-rah](https://github.com/advaita-saha/nim-rah) for FPGA-CPU communication via the RAH protocol.

This is a direct port of `calc.py` (which uses [pyrah](https://github.com/vicharak-in/pyrah)).

## Warning

> **This project only compiles and runs on a [Vaaman board](https://vicharak.in/vaaman) from [Vicharak](https://vicharak.in).** It requires `librah` and the RAH kernel driver, which are only available on Vaaman's platform.

## Features

- Addition, shift, and multiplication operations on the FPGA
- Interactive menu for selecting operations
- Supports running individual operations or all at once

## Building

```sh
git clone --recurse-submodules <repo-url>
cd calc-nim
nimble build
```

If you already cloned without `--recurse-submodules`:
```sh
git submodule update --init
```

## Usage

```sh
./calc
```

You will be prompted to select an operation and provide two integer inputs. The data is sent to the FPGA, which performs the computation and returns the result.

## License

MIT
