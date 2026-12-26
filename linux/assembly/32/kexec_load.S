.section .text
.global __asc_kexec_load

__asc_kexec_load:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 283: kexec_load
   movl $283, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret