.section .text
.global __asc_lsm_list_modules

__asc_lsm_list_modules:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 461: lsm_list_modules
   movl $461, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret