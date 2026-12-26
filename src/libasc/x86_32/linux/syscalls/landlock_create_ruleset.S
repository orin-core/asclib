.section .text
.global __asc_landlock_create_ruleset

__asc_landlock_create_ruleset:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 444: landlock_create_ruleset
   movl $444, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret