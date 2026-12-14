.section .text
.global __asc_kill

__asc_kill:
   # rc a1 a2
   # .  0 0

    movl 4(%esp), %ebx
    movl 8(%esp), %ecx

   # syscall 37: kill
   movl $37, %eax

   # syscall
   int $0x80

   # return
   ret
