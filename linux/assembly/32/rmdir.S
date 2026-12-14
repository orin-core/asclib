.section .text
.global __asc_rmdir

__asc_rmdir:
   # rc a1
   # .  0

    movl 4(%esp), %ebx

   # syscall 40: rmdir
   movl $40, %eax

   # syscall
   int $0x80

   # return
   ret
