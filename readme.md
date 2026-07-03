# UAV Tactical Mission Controller & Anti-Tamper System

A modern, hardened C++ and Lua embedded architecture demonstrating anti-reverse engineering techniques and real-time volatile data zeroization protocols for tactical Unmanned Aerial Vehicles (UAVs).

## Architecture & Project Intent

This demonstration project implements a dual-layer secure design architecture optimized for sovereign autonomous systems operating in high-threat environments:

1. **Strategic Logic Separation (C++ / Lua Framework):** Core real-time hardware abstractions, telemetry interfaces, and safety loops run natively in high-performance C++. High-level tactical scripts, specific waypoint coordinates, and mission payloads are abstracted into light, modular Lua runtime scripts.
2. **Automated Volatile Zeroization:** In the event of emergency landing, loss of signal control, or detected physical structural compromise, the native C++ controller safely terminates the runtime Virtual Machine, executes a low-level destructive overwrite (wiping sector blocks with zeros) of the physical `mission.lua` asset, and unlinks it from the file system to completely prevent field data retrieval.
3. **Binary Hardening (Anti-Reverse Engineering):** Built with aggressive optimization mapping pipelines, symbol hiding, and full layout stripping to deny decompilation insights to adversarial entities inspecting the compiled ELF/PE structural firmware.

---

## Technical Specifications & Hardening Profile

The native binary pipeline is protected using the following compiler enforcement strategies:
* **`-O3` Aggressive Inlining:** Completely reorganizes machine code execution paths and structures to blur raw logic flows inside decompilers like Ghidra or IDA Pro.
* **`-fvisibility=hidden`:** Restricts symbol export generation to protect low-level intellectual property and inner function definitions.
* **`-s` Full Binary Stripping:** Completely removes debugging symbol definitions and cross-reference function mapping tables (`No Symbols` validation target).

---

## Prerequisites & Installation

### Windows Environment (via wsl - ubunti)

1. **Install Dependencies:**
   ```bash
   sudo apt install liblua5.4-dev -y
   ```

### Linux Environment (Ubuntu 22.04 / 24.04 LTS)
1. **Install Dependencies:**
   ```bash
   sudo apt update
   sudo apt install build-essential cmake liblua5.4-dev -y
   ```

---

## Compilation Guidelines

This architecture enforces modern `CMake` cross-compilation pipeline patterns.

```bash
# 1. Clone the repository and navigate to the project directory
cd UAV_Secure_System

# 2. Initialize a separate build folder environment
mkdir build && cd build

# 3. Configure CMake with native Unix Makefiles mapping
cmake -G "Unix Makefiles" ..

# 4. Compile the secure binary node
make
```

---

## Runtime Verification & Evaluation

To validate the security tamper subsystem loop:

```bash
# Copy the mission payload target beside the production binary executable
cp ../mission.lua .

# Execute the secure node instance
./uav_secure_node
```

### Expected Output Log
```text
[SYSTEM] Initializing secure C++ UAV runtime controller...
[LUA] Calculating secure trajectory path to objective coordinates...
[SYSTEM] Executing mission payload routine...
[SECURITY ALERT] Hardware tamper detected! Executing data destruction...
[SUCCESS] Sensitive mission asset destroyed successfully.
```
*Note: Immediately following execution, the `mission.lua` text script is systematically overwritten with zero-byte padding, wiped, and deleted automatically from the active sector environment.*

