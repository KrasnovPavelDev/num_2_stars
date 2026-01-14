; this program reads a decimal representation of
; a non-negative integer from the standard input
; stream; the input is read one digit at a time
; until a non-digit character is encountered or
; an end-of-file condition occurs; after reading
; the number, the program should output as many
; asterisks as the number entered


global _start

section .data
new_line    db      10
nl_len      equ     $-new_line

star        db      "*"
star_len    equ     $-star

section .bss
char        resb    1
char_len    equ     $-char

number      resb    16

section .text
_start:
    xor     esi, esi    ; index of array
    xor     ebp, ebp    ; set 1 if EOF

main:
    mov     eax, 3      ; read call
    mov     ebx, 0      ; standard output
    mov     ecx, char
    mov     edx, char_len
    int     80h    

    cmp     eax, 1      ; we check the input
    jne     eof_reached ;  result for error and EOF

    mov     al, [char]

	cmp     al, 48      ; we check the ASCII code
	jl      qmain       ;  of the character to make
	cmp     al, 57	    ;  sure the character is
	jg      qmain       ;  between 0 and 9
	
    mov     [number+esi], al
	inc     esi

	jmp     main

eof_reached:
    mov     ebp, 1      ; set 1 if EOF

qmain:
	cmp     esi, 0
	je      check_end

	xor     edi, edi    ; binary result
	mov     ebx, 1      ; current decimal place
	dec     esi         ; from right to left we start
dec_to_bin:             ;  converting numbers to binary
                        ;  representation
    mov     al, [number+esi]
	sub     eax, 48     ; we substract the ASCII code of
                        ;  0 (48) to obtain the binary form
                        ;  of the current character
	mul     ebx         ; eax * ebx
	add     edi, eax    ; edi = eax * ebx
	mov     eax, ebx    ; we multiple ebx by 10 and move
	mov     ebx, 10     ;  to the next place
	mul     ebx
	mov     ebx, eax
	dec     esi         ; next character
	cmp     esi, 0      ; is this the end?
	jge     dec_to_bin

    mov     ebx, 1      ; standard output
    mov     ecx, star
    mov     edx, star_len
print_stars:
    cmp     edi, 0      ; is this the end?
    je      qprint_stars
    mov     eax, 4      ; write call
    int     80h
    dec     edi
    jmp     print_stars

qprint_stars:
    mov     eax, 4      ; write call
    mov     ebx, 1      ; standard output
    mov     ecx, new_line
    mov     edx, nl_len
    int     80h

    jmp     _start

check_end:
    cmp     ebp, 1      ; we check for EOF and
    jne     main        ;  errors

program_end:
	mov     eax, 1      ; _exit call
    mov     ebx, 0      ; success code
    int     80h
