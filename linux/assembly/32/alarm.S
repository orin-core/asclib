.section .text
.global __asc_alarm

__asc_alarm:
   # rc a1
   # .  0

    movl 4(%esp), %ebx

   # syscall 27: alarm
   movl $27, %eax

   # syscall
   int $0x80

   # return
   ret
