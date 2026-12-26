.section .text
.global __asc_lock

__asc_lock:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 53: lock
   movl $53, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret