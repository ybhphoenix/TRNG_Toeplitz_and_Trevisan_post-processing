The core parts of the Toeplitz extractor and the Trevisan extractor are open.

#Toeplitz extractor
1. parameter N: input length; M: output length; T: rows of sub-matrix; K: columns of sub-matrix
2. The seed module uses LFSRs to simulate the update of the random seed. As described in the paper, the random seed can be kept constant over many rounds of post-processing. Every two consistent $m\times k$ sub-matrices have only one subblock of size $t\times k$ that is not the same due to the property of the Toeplitz matrix. Therefore, we only simulate the generation of this subblock of size $t\times k$ in the seed module.
3. The fifo module takes out the first $m$ bits of the input and transmits them to the sum module. The remaining $n-m$ bits are output to the fft module in chunks of $k$ bits per cycle. 
4. The butterfly module and fft32 module achieve the FFT with input length of $t+k=128$.
5. The fft module performs the FFT of the input sub-matrix and input sub-vector and multiplies the transform results.
6. The ifft module performs the IFFT of the multiplication results.
7. The sum module accumulates all the intermediate results to get the final output.

#Trevisan extractor
1. parameter N: input length; M: output length; L: seed length of single-bit extractor; K: seed length of Trevisan extractor
2. The seed module is similar to that used in the Toeplitz extractor.
3. The weak_design module divides the random seed into segments for two extraction processes in each single-bit extractor.
4. The extract module inputs each segment of the seed to a corresponding single-bit extractor and connects the outputs of each single-bit extractor in series.
5. The datasel module implements the selection from the input that corresponds to the first extraction process of the single-bit extractor.
6. The dot module performs the circular shift inner product between the selected sequence and the second section seed. 
