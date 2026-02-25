.data
    format_shell : .asciz "Shell>"
    
    format_hello : .asciz "hello\n\0"
    format_hello_world : .asciz "Hello World!\n"
    
    format_help : .asciz "help\n\0"
    format_help_list : .asciz "    +-----------+-------------------------------------------+\n    |  Command  | Action                                    |\n    +-----------+-------------------------------------------+\n    |   hello   | Prints \"Hello World!\"                     |\n    |   help    | Lists all commands available in shell     |\n    |   exit    | Terminates the shell                      |\n    |   clear   | Clears the shell screen                   |\n    |   time    | Prints the system time                    |\n    | rand {N}  | Generates a random number with N digits   |\n    +-----------+-------------------------------------------+\n"
        
    format_exit : .asciz "exit\n\0"
    
    format_clear : .asciz "clear\n\0"
    clear_screen: .asciz "\033[2J\033[H"

    format_time : .asciz "time\n\0"
    format_time_print: .asciz "Current time : %s"
    
    format_rand : .asciz "rand "
    randam: .asciz "helloooo\n"
    format_d: .asciz "%d" 
    rand_seed: .word 123456789    @ just an initial seed
   
   
    format_rand_out : .asciz "%d\n"
    

    time_mil:
    .word 0      @ seconds
    .word 0      @ nanoseconds
    sleep_time:
    .word 0
    .word 423564561    @ 0.5 seconds = 500 million nanoseconds

.section .bss
    .lcomm input_buffer ,128  
    .lcomm current_time , 10   @ space to store time
    .lcomm time_only , 9   @ hh:mm:ss + null
    .lcomm temp_number_str, 10    @ Reserve 10 bytes for string
    .lcomm num_digits, 4    
  
    digits:     .skip 4


.global main


.section .text



main:
    bl do_clear

main_loop:    
    ldr r0,=format_shell
    bl  print_string



               @getting a string input
    mov r0,#0
    ldr r1,=input_buffer
    mov r2 , #128
    mov r7,#3
    svc 0

    @compare the comands

                                @1. hello
    ldr r0 ,=input_buffer
    ldr r1 ,=format_hello
    bl string_compare
    cmp r0,#0
    beq do_hello 


                                @2. exit
    ldr r0 ,=input_buffer
    ldr r1 ,=format_exit
    bl string_compare
    
    cmp r0,#0
    beq main_exit
    
                                @3. help
    ldr r0 ,=input_buffer
    ldr r1 ,=format_help
    bl string_compare    
    cmp r0,#0
    beq do_help

                             @3. clear
    ldr r0 ,=input_buffer
    ldr r1 ,=format_clear
    bl string_compare    
    cmp r0,#0
    beq do_clear

                                @3. time
    ldr r0 ,=input_buffer
    ldr r1 ,=format_time
    bl string_compare    
    cmp r0,#0
    beq do_time

                               @3. rand
    ldr r0 ,=input_buffer
    ldr r1 ,=format_rand
    bl string_compare    
    cmp r0,#0
    beq do_rand

    b main_loop   @ back to a new shell line
@-------------------------------------------------------
@ Exit in program
@-------------------------------------------------------
main_exit:
    mov r0,#0
    mov r7,#1
    svc 0

@-------------------------------------------------------
@ string comparing function
@-------------------------------------------------------
        @input string in r0 
        @word is in r1 
string_compare:
    push {r2,r3,lr}

compare_loop:
    ldrb r2,[r0],#1      
    ldrb r3,[r1],#1      
    cmp r2 ,r3
    bne not_equal
    cmp r2,#' '                 @for random
    beq finished_compare
    cmp r2,#'\n'
    beq finished_compare
    b compare_loop

finished_compare:
    mov r0,#0       @if strings are same return r0 as 0
    pop {r2,r3,lr}
    bx lr
    
not_equal:
    mov r0,#1        @if strings are not same return r0 as 1
    pop {r2,r3,lr}
    bx lr

@-------------------------------------------------------
@ printing hello world
@-------------------------------------------------------

do_hello:
    push {r0,lr}
    ldr r0 ,=format_hello_world
    bl print_string
    pop {r0,lr}
    b main_loop


@-------------------------------------------------------
@   do help 
@-------------------------------------------------------

do_help:
    push {r0,lr}
    ldr r0,=format_help_list
    bl print_string
    pop  {r0,lr}
    b main_loop



@-------------------------------------------------------
@   do clear 
@-------------------------------------------------------
do_clear:
    push {lr}
    ldr r0,=clear_screen
    bl print_string
    pop {lr}
    b main_loop

