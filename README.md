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

The SystemVerilog source code is located in the [`Toeplitz/src/`](Toeplitz/src/) directory. This implementation uses a modified Toeplitz matrix and a 127-point finite-field transform over $\mathrm{GF}(2^7)$. 
**Modules:**

1. [`Toeplitz.sv`](Toeplitz/src/Toeplitz.sv) controls frame transfers and seed updates, accumulates the spectral products, and assembles the output.
2. [`gf_forward.sv`](Toeplitz/src/gf_forward.sv) transforms one zero-padded 64-bit input block per cycle.
3. [`gf_seed_serial.sv`](Toeplitz/src/gf_seed_serial.sv) computes the spectrum of one 127-bit seed window, one bit per cycle.
4. [`gf_mul7.sv`](Toeplitz/src/gf_mul7.sv) multiplies two field elements modulo $z^7+z+1$ to populate the lookup tables.
5. [`gf_table.sv`](Toeplitz/src/gf_table.sv) stores seven-bit partial products.
6. [`gf_inverse.sv`](Toeplitz/src/gf_inverse.sv) recovers the 64 valid output bits from one accumulated spectrum.

**The structure of RTL source code is shown as follows:**

![Toeplitz extractor with a seed loader, 27 parallel lookup lanes, frequency-domain accumulation, three inverse transforms and a bypass path](Figure/toeplitz-architecture.png)

**All modules are described as follows:**

1. The input length is $N=2304$ bits, the output length is $M=1728$ bits, and the seed length is 2,303 bits. The Toeplitz module is the top module.
2. The gf_forward module performs a 127-point finite-field transform on each of the nine zero-padded 64-bit blocks from the upper 576 input bits.
3. The gf_seed_serial module computes the spectrum of each of the 35 overlapping 127-bit seed windows, one bit per cycle.
4. The gf_mul7 module uses the seed spectrum to precompute partial products in $\mathrm{GF}(2^7)$ during each seed update.
5. The gf_table module stores the partial products. Each of the 27 parallel lanes combines two table outputs with XOR for each field multiplication.
6. The gf_inverse module recovers 64 bits from an accumulated spectrum. Three instances operate in parallel. The top module combines the assembled result with the lower 1,728 input bits using XOR.

**Note:** The release only contains the core functionality of the Toeplitz extractor and its implementation flow. 

#### ⚙️ Implementation Flow

1. Open a Vivado 2018.3 command shell at the repository root. Run the following commands.

   ```sh
   cd Toeplitz
   vivado -mode batch -source Toeplitz.tcl
   ```

2. [`Toeplitz.tcl`](Toeplitz/Toeplitz.tcl) reads the six source files and [`xdc/Toeplitz.xdc`](Toeplitz/xdc/Toeplitz.xdc). It synthesizes the `Toeplitz` core out of context for `xc7a100tcsg324-1`, places and routes the design, and runs physical optimization if setup timing fails. 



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

1. Open a Vivado 2018.3 command shell at the repository root. Run the following commands.

   ```sh
   cd Trevisan
   vivado -mode batch -source Trevisan.tcl
   ```

2. The script resolves `src/` and `xdc/Trevisan.xdc` relative to the working directory. It creates `Trevisan/Trevisan.xpr` under that directory and configures `synth_1` and `impl_1`. 
3. Open the generated project in Vivado. Select **Run Synthesis**, then **Run Implementation**. After routing, select **Open Implemented Design** to inspect timing, utilization, and power.


## 📩 Contact

Please contact Yifan Dang ([dangyf24@mails.tsinghua.edu.cn](mailto:mazh24@mails.tsinghua.edu.cn)) for:

- Technical questions about the paper
- Bug reports 
- Potential research extensions

## 📄 License

Copyright (c) 2025, Yifan Dang, Leibo Liu. All rights reserved.

Please see the `LICENSE.md` file for further license instructions.
