; ModuleID = 'sysy_program'
declare i32 @getint()
declare void @putint(i32)
declare void @putch(i32)

@global_counter = global i32 0

define i32 @fac(i32 %n) {
entry:
    %cmp = icmp eq i32 %n, 1
    br i1 %cmp, label %ret1, label %recurse

ret1:
    ret i32 1

recurse:
    %n_minus1 = sub i32 %n, 1
    %rec = call i32 @fac(i32 %n_minus1)
    %res = mul i32 %n, %rec
    ret i32 %res
}

define i32 @sum(i32* %arr_ptr, i32 %len) {
entry:
    %s = alloca i32
    %i = alloca i32
    store i32 0, i32* %s
    store i32 0, i32* %i
    br label %loop

loop:
    %i_val = load i32, i32* %i
    %cmp = icmp slt i32 %i_val, %len
    br i1 %cmp, label %body, label %end

body:
    %elem_ptr = getelementptr i32, i32* %arr_ptr, i32 %i_val
    %elem = load i32, i32* %elem_ptr
    %s_val = load i32, i32* %s
    %s_new = add i32 %s_val, %elem
    store i32 %s_new, i32* %s
    %i_next = add i32 %i_val, 1
    store i32 %i_next, i32* %i
    br label %loop

end:
    %result = load i32, i32* %s
    ret i32 %result
}

define void @fib(i32 %n) {
entry:
    %a = alloca i32
    %b = alloca i32
    %i = alloca i32
    %t = alloca i32
    store i32 0, i32* %a
    store i32 1, i32* %b
    store i32 1, i32* %i
    br label %loop

loop:
    %i_val = load i32, i32* %i
    %cmp = icmp slt i32 %i_val, %n
    br i1 %cmp, label %body, label %end

body:
    %b_val = load i32, i32* %b
    %a_val = load i32, i32* %a
    store i32 %b_val, i32* %t
    %sum = add i32 %a_val, %b_val
    store i32 %sum, i32* %b
    call void @putint(i32 %sum)
    call void @putch(i32 10)
    %t_val = load i32, i32* %t
    store i32 %t_val, i32* %a
    %i_next = add i32 %i_val, 1
    store i32 %i_next, i32* %i

    ; global_counter++
    %gval = load i32, i32* @global_counter
    %gnext = add i32 %gval, 1
    store i32 %gnext, i32* @global_counter

    br label %loop

end:
    ret void
}

define i32 @main() {
entry:
    %args = alloca [2 x i32]
    %n = alloca i32
    %type = alloca i32

    ; args[0] = getint()
    %t = call i32 @getint()
    store i32 %t, i32* %type

    ; args[1] = getint()
    %nn = call i32 @getint()
    store i32 %nn, i32* %n
    
    ; store into args array
    %type_val = load i32, i32* %type
    %args0 = getelementptr [2 x i32], [2 x i32]* %args, i32 0, i32 0
    store i32 %type_val, i32* %args0

    %n_val = load i32, i32* %n
    %args1 = getelementptr [2 x i32], [2 x i32]* %args, i32 0, i32 1
    store i32 %n_val, i32* %args1

    %arr = alloca [3 x i32]
    ; arr[0] = 1
    %arr0 = getelementptr [3 x i32], [3 x i32]* %arr, i32 0, i32 0
    store i32 1, i32* %arr0

    ; arr[1] = 2
    %arr1 = getelementptr [3 x i32], [3 x i32]* %arr, i32 0, i32 1
    store i32 2, i32* %arr1

    ; arr[2] = 3
    %arr2 = getelementptr [3 x i32], [3 x i32]* %arr, i32 0, i32 2
    store i32 3, i32* %arr2

    ; if (args[0] == 1 && args[1] > 0)
    %arg0 = load i32, i32* %args0
    %cmp1 = icmp eq i32 %arg0, 1
    %arg1 = load i32, i32* %args1
    %cmp2 = icmp sgt i32 %arg1, 0
    %cond1 = and i1 %cmp1, %cmp2
    br i1 %cond1, label %call_fac, label %else

call_fac:
    %fac_res = call i32 @fac(i32 %arg1)
    call void @putint(i32 %fac_res)
    call void @putch(i32 10)
    br label %after_if

else:
    %cmp3 = icmp eq i32 %arg0, 2
    %cond2 = and i1 %cmp3, %cmp2
    br i1 %cond2, label %call_fib, label %call_sum

call_fib:
    call void @fib(i32 %arg1)
    br label %after_if

call_sum:
    %arr_ptr = getelementptr [3 x i32], [3 x i32]* %arr, i32 0, i32 0
    %sum_res = call i32 @sum(i32* %arr_ptr, i32 3)
    call void @putint(i32 %sum_res)
    call void @putch(i32 10)
    br label %after_if

after_if:
    %gfinal = load i32, i32* @global_counter
    call void @putint(i32 %gfinal)
    call void @putch(i32 10)
    ret i32 0
}
