# System Profile

> Collected with `lscpu`, `free -h`, `lsblk`, `uname -a`.
> Run `./Linux/generate_profile.sh` on your own workstation to fill the table below with your real values.

## Hardware & OS Specifications

| Component | Specification |
|-----------|---------------|
| CPU Model Name | <!--CPU_MODEL-->  |
| CPU Cores | <!--CPU_CORES-->  |
| Total RAM | <!--RAM_TOTAL-->  |
| Available RAM | <!--RAM_AVAIL-->  |
| Primary Storage | <!--DISK_SIZE_TYPE-->  |
| Operating System | <!--OS_NAME-->  |
| Kernel Version | <!--KERNEL-->  |

## Binary Number Representation

### 1. Decimal 75 → Binary (repeated division by 2)

| Step | Division | Quotient | Remainder |
|------|----------|----------|-----------|
| 1 | 75 ÷ 2 | 37 | 1 |
| 2 | 37 ÷ 2 | 18 | 1 |
| 3 | 18 ÷ 2 | 9 | 0 |
| 4 | 9 ÷ 2 | 4 | 1 |
| 5 | 4 ÷ 2 | 2 | 0 |
| 6 | 2 ÷ 2 | 1 | 0 |
| 7 | 1 ÷ 2 | 0 | 1 |

Reading the remainders from bottom to top: **75 (decimal) = 1001011 (binary)**

Check: 64 + 8 + 2 + 1 = 75 ✔

### 2. Binary 110101 → Decimal (positional weight method)

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
|-----|---|---|---|---|---|---|
| Position weight | 2⁵ = 32 | 2⁴ = 16 | 2³ = 8 | 2² = 4 | 2¹ = 2 | 2⁰ = 1 |
| Bit × weight | 32 | 16 | 0 | 4 | 0 | 1 |

Sum = 32 + 16 + 0 + 4 + 0 + 1 = **53**, so **110101 (binary) = 53 (decimal)**

### 3. Why computers use binary

Computers use binary because their transistors have two reliable states, on and off, which map directly to 1 and 0 and make hardware simple, fast and resistant to noise.
