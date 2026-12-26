.section .text
.global __asc_select

__asc_select:
	# save %r10
	pushq %r10

   # syscall 23: select
   movq $23, %rax

   # syscall
   syscall

	# restore %r10
	popq %r10

   # return
   ret