.section .text
.global __asc_umount

__asc_umount:
   # rc a1
   # .  0

    movl 4(%esp), %ebx

   # syscall 22: umount
   movl $22, %eax

   # syscall
   int $0x80

   # return
   ret
