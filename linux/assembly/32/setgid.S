.section .text
.global __asc_setgid

__asc_setgid:
   # rc a1
   # .  0

    movl 4(%esp), %ebx

   # syscall 46: setgid
   movl $46, %eax

   # syscall
   int $0x80

   # return
   ret
