/* First-stage passive observer. RV32I, no stack.
 * FIFO0 output: status, count, then raw x31 timestamps.
 * Fixed GPIO27; 32 transitions; polling budget is iterations, not time.
 * No GPIO writes. FIFO export may block; host must drain or stop core.
 * Untested candidate. */
.section .text
.global _start
.option norvc
_start:
    li x5, 0x08000000
    li x6, 32
    li x7, 0x800
    mv x8, x7
    li x9, 1000000
    mv x10, x21
    and x10, x10, x5
poll:
    addi x9, x9, -1
    beqz x9, timeout
    mv x11, x21
    and x11, x11, x5
    beq x11, x10, poll
    mv x12, x31
    sw x12, 0(x8)
    addi x8, x8, 4
    mv x10, x11
    addi x6, x6, -1
    bnez x6, poll
    li x13, 0x5C0E0001
    j export
timeout:
    li x13, 0x5C0E0002
export:
    mv x16, x13
    sub x14, x8, x7
    srli x14, x14, 2
    mv x16, x14
drain:
    beq x7, x8, halt
    lw x15, 0(x7)
    mv x16, x15
    addi x7, x7, 4
    j drain
halt:
    mv x20, zero
    j halt
