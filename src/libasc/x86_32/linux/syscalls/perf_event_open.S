.section .text
.global __asc_perf_event_open

__asc_perf_event_open:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 336: perf_event_open
   movl $336, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret