.section .text
.global __asc_lsm_set_self_attr

__asc_lsm_set_self_attr:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 460: lsm_set_self_attr
   movl $460, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret