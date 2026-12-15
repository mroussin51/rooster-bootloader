BITS 16
ORG 0x8000

cli
xor ax, ax
mov ds, ax
mov es, ax
mov ss, ax
mov sp, 0x7C00
sti

cld
mov si, message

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

    ; Enable A20 address line
    in al, 0x92
    or al, 0x02
    and al, 0xFE
    out 0x92, al

halt:
    hlt
    jmp halt

message:
    db 13, 10, 'Rooster Bootloader - Stage 2', 0

times 512 - ($ - $$) db 0