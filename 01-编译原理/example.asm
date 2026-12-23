[bits 16]
[org 0x0100]
jmp start
msg db 'hello','$'
start:
mov dx,msg
mov ah,9
int 21h
ret