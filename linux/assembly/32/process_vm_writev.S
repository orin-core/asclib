.section .text
.global __asc_process_vm_writev

__asc_process_vm_writev:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 348: process_vm_writev
   movl $348, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret