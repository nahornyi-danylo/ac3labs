.global lab1
.syntax unified

// (a ^ b)*2 + c
// result -> r0,
f1:
  eor r0, r1
  lsl r0, #1
  add r0, r2
  bx lr

// (a & b)/2 - c
// result -> r0
f2:
  and r0, r1
  lsr r0, #1
  sub r0, r2
  bx lr


// r0 <- a, r1 <- b, r2 <- c 
// result -> r3
f:
  tst r0, #1
  push {r0, lr} 

  bne odd

  //even
  bl f1
  b done

  odd:
  bl f2

  done:
  mov r3, r0 // result is in r3
  pop {r0, lr}
  bx lr

lab1:
  push {lr}

  mov r0, #4
  mov r1, #3
  mov r2, #2
  bl f

  mov r0, #5
  mov r1, #6
  mov r2, #3
  bl f

  mov r0, #8
  mov r1, #1
  mov r2, #-4
  bl f

  mov r0, #3
  mov r1, #1
  mov r2, #5
  bl f

  mov r0, #12
  mov r1, #10
  mov r2, #7
  bl f

  pop {lr}
  bx lr


