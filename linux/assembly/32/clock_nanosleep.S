.section .text
.global __asc_clock_nanosleep

__asc_clock_nanosleep:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 267: clock_nanosleep
   movl $267, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret