.section .text
.global __asc_mount_setattr

__asc_mount_setattr:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 442: mount_setattr
   movl $442, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret