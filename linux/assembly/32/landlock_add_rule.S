.section .text
.global __asc_landlock_add_rule

__asc_landlock_add_rule:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 445: landlock_add_rule
   movl $445, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret