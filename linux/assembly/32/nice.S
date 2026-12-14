.section .text
.global __asc_nice

__asc_nice:
   # rc a1
   # .  0

    movl 4(%esp), %ebx

   # syscall 34: nice
   movl $34, %eax

   # syscall
   int $0x80

   # return
   ret
