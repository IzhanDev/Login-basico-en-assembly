  GNU nano 8.4                                                                                                                                                             main.asm                                                                                                                                                                       section .data

        ;bienvenida
        msg1 db"bienvenido a este login",0ah
        len1 equ $-msg1

        ;mensajes
        msg2 db"nombre de usuario: "
        len2 equ $-msg2
        msg3 db"contraseña del usuario: "
        len3 equ $-msg3

        ;usuario y contraseña
        msg4 db"paco",0ah
        msg5 db"123456",0ah

        ;mensaje de login correcto
        msg6 db"has entrado correctamente",0ah
        len6 equ $-msg6
        msg7 db"usuario o contraseña incorrecto",0ah
        len7 equ $-msg7

section .bss
        nombre: resb  10
        contraseña: resb 6


section .text
        global _start



_start:
        mov rax,1
        mov rdi,1
        mov rsi,msg1
        mov rdx,len1
        syscall

        jmp login

login:
        mov rax,1
        mov rdi,1
        mov rsi,msg2
        mov rdx,len2
        syscall

        mov rax,0
        mov rdi,0
        mov rsi,nombre
        mov rdx,10
        syscall

        mov esi,msg4
        mov edi,nombre
        mov al,[esi]
        mov bl,[edi]
        cmp al,bl
        je contraseña_usuario
        jmp exit

contraseña_usuario:
        mov rax,1
        mov rdi,1
        mov rsi,msg3
        mov rdx,len3
        syscall

        mov rax,0
        mov rdi,0
        mov rsi,contraseña
        mov rdx,6
        syscall

        mov esi,contraseña
        mov edi,msg5

        mov al,[esi]
        mov bl,[edi]
        cmp al,bl
        je usuario_correcto
        jmp exit

usuario_correcto:
        mov rax,1
        mov rdi,1
        mov rsi,msg6
        mov rdx,len6
        syscall

        mov rax,60
        xor rdi,rdi
        syscall

exit:
        mov rax,1
        mov rdi,1
        mov rsi,msg7
        mov rdx,len7
        syscall


        mov rax,60
        xor rdi,rdi
        syscall

