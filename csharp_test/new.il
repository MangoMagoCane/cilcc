.assembly extern mscorlib {}
.assembly extern System.Runtime {}
.assembly 'Program' {}

.class private auto ansi beforefieldinit
Program extends [System.Runtime]System.Object
{
    .method public static hidebysig default
    void Main(string[] args) cil managed
    {
        .entrypoint
        ldc.i4 34
        ldc.i4 35
        add

        call void foo(int32)
        call void class [mscorlib]System.Console::WriteLine(int32)
        ret
    }
}

.method public static hidebysig default
void foo(int32 x) cil managed
{
    ldc.i4 34
    ldc.i4 35
    add
    call void class [mscorlib]System.Console::WriteLine(int32)
    ret
}
