.section .text
.global __asc_process_vm_readv

__asc_process_vm_readv:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 347: process_vm_readv
   movl $347, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret