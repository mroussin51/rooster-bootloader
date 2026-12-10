BITS 16
ORG 0x7C00
cli
xor ax, ax
mov ss, ax
mov sp, 0x7C00
sti
mov ah, 0x0E
mov al, 'R'
mov bx, 0x0007
int 0x10
cli
halt:
    hlt
    jmp halt
times 510 - ($ - $$) db 0
dw 0xAA55
