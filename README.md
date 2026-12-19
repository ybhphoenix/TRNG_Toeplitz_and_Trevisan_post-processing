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

##### Installing the board files (optional)

Both scripts target the FPGA part directly. You can skip this step unless you plan to use the Nexys A7-100T board preset in a separate project. Digilent provides [board files](https://github.com/Digilent/vivado-boards/archive/master.zip?_ga=2.219089753.1722140106.1606219307-803595090.1598879855) in a github repository.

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

![Toeplitz extractor with a seed loader, 27 parallel lookup lanes, frequency-domain accumulation, three inverse transforms and a bypass path](Figure/image-20250714212111641.png)

**All modules are described as follows:**

1. The input length is $N=2304$ bits, the output length is $M=1728$ bits, and the seed length is 2,303 bits. The Toeplitz module is the top module.
2. The gf_forward module performs a 127-point finite-field transform on each of the nine 64-bit blocks from the upper 576 input bits.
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

2. [`Toeplitz.tcl`](Toeplitz/Toeplitz.tcl) reads the six SystemVerilog source files and [`xdc/Toeplitz.xdc`](Toeplitz/xdc/Toeplitz.xdc). It synthesizes, places, and routes the `Toeplitz` design for `xc7a100tcsg324-1`.



### Trevisan Extractor

#### 📜 RTL Source Code

The SystemVerilog source code is in [`Trevisan/src/`](Trevisan/src/). The core accepts external data and a complete seed on the same clock edge.

**Modules:**

1. [`Trevisan.sv`](Trevisan/src/Trevisan.sv) divides the seed into overlapping segments and collects one output bit from each of eight parallel lanes.
2. [`datasel.sv`](Trevisan/src/datasel.sv) selects a circular window of input bits in stages.
3. [`dot.sv`](Trevisan/src/dot.sv) computes the binary inner product for one lane.

**The structure of RTL source code is shown as follows:**

<img src="Figure/image-20250714212845021.png" alt="Trevisan core with external data and seed inputs and eight parallel datasel and dot lanes" width="720" />

**All modules are described as follows:**

1. The top module `Trevisan` samples `datain` ($N=512$ bits) and `total_seed` ($T=d=953$ bits) on each rising edge of `clk` when `reset` is low. The seed can stay constant or change with each input word.
2. Each lane uses $t=120$ seed bits. Adjacent segments share $W=1$ bit, so lane $i$ starts at bit $119i$ for $0\leq i<8$. The low $L=111$ bits form the mask. The high nine bits give the start index. The total seed length is $d=Mt-(M-1)W=953$ bits.
3. The `datasel` module uses the upper eight index bits to select a 112-bit `window` in four stages. Selection wraps from bit 511 to bit 0. The module passes the low index bit to `dot` as `odd`.
4. The `dot` module uses `odd` to select the lower or upper 111 bits of `window`. It rotates the mask left by one bit and computes the binary inner product. This gives the same result as rotating the selected word right by one bit before the inner product.
5. For a pair sampled at edge $k$, lane $i$ supplies `dataout[i]` just after edge $k+7$. The core then produces $M=8$ bits per cycle.

**Note:** A high `reset` on a rising edge clears `dataout` and discards all pending results. The output stays at zero until the first new result arrives. The core has no flow-control signals.

#### ⚙️ Implementation Flow

1. Open a Vivado 2018.3 command shell at the repository root. Run the following commands.

   ```sh
   cd Trevisan
   vivado -mode batch -source Trevisan.tcl
   ```

2. [`Trevisan.tcl`](Trevisan/Trevisan.tcl) reads the three SystemVerilog source files and [`xdc/Trevisan.xdc`](Trevisan/xdc/Trevisan.xdc). It synthesizes, places, and routes the `Trevisan` core out of context for `xc7a100tcsg324-1` with a 4.300 ns clock. The parent design supplies the clock buffer and the physical I/O connections.


## 📩 Contact

Please contact Yifan Dang ([dangyf24@mails.tsinghua.edu.cn](mailto:mazh24@mails.tsinghua.edu.cn)) for:

- Technical questions about the paper
- Bug reports 
- Potential research extensions

## 📄 License

Copyright (c) 2025, Yifan Dang, Leibo Liu. All rights reserved.

Please see the `LICENSE.md` file for further license instructions.
