.section .text
.global __asc_landlock_restrict_self

__asc_landlock_restrict_self:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 446: landlock_restrict_self
   movl $446, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret