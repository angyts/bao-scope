/* Untested RV32I candidate. GPIO27 BCLK, GPIO26 WS, GPIO24 DIN.
 * FIFO0: status, count, then count pairs (raw x31, masked GPIO).
 * Buffer 0x800..0xfff. No stack or GPIO writes.
 * Host must drain FIFO or stop core on deadline.
 */
.section .text
.global _start
.option norvc
_start:
    li x5, 0x08000000
    li x6, 0x0d000000
    li x7, 0x800
    mv x8, x7
    li x9, 1000000
    li x10, 256
wait_low:
    addi x9, x9, -1
    beqz x9, timeout
    mv x11, x21
    and x12, x11, x5
    bnez x12, wait_low
wait_high:
    addi x9, x9, -1
    beqz x9, timeout
    mv x11, x21
    and x12, x11, x5
    beqz x12, wait_high
    mv x13, x31
    and x11, x11, x6
    sw x13, 0(x8)
    sw x11, 4(x8)
    addi x8, x8, 8
    addi x10, x10, -1
    bnez x10, wait_low
    li x13, 0x5c0e0001
    j export
timeout:
    li x13, 0x5c0e0002
export:
    mv x16, x13
    sub x14, x8, x7
    srli x14, x14, 3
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
