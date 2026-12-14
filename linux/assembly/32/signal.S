.section .text
.global __asc_signal

__asc_signal:
   # rc a1 a2
   # .  0 0

    movl 4(%esp), %ebx
    movl 8(%esp), %ecx

   # syscall 48: signal
   movl $48, %eax

   # syscall
   int $0x80

   # return
   ret
