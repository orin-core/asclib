.section .text
.global __asc_brk

__asc_brk:
   # rc a1
   # .  0

    movl 4(%esp), %ebx

   # syscall 45: brk
   movl $45, %eax

   # syscall
   int $0x80

   # return
   ret
