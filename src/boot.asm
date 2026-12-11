BITS 16
ORG 0x7C00
cli
xor ax, ax
mov ds, ax
mov ss, ax
mov sp, 0x7C00
sti
mov si, message
cld

print_next:
    lodsb
    test al, al
    jz print_done

    mov ah, 0x0E
    mov bx, 0x0007
    int 0x10
    jmp print_next

print_done:
cli
halt:
    hlt
    jmp halt

message:
    db 'Rooster Bootloader', 0

times 510 - ($ - $$) db 0
dw 0xAA55