@-------------------------------------------------------
@   do time
@-------------------------------------------------------
do_time:
    push {lr}

    mov r7, #13                  @ syscall number for time()
    ldr r0, =current_time        @ pointer to time_t variable
    svc #0

    ldr r0, =current_time        @ pass address to ctime
    bl ctime                     @ r0 now has pointer to time string

   mov r1, r0           @ r0 = result from ctime → r1 = full string
    add r1, r1, #11      @ r1 now points to hh:mm:ss in full string

    ldr r2, =time_only   @ destination buffer
    mov r3, #8           @ number of characters to copy

copy_time_loop:
    ldrb r4, [r1], #1    @ load byte from source
    strb r4, [r2], #1    @ store to destination
    subs r3, r3, #1
    bne copy_time_loop
    
    mov r4, #10          @ ASCII for '\n'
    strb r4, [r2], #1    @ store '\n' and increment pointer
    
    mov r4, #0           @ null-terminate the string
    strb r4, [r2]

    ldr r0, =time_only   @ pass pointer to print_string
    bl print_string



    pop {lr}
    b main_loop

@-------------------------------------------------------
@   do randam
@-------------------------------------------------------
do_rand:
    push {r0,r1,r2,r3,r4,r5,r6,r7,lr}

    ldr r0, =input_buffer     @ r0 = address of whole input
    add r0, r0, #5            @ skip 7 chars: "random " → now points to number
    ldrb r1,[r0]

    sub r1,r1,#'0'         @convert ASCII 5 to intiger 5

    mov r5,r1     @loop count
    mov r4 ,#0   @r4 is 0 for adding 10,100,1000......
    mov r3,#10

loop:
    
    cmp r5,#0
    beq exitloop
@-----------get time----
    
    push {r1,r2,r3}
    mov r7, #78             @ syscall number for time()
    mov r1, #0
    ldr r0, =time_mil       @ pointer to time_t variable
    svc #0
    ldr r1,=time_mil
    ldr r0,[r1,#4]   @get mil seconds
    pop {r1,r2,r3}


    push {r5,r6}
    mov r5, #137
    mul r5, r0, r5          @ scale time for "randomness"     
    mov r0,r5            
    pop {r5,r6}




    @ === PAUSE time ===
    push {r0}
    ldr r0, =sleep_time
    mov r1, #0
    mov r7, #162
    svc #0
    pop {r0}





    mov r1,r3
    bl mod      @r0 has time , r1 has 10,100,1000
    
    add r4,r4,r0
    
    
    sub r5,r5,#1
    push {r1,r2}
    mov r1,#10
    mul r2,r3,r1
    mov r3,r2
    pop {r1,r2}
    b loop

exitloop:

    mov r1,r4
    ldr r0,=format_rand_out
    bl printf


    pop {r0,r1,r2,r4,r5,r6,r7,lr}
    b main_loop
@---------------------------------------------------------------------------




@-------------------------------------------------------
@function to print strings 
@-------------------------------------------------------
print_string:    @print_string(char word[r0])
    push {r1,r2,r7,lr}
    mov r1 ,r0
    bl string_len
    mov r2, r0
    mov r7, #4
    mov r0,#1
    svc 0
    pop {r1,r2,r7,lr}
    bx lr
@---------------------------------------------------------




@-------------------------------------------------------
@function to get length of a string 
@-------------------------------------------------------

string_len:
    push {r1,r2,lr}        
    mov r2,#0       @ r2<--0   to count

count_loop:           
    ldrb r1,[r0,r2]     @go byte by byte
    cmp  r1 ,#0          @compare if the character is '\0'(null)
    beq count_done      @if it null go to reverse
    add r2,r2,#1        @i++
    b count_loop      

count_done:
    mov r0 , r2
    pop {r1,r2,lr}
    bx lr
@---------------------------------------------------------


@---------------------------------------------------------
@ r0 = numerator, r1 = denominator → result in r0
@---------------------------------------------------------


div:
    push {lr}
    mov r2, #0         @ result
div_loop:
    cmp r0, r1
    blt div_done
    sub r0, r0, r1
    add r2, r2, #1
    b div_loop
div_done:
    mov r0, r2
    pop {lr}
    mov pc, lr
@---------------------------------------------------------
@ r0 = numerator, r1 = denominator → result (mod) in r0
@---------------------------------------------------------

mod:
    push {lr}
mod_loop:
    cmp r0, r1
    blt mod_done
    sub r0, r0, r1
    b mod_loop
mod_done:
    pop {lr}
    mov pc, lr
