.section .text
.global __asc_mkdir

__asc_mkdir:
   # rc a1 a2
   # .  0 0

    movl 4(%esp), %ebx
    movl 8(%esp), %ecx

   # syscall 39: mkdir
   movl $39, %eax

   # syscall
   int $0x80

   # return
   ret
