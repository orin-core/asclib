.section .text
.global __asc_lsm_get_self_attr

__asc_lsm_get_self_attr:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 459: lsm_get_self_attr
   movl $459, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret