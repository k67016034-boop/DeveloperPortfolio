# Workstation System Profile

- **Student Name:** Kartik Kumar
- **Roll Number:** 2601060014
- **Course:** CSE103 — CS Fundamentals & Career Pathways Lab (Section C)
- **University:** K.R. Mangalam University
- **Program:** BCA (AI & Data Science) — Batch 2026–27
- **Captured On:** December 4, 2026

> **Environment Note:** These specifications were gathered directly on my Unix/macOS (Darwin ARM64) workstation. The corresponding Linux terminal command equivalents (`lscpu`, `free -h`, `lsblk`, `uname -a`) are listed below for reference during Ubuntu/Linux lab evaluation.

---

## Hardware & Operating System Specifications

| Component | Specification |
| :--- | :--- |
| **Machine Model** | Apple MacBook Air (`Mac17,3`) |
| **CPU Model Name** | Apple M5 (ARM64 / Apple Silicon) |
| **CPU Cores** | 10 cores total (4 Super performance cores + 6 Efficiency cores; 10 logical CPUs) |
| **Total RAM** | 16.00 GiB (16 GB Unified Memory, `17,179,869,184` bytes) |
| **Available RAM** | 5.70 GiB available (`10.30 GiB` active/wired/compressed in use; `4.49 GiB` file-backed cache) |
| **Primary Storage Size** | 494.3 GB (`460 GiB` APFS container; `303 GiB` available on `/`) |
| **Primary Storage Type** | SSD — Apple Fabric NVMe Solid-State Drive |
| **Operating System** | macOS 27.2.1 (Build `26B131`) |
| **Kernel Version** | Darwin 27.2.0 (`RELEASE_ARM64_T8142`, `arm64`) |

### Commands Used (Linux & macOS Equivalents)

| Information | Linux Command | macOS / Darwin Equivalent Used |
| :--- | :--- | :--- |
| CPU model & cores | `lscpu` (or `/proc/cpuinfo`) | `sysctl -n machdep.cpu.brand_string hw.ncpu` / `system_profiler SPHardwareDataType` |
| Memory (RAM) | `free -h` | `sysctl -n hw.memsize` & `vm_stat` |
| Storage size & type | `lsblk` & `df -h` | `diskutil info /` & `df -h` |
| OS & kernel version | `uname -a` (and `/etc/os-release`) | `uname -a` & `sw_vers` |

Saved terminal outputs for `ls -la ~`, `ps aux | head -10`, `df -h`, and `free -h` (with macOS `vm_stat` equivalent) are stored in [`commands_output.txt`](./commands_output.txt).

---

## Binary Number Representation

### 1. Decimal to Binary Conversion: `75₁₀` → Binary

Using the **repeated division by 2** method (record each remainder, then read remainders from **bottom to top**):

| Step | Division | Quotient | Remainder (Bit) | Bit Position |
| :---: | :---: | :---: | :---: | :---: |
| 1 | `75 ÷ 2` | `37` | **1** | `2⁰` (LSB) |
| 2 | `37 ÷ 2` | `18` | **1** | `2¹` |
| 3 | `18 ÷ 2` | `9` | **0** | `2²` |
| 4 | `9 ÷ 2` | `4` | **1** | `2³` |
| 5 | `4 ÷ 2` | `2` | **0** | `2⁴` |
| 6 | `2 ÷ 2` | `1` | **0** | `2⁵` |
| 7 | `1 ÷ 2` | `0` | **1** | `2⁶` (MSB) |

Reading the remainders from bottom (MSB) to top (LSB):

- **7-bit binary:** `75₁₀ = 1001011₂`
- **8-bit (1-byte) padded:** `01001011₂`

**Verification:** `64 + 0 + 0 + 8 + 0 + 2 + 1 = 75` ✓

---

### 2. Binary to Decimal Conversion: `110101₂` → Decimal

Using the **positional weight method** (multiply each bit by `2ⁿ`, where `n` is the zero-based index from right to left):

| Binary Digit (Bit) | Power of 2 | Positional Weight | Calculation | Value |
| :---: | :---: | :---: | :---: | :---: |
| `1` | `2⁵` | `32` | `1 × 32` | `32` |
| `1` | `2⁴` | `16` | `1 × 16` | `16` |
| `0` | `2³` | `8` | `0 × 8` | `0` |
| `1` | `2²` | `4` | `1 × 4` | `4` |
| `0` | `2¹` | `2` | `0 × 2` | `0` |
| `1` | `2⁰` | `1` | `1 × 1` | `1` |

Summing the weighted values:

```text
32 + 16 + 0 + 4 + 0 + 1 = 53
```

- **Result:** `110101₂ = 53₁₀` ✓

---

### 3. Why Do Computers Use Binary Internally?

Computers use binary internally because electronic circuits and transistors can reliably represent and switch between two distinct physical states—low voltage (`0`, OFF) and high voltage (`1`, ON)—making hardware logic simpler, faster, and far more resistant to electrical noise than multi-level voltage systems.
