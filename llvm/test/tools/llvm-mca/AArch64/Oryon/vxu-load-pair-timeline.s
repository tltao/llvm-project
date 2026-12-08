# RUN: llvm-mca -mtriple=aarch64 -mcpu=oryon-1 -timeline -iterations=1 -resource-pressure=0 -summary-view=0 -instruction-info=0 < %s | FileCheck %s

# Both registers of an FP/SIMD pair load have 6 cycle latency.
ldp  q0, q1, [x2, #32]
fadd v2.4s, v0.4s, v0.4s
fadd v3.4s, v1.4s, v1.4s

# CHECK:      Timeline view:
# CHECK-NEXT:                     01
# CHECK-NEXT: Index     0123456789
# CHECK-EMPTY:
# CHECK-NEXT: [0,0]     DeeeeeeER ..   ldp	q0, q1, [x2, #32]
# CHECK-NEXT: [0,1]     D======eeeER   fadd	v2.4s, v0.4s, v0.4s
# CHECK-NEXT: [0,2]     D======eeeER   fadd	v3.4s, v1.4s, v1.4s
