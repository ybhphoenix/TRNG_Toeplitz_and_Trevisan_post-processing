The core parts of the Toeplitz extractor and the Trevisan extractor are open.

Toeplitz extractor

All modules are described as follows:
1. parameter N=2304: input length; M=1728: output length; T=64: rows of sub-matrix; K=64: columns of sub-matrix. The Toeplitz module is the top module.
2. The seed module uses LFSRs to simulate the update of the random seed. As described in the paper, the random seed can be kept constant over $2^{50}$ rounds of post-processing. Every two consistent $m\times k$ sub-matrices have only one subblock of size $t\times k$ that is not the same due to the property of the Toeplitz matrix. Therefore, we only simulate the generation of this subblock of size $t\times k$ in the seed module.
3. The fifo module takes out the first $m$ bits of the input and transmits them to the sum module. The remaining $n-m$ bits are output to the fft module in chunks of $k$ bits per cycle. 
4. The butterfly module and fft128 module achieve the FFT with input length of $t+k=128$.
5. The fft module performs the FFT of the input sub-matrix and input sub-vector and multiplies the transform results.
6. The ifft module performs the IFFT of the multiplication results.
7. The sum module accumulates all the intermediate results to get the final output.
8. The XORchain module performs the reduction XOR operation of all bits in input vector.
9. The And module performs bitwise AND operation on two inputs. 
10. The Assign module assigns the input vector to the output vector when enabled.

The main interfaces of my design is clock signal, reset signal, input signal(raw random numbers, which is fixed in simulation architecture), output signal(internal random numbers). We should point out that the open source portion of the code contains only the core functionality of the entropy extractor and not the overall simulation architecture. The PRESENT module used to simulating the generation of the raw random numbers and uart module used to transforming the internal random numbers are excluded is excluded from the open RTL source code. 


Trevisan extractor

All modules are described as follows:
1. parameter N: input length; M: output length; L: seed length of single-bit extractor; K: seed length of Trevisan extractor. The Trevisan module is the top module.
2. The seed module uses LFSRs to simulate the update of the random seed. As described in the paper, the random seed can be kept constant over $2^{50}$ rounds of post-processing.
3. The weak_design module divides the random seed into segments for two extraction processes in each single-bit extractor.
4. The extract module inputs each segment of the seed to a corresponding single-bit extractor and connects the outputs of each single-bit extractor in series.
5. The datasel module implements the selection from the input that corresponds to the first extraction process of the single-bit extractor.
6. The dot module performs the circular shift inner product between the selected sequence and the second section seed. 
7. The XORchain module performs the reduction XOR operation of all bits in input vector.
8. The Assign module assigns the input vector to the output vector when enabled.

The main interfaces of my design is clock signal, reset signal, input signal(raw random numbers, which is fixed in simulation architecture), output signal(internal random numbers). We should point out that the open source portion of the code contains only the core functionality of the entropy extractor and not the overall simulation architecture. The PRESENT module used to simulating the generation of the raw random numbers and uart module used to transforming the internal random numbers are excluded is excluded from the open RTL source code. 
