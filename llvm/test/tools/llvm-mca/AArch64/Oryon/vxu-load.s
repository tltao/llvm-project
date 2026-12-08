# RUN: llvm-mca -mtriple=aarch64 -mcpu=oryon-1 -mattr=+fullfp16 -instruction-info -iterations=1 < %s | FileCheck %s --check-prefix=INFO

# Loads that write a VXU (FP/SIMD) register have 6 cycle latency.
# Loads that write a general purpose register have 4 cycle latency.
ldr  b0, [x1, #1]
ldr  h0, [x1, #2]
ldr  s0, [x1, #4]
ldr  d0, [x1, #8]
ldr  q0, [x1, #16]
ldr  s0, [x1, w2, uxtw]
ldr  q0, [x1, x2]
ldr  s0, #8
ldr  d0, #8
ldr  q0, #16
ldur b0, [x1, #1]
ldur h0, [x1, #2]
ldur s0, [x1, #4]
ldur d0, [x1, #8]
ldur q0, [x1, #16]
ldr  x0, [x1, x2]
ldr  w0, [x1, w2, uxtw]
ldr  w0, #8
ld1  { v0.16b }, [x1]
ld1r { v0.4s }, [x1]
ld4  { v0.4s, v1.4s, v2.4s, v3.4s }, [x1]

# INFO:      [1]    [2]    [3]    [4]    [5]    [6]    Instructions:
# INFO-NEXT:  1      6     0.25    *                   ldr	b0, [x1, #1]
# INFO-NEXT:  1      6     0.25    *                   ldr	h0, [x1, #2]
# INFO-NEXT:  1      6     0.25    *                   ldr	s0, [x1, #4]
# INFO-NEXT:  1      6     0.25    *                   ldr	d0, [x1, #8]
# INFO-NEXT:  1      6     0.25    *                   ldr	q0, [x1, #16]
# INFO-NEXT:  1      6     0.25    *                   ldr	s0, [x1, w2, uxtw]
# INFO-NEXT:  1      6     0.25    *                   ldr	q0, [x1, x2]
# INFO-NEXT:  1      6     0.25    *                   ldr	s0, #8
# INFO-NEXT:  1      6     0.25    *                   ldr	d0, #8
# INFO-NEXT:  1      6     0.25    *                   ldr	q0, #16
# INFO-NEXT:  1      6     0.25    *                   ldur	b0, [x1, #1]
# INFO-NEXT:  1      6     0.25    *                   ldur	h0, [x1, #2]
# INFO-NEXT:  1      6     0.25    *                   ldur	s0, [x1, #4]
# INFO-NEXT:  1      6     0.25    *                   ldur	d0, [x1, #8]
# INFO-NEXT:  1      6     0.25    *                   ldur	q0, [x1, #16]
# INFO-NEXT:  1      4     0.25    *                   ldr	x0, [x1, x2]
# INFO-NEXT:  1      4     0.25    *                   ldr	w0, [x1, w2, uxtw]
# INFO-NEXT:  1      4     0.25    *                   ldr	w0, #8
# INFO-NEXT:  1      6     0.25    *                   ld1	{ v0.16b }, [x1]
# INFO-NEXT:  2      6     0.25    *                   ld1r	{ v0.4s }, [x1]
# INFO-NEXT:  10     6     0.25    *                   ld4	{ v0.4s, v1.4s, v2.4s, v3.4s }, [x1]
