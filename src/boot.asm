BITS 16
ORG 0x7C00

jmp 0x0000:start

start:
    cli
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00
    sti

    mov [boot_drive], dl

    cld
    mov si, message
    call print_string

load_stage2:
    xor ax, ax
    mov es, ax
    mov bx, 0x8000

    mov ah, 0x02
    mov al, 0x01
    mov ch, 0x00
    mov cl, 0x02
    mov dh, 0x00
    mov dl, [boot_drive]

    int 0x13
    jc disk_error

    mov dl, [boot_drive]
    jmp 0x0000:0x8000

disk_error:
    mov si, error_message
    call print_string
    jmp halt

print_string:
    lodsb
    test al, al
    jz print_done

    mov ah, 0x0E
    mov bx, 0x0007
    int 0x10
    jmp print_string

print_done:
    ret

halt:
    cli
    hlt
    jmp halt

boot_drive:
    db 0

message:
    db 'Rooster Bootloader - Stage 1', 0

error_message:
    db 13, 10, 'Disk read error', 0

times 510 - ($ - $$) db 0
dw 0xAA55
