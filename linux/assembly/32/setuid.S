.section .text
.global __asc_setuid

__asc_setuid:
   # rc a1
   # .  0

    movl 4(%esp), %ebx

   # syscall 23: setuid
   movl $23, %eax

   # syscall
   int $0x80

   # return
   ret
