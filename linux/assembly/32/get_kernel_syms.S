.section .text
.global __asc_get_kernel_syms

__asc_get_kernel_syms:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 130: get_kernel_syms
   movl $130, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret