section .data 
  
  dividend  dq  99
  divisor   dq   3
  quotient  dq   0
  remainder dq  99

section .text
  global _start

_start:

loop_start:

  mov rax, [remainder]
  cmp rax, [divisor]
  jg subtract
  jl finish

subtract:

  sub rax,  [divisor]
  add qword [quotient], 1
  mov [remainder], rax
  jmp loop_start

finish:

  mov rdi, [quotient]
  mov rax, 60
  syscall

