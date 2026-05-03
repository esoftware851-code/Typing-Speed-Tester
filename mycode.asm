.model small
.stack 100h

.data
    title_msg   db '*** TYPING SPEED TEST ***', 13, 10, '$'
    instruct    db 'Type the following sentence exactly as shown:', 13, 10, 10, '$'
    
    ; The sentence to type
    target      db 'Software Engineer'
    target_len  equ $ - target
    
    newline     db 13, 10, '$'
    start_msg   db 10, 10, 'Press ANY KEY to start typing...', '$'
    done_msg    db 13, 10, 10, 'Test Completed!', 13, 10, '$'
    time_msg    db 'Time taken (seconds): $'
    error_msg   db 13, 10, 'Total mistakes: $'
    
    start_ticks dw 0
    end_ticks   dw 0
    mistakes    dw 0

.code
main proc
    ; Initialize data segment
    mov ax, @data
    mov ds, ax

    ; Clear screen (scroll up window)
    mov ah, 06h
    mov al, 0
    mov bh, 07h ; white text on black background
    mov cx, 0
    mov dx, 184Fh ; bottom right corner of screen
    int 10h

    ; Set cursor position to top-left (0,0)
    mov ah, 02h
    mov bh, 0
    mov dx, 0
    int 10h

    ; Print title
    lea dx, title_msg
    mov ah, 09h
    int 21h

    ; Print instruction
    lea dx, instruct
    int 21h

    ; Print target sentence
    lea dx, target
    mov cx, target_len
    mov bx, dx
print_target:
    mov dl, [bx]
    mov ah, 02h
    int 21h
    inc bx
    loop print_target

    ; Print start message
    lea dx, start_msg
    mov ah, 09h
    int 21h

    ; Wait for any key press to begin
    mov ah, 07h
    int 21h

    ; Print newline so user typing starts on a fresh line
    lea dx, newline
    mov ah, 09h
    int 21h

    ; Get start time from system clock (Interrupt 1Ah)
    mov ah, 00h
    int 1Ah
    mov start_ticks, dx

    ; Initialize typing loop
    lea si, target
    mov cx, target_len

type_loop:
    ; Read character from keyboard without echo
    mov ah, 08h
    int 21h
    
    ; Compare typed character with the target character
    cmp al, [si]
    je correct_char
    
    ; If incorrect, increment mistakes counter
    inc mistakes
    
    ; Echo the typed character anyway so the user sees what they typed
    mov dl, al
    mov ah, 02h
    int 21h
    jmp next_char

correct_char:
    ; Echo the correctly typed character
    mov dl, al
    mov ah, 02h
    int 21h

next_char:
    inc si
    loop type_loop

    ; End time from system clock
    mov ah, 00h
    int 1Ah
    mov end_ticks, dx

    ; Print done message
    lea dx, done_msg
    mov ah, 09h
    int 21h

    ; Calculate elapsed time in seconds 
    ; (System clock ticks approx 18.2 times per second, we round to 18)
    mov ax, end_ticks
    sub ax, start_ticks
    
    ; Divide total ticks by 18 to get seconds
    xor dx, dx
    mov bx, 18
    div bx
    push ax ; Save the seconds result

    ; Print time message
    lea dx, time_msg
    mov ah, 09h
    int 21h

    ; Print seconds (Pop from stack and print)
    pop ax
    call print_number

    ; Print mistakes message
    lea dx, error_msg
    mov ah, 09h
    int 21h

    ; Print mistakes
    mov ax, mistakes
    call print_number

    ; Exit program gracefully
    mov ah, 4Ch
    int 21h
main endp

; ----------------------------------------------------
; Subroutine: print_number
; Purpose: Prints a 16-bit unsigned integer stored in AX
; ----------------------------------------------------
print_number proc
    push ax
    push bx
    push cx
    push dx
    
    mov cx, 0       ; Initialize digit count
    mov bx, 10      ; We are dividing by 10 to extract digits
    
    cmp ax, 0       ; Check if number is zero
    jne extract_digits
    
    ; If zero, just print '0'
    mov dl, '0'
    mov ah, 02h
    int 21h
    jmp end_print
    
extract_digits:
    cmp ax, 0
    je print_digits ; If quotient is 0, we're done extracting
    
    xor dx, dx      ; Clear DX before division
    div bx          ; Divide AX by 10. Quotient in AX, remainder in DX
    push dx         ; Push remainder (the digit) onto the stack
    inc cx          ; Increment digit counter
    jmp extract_digits
    
print_digits:
    pop dx          ; Get digit from stack (last pushed, first popped)
    add dl, '0'     ; Convert numerical digit to ASCII character
    mov ah, 02h     ; DOS interrupt for printing a char
    int 21h
    loop print_digits
    
end_print:
    pop dx
    pop cx
    pop bx
    pop ax
    ret
print_number endp

end main
