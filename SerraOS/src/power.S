/* Linux ARM EABI little endian. Lê input_event de 16 bytes via stdin.
 * Retorna 0 no pressionamento, 1 no EOF, 2 em erro ou registro parcial.
 * Não envia comandos à placa. */
.syntax unified
.arm
.global _start
_start:
    sub sp, sp, #16
next:
    mov r4, #0
read_more:
    mov r0, #0
    add r1, sp, r4
    rsb r2, r4, #16
    mov r7, #3              @ read
    svc #0
    cmn r0, #4              @ EINTR
    beq read_more
    cmp r0, #0
    blt error
    beq eof
    add r4, r4, r0
    cmp r4, #16
    blo read_more
    ldrh r0, [sp, #8]
    cmp r0, #1              @ EV_KEY
    bne next
    ldrh r0, [sp, #10]
    cmp r0, #116            @ KEY_POWER
    bne next
    ldr r0, [sp, #12]
    cmp r0, #1              @ pressionamento
    bne next
    mov r0, #0
    b finish
eof:
    cmp r4, #0
    moveq r0, #1
    beq finish
error:
    mov r0, #2
finish:
    mov r7, #1              @ exit
    svc #0
