.section .text
.global __asc_map_shadow_stack

__asc_map_shadow_stack:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 453: map_shadow_stack
   movl $453, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret