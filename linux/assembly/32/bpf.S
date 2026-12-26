.section .text
.global __asc_bpf

__asc_bpf:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 357: bpf
   movl $357, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret