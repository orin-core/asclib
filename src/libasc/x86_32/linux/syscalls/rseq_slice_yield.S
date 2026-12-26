.section .text
.global __asc_rseq_slice_yield

__asc_rseq_slice_yield:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 471: rseq_slice_yield
   movl $471, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret