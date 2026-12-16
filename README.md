# Entropy Extractor Based High-Throughput Post-Processing for True Random Number Generators

Repository for the paper: [**Entropy extractor based high-throughput post-processings for True Random Number Generators**](https://github.com/ybhphoenix/TRNG_Toeplitz_and_Trevisan_post-processing), published in [TCHES 2025 Issue 4](https://ches.iacr.org/2025/acceptedpapers.php).

## 🔍 Paper Abstract

In cryptographic systems, true random number generation is essential, as a compromised TRNG could lead to a security catastrophe. The raw random numbers are discrete values that are derived at discrete points in time from a noise source of a TRNG. These values often exhibit statistical defects that require post-processing, also called conditioner, to improve uniformity. The two main types of post-processing are algorithmic post-processing and cryptographic post-processing, both of which have pros and cons in theories and applications. However, another type of post-processing existing between these two types, named entropy extractor, has often been overlooked by the applied cryptographic community. Therefore, we implement two information-theoretically provable entropy extractors: Toeplitz extractor and Trevisan extractor catering to various performance requirements and applications of high-throughput TRNG post-processing. This paper proposes a combination of matrix chunking and FFT acceleration to boost the performance of the Toeplitz extractor, along with a modified Toeplitz matrix design to decrease the hardware consumption. In addition, we introduce a lightweight single-bit extractor to implement an efficient Trevisan extractor. Both algorithms are devised and verified through FPGA hardware simulations. The enhanced Toeplitz extractor achieves a throughput of 42 Gbps, while the Trevisan extractor attains 1.82 Gbps, representing an 84% and 73% improvement in throughput-to-area ratio over the previous best-performing design for each extractor. The standard statistical test suites, such as NIST SP800-22, NIST SP800-90B, and AIS-31, are adopted to evaluate the effectiveness of the proposed post-processing techniques. Naturally, this approach can only serve as a supplementary measure, as modern standards, such as AIS-31, necessitate formal analysis and stochastic models to account for randomness.

## 👨‍💻 Authors & Affiliations

- **Yifan Dang** - [BNRist](https://www.bnrist.tsinghua.edu.cn/bnristen/About1/Introduction.htm), [SIC](https://www.sic.tsinghua.edu.cn/en/About/Introduction.htm), Tsinghua University, Beijing, China
- **Milos Grujic** - KU Leuven, Belgium
- **Bohan Yang** - [BNRist](https://www.bnrist.tsinghua.edu.cn/bnristen/About1/Introduction.htm), [SIC](https://www.sic.tsinghua.edu.cn/en/About/Introduction.htm), Tsinghua University, Beijing, China
- **Wenping Zhu** - [BNRist](https://www.bnrist.tsinghua.edu.cn/bnristen/About1/Introduction.htm), [SIC](https://www.sic.tsinghua.edu.cn/en/About/Introduction.htm), Tsinghua University, Beijing, China
- **Hanning Wang** - [BNRist](https://www.bnrist.tsinghua.edu.cn/bnristen/About1/Introduction.htm), [SIC](https://www.sic.tsinghua.edu.cn/en/About/Introduction.htm), Tsinghua University, Beijing, China
- **Min Zhu** - [MUCSE](https://mucse.com/en/about/about.aspx), Wuxi, China
- **Ingrid Verbauwhede** - KU Leuven, Belgium
- **Leibo Liu** - [BNRist](https://www.bnrist.tsinghua.edu.cn/bnristen/About1/Introduction.htm), [SIC](https://www.sic.tsinghua.edu.cn/en/About/Introduction.htm), Tsinghua University, Beijing, China

## 📂 Repository Structure

```
.
├── Toeplitz/
│   ├── src/            # RTL source code
│   ├── Toeplitz.tcl    # Tcl file
│   └── xdc/            # Constraint file
│
├── Trevisan/
│   ├── src/            # RTL source code
│   ├── Trevisan.tcl    # Tcl file
│   └── xdc/            # Constraint file
│
├── LICENSE.md          # License file
└── Readme.md           # Project documentation
```

## 🚀 Code Execution

Both projects are designed for FPGAs using the following development environment:

- 💻 **System**：Windows 11

- **💻 Software:** Xilinx Vivado 2018.3 
- **🛠️ Hardware Platform:** Digilent Nexys A7-100T

### Installation Guide

##### Vivado 2018.3 installation

- Visit the official website(https://www.xilinx.com/support/download.html) to obtain the installation package:

  <img src="Figure/image-93-1024x587.png" alt="img" style="zoom:67%;" />

- Click Vivado Archive

<img src="Figure/image-94.png" alt="img" style="zoom: 50%;" />

- Click 2018.3 version

<img src="Figure/image-95-1024x791.png" alt="img" style="zoom:50%;" />

- Choose Vivado HLx 2018.3: All OS installer Single-File Download

<img src="Figure/image-96.png" alt="img" style="zoom:50%;" />

- You may need to log in to your AMD account

- Unzip the installation package
- Open the xsetup installation wizard

<img src="Figure/image-20250821171338196.png" alt="image-20250821171338196" style="zoom:50%;" />

- Click "Next"

<img src="Figure/image-106-1024x652.png" alt="img" style="zoom:50%;" />

- Check the box to agree to the agreement and click "Next"

<img src="Figure/image-107-1024x627.png" alt="img" style="zoom: 50%;" />

- Choose Vivado HL System Edition

<img src="Figure/image-108-1024x631.png" alt="img" style="zoom:50%;" />

- Choose based on the actual chip model used, but Artix-7 must be selected

  <img src="Figure/image-109-1024x712.png" alt="img" style="zoom:50%;" />

- Select installation path

  <img src="Figure/image-111-1024x546.png" alt="img" style="zoom:50%;" />

- Click "Yes"

  <img src="Figure/image-112.png" alt="img" style="zoom:67%;" />

- Confirm installation information and click "Install"

  <img src="Figure/image-113-1024x700.png" alt="img" style="zoom:50%;" />

- Waiting...

  <img src="Figure/image-114-1024x705.png" alt="img" style="zoom:50%;" />

- Choose "30 Day Trial"

  <img src="Figure/image-119-1024x429.png" alt="img" style="zoom:50%;" />

- Then exit the license manager and wait

  <img src="Figure/image-121-1024x472.png" alt="img" style="zoom:67%;" />

- Then install the winpcap

  <img src="Figure/image-122.png" alt="img" style="zoom: 50%;" />

  <img src="Figure/image-123.png" alt="img" style="zoom:50%;" />

  <img src="Figure/image-124.png" alt="img" style="zoom:50%;" />

  <img src="Figure/image-125.png" alt="img" style="zoom:50%;" />

- If you choose the Vivado HL System Edition version, a MATLAB import wizard will pop up (if you don't have MATLAB installed, just click OK or exit)

- Complete!

##### Installing the board files

There is a little bit of setup needed to get started. This comes in the form of "board files" containing parameters for a particular type of FPGA development board. Digilent provides [board files](https://github.com/Digilent/vivado-boards/archive/master.zip?_ga=2.219089753.1722140106.1606219307-803595090.1598879855) in a github repository.

Locate the directory where you installed Vivado and check for this subdirectory `<Vivado_dir>/<version>/data/boards/board_files`. If you already have a `nexys-a7-100t` sub folder located there, you do not need to do anything. But if not you should grab the board files from Digilent github, unzip the archive and locate `nexys-a7-100t` directory. This directory will be under a subdirectory called `new/board_files`.

### Toeplitz Extractor

#### 📜 RTL Source Code

The SystemVerilog source code is located in the [`Toeplitz/src/`](Toeplitz/src/) directory. This implementation uses a modified Toeplitz matrix and a 127-point finite-field transform over $\mathrm{GF}(2^7)$. It accepts a 2,304-bit frame and produces 1,728 bits every nine clock cycles during continuous operation.

**Modules:**

1. [`Toeplitz.sv`](Toeplitz/src/Toeplitz.sv) controls frame transfers and seed updates, accumulates the spectral products, and assembles the output.
2. [`gf_forward.sv`](Toeplitz/src/gf_forward.sv) transforms one zero-padded 64-bit input block per cycle.
3. [`gf_seed_serial.sv`](Toeplitz/src/gf_seed_serial.sv) computes the spectrum of one 127-bit seed window, one bit per cycle.
4. [`gf_mul7.sv`](Toeplitz/src/gf_mul7.sv) multiplies two field elements modulo $z^7+z+1$ to populate the lookup tables.
5. [`gf_table.sv`](Toeplitz/src/gf_table.sv) stores seven-bit partial products in a Xilinx `RAM32M` primitive.
6. [`gf_inverse.sv`](Toeplitz/src/gf_inverse.sv) recovers the 64 valid output bits from one accumulated spectrum.

**The structure of RTL source code is shown as follows:**

![Toeplitz extractor with a seed loader, 27 parallel lookup lanes, frequency-domain accumulation, three inverse transforms and a bypass path](Figure/toeplitz-architecture.png)

**All modules are described as follows:**

1. After a synchronous reset (`rst`), supply the 2,303-bit seed through `seed_data` in 36 words, least significant word first. Only the low 63 bits of the final word are used. Hold `seed_valid` and each word until `seed_ready` is high at a rising edge. Deassert `seed_valid` after the last transfer.
2. The loader forms 35 overlapping windows at 64-bit intervals. For each window, `gf_seed_serial` computes one binary DC term and 18 field elements. The `gf_mul7` instances generate lookup tables for the low four bits and high three bits of each field operand.
3. The core accepts `in_data` on a rising edge when `in_valid` and `in_ready` are both high. The low 1,728 bits bypass the transforms. The upper 576 bits enter `gf_forward` in nine 64-bit blocks, starting with the least significant block.
4. Each of the 27 lanes combines two `gf_table` outputs with XOR for each field product. The top module accumulates the contributions of all nine blocks in the frequency domain. The finite-field operations preserve the exact binary matrix product.
5. Three `gf_inverse` instances recover 192 bits per cycle. The top module assembles nine groups and XORs the result with the bypass data. For a frame accepted at edge $T$, the core asserts `out_valid` and presents `out_data` just after edge $T+23$. The receiver must accept every valid output.
6. To change the seed, assert `seed_valid` with the first word. The core stops accepting frames and drains the pipeline before accepting that word. Repeat the transfer sequence in step 1. The `seed_applied` pulse marks the first cycle in which the core can accept a frame with the new seed.

**Note:** The release contains the extractor core and its implementation flow. The application supplies the seed, input frames, and board-level interfaces.


#### ⚙️ Implementation Flow

1. Open a Vivado 2018.3 command shell at the repository root. Run the following commands.

   ```sh
   cd Toeplitz
   vivado -mode batch -source Toeplitz.tcl
   ```

2. [`Toeplitz.tcl`](Toeplitz/Toeplitz.tcl) reads the six source files and [`xdc/Toeplitz.xdc`](Toeplitz/xdc/Toeplitz.xdc). It synthesizes the `Toeplitz` core out of context for `xc7a100tcsg324-1`, places and routes the design, and runs physical optimization if setup timing fails. The target period is 4.545 ns. The script saves `build/routed.dcp` at this period.
3. Check `build/summary.txt` for the timing verdict at the target period and at the estimated setup limit. See `utilization.rpt` and `route_status.rpt` in the same directory for resource use and routing status. The script writes `timing.rpt` and `power.rpt` at the target period, then `timing_limit.rpt` and `power_limit.rpt` at the trial period. Both power reports use Vivado's default switching activity.
4. For a passing clock period $P$ in ns, the continuous output rate is $1728/(9P) = 192/P$ Gbit/s. A Vivado 2018.3 reference build used 5,969 slices, 15,410 LUTs and 19,132 flip-flops. At 4.431 ns (225.683 MHz), it met timing with zero setup margin. This gives 43.331 Gbit/s at an estimated 1.148 W for the standalone core. To generate a board bitstream, integrate the core into a top-level design with the appropriate I/O constraints.


### Trevisan Extractor

#### 📜 RTL Source Code

The SystemVerilog source code is located in the `Trevisan/src/` directory.

**Modules:**

1. `Trevisan.sv`: The top module with parameters N (input length), M (output length), L (seed length of single-bit extractor), and K (seed length of Trevisan extractor).
2. `seed.sv`: Uses LFSRs to simulate random seed updates.
3. `weak_design.sv`: Divides the random seed into segments for the extraction process.
4. `extract.sv`: Connects the single-bit extractors in series.
5. `datasel.sv`: Selects the appropriate input sequence for the first extraction process.
6. `dot.sv`: Performs the circular shift inner product.
7. `XORchain.sv`: Performs a reduction XOR operation.
8. `Assign.sv`: Assigns the input vector to the output vector when enabled.

**The structure of RTL source code is shown as follows:**

<img src="Figure/image-20250714212845021.png" alt="image-20250714212111641" style="zoom:67%;" />

**All modules are described as follows:**

1. parameter N: input length; M: output length; L: seed length of single-bit extractor; K: seed length of Trevisan extractor. The Trevisan module is the top module.
2. The seed module uses LFSRs to simulate the update of the random seed. As described in the paper, the random seed can be kept constant over $2^{50}$ rounds of post-processing.
3. The weak_design module divides the random seed into segments for two extraction processes in each single-bit extractor.
4. The extract module inputs each segment of the seed to a corresponding single-bit extractor and connects the outputs of each single-bit extractor in series.
5. The datasel module implements the selection from the input that corresponds to the first extraction process of the single-bit extractor.
6. The dot module performs the circular shift inner product between the selected sequence and the second section seed. 
7. The XORchain module performs the reduction XOR operation of all bits in input vector.
8. The Assign module assigns the input vector to the output vector when enabled.

**Note:** Similar to the Toeplitz extractor, this code contains only the core functionality.


#### ⚙️ Implementation Flow

1. Install the Nexys A7-100T board files described above. [`Trevisan.tcl`](Trevisan/Trevisan.tcl) selects `digilentinc.com:nexys-a7-100t:part0:1.3`. Open a Vivado 2018.3 command shell at the repository root and run the following commands.

   ```sh
   cd Trevisan
   vivado -mode batch -source Trevisan.tcl
   ```

2. The script resolves `src/` and `xdc/Trevisan.xdc` relative to the working directory. It creates `Trevisan/Trevisan.xpr` under that directory and configures `synth_1` and `impl_1`. It leaves both runs ready to start. To create another project in the same directory, append `-tclargs --project_name Trevisan_2` to the command.
3. Open the generated project in Vivado. Select **Run Synthesis**, then **Run Implementation**. After routing, select **Open Implemented Design** to inspect timing, utilization, and power.


## 📩 Contact

Please contact Yifan Dang ([dangyf24@mails.tsinghua.edu.cn](mailto:mazh24@mails.tsinghua.edu.cn)) for:

- Technical questions about the paper
- Bug reports 
- Potential research extensions

## 📄 License

Copyright (c) 2025, Yifan Dang, Leibo Liu. All rights reserved.

Please see the `LICENSE.md` file for further license instructions.
