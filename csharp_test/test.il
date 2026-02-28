.assembly extern System.Console
{
}
.assembly extern mscorlib
{
}
.assembly extern System.Runtime
{
}
.assembly 'csharp_test'
{
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilationRelaxationsAttribute::'.ctor'(int32) =  (01 00 08 00 00 00 00 00 ) // ........

        .custom instance void class [mscorlib]System.Runtime.CompilerServices.RuntimeCompatibilityAttribute::'.ctor'() =  (
                01 00 01 00 54 02 16 57 72 61 70 4E 6F 6E 45 78   // ....T..WrapNonEx
                63 65 70 74 69 6F 6E 54 68 72 6F 77 73 01       ) // ceptionThrows.

        .custom instance void class [mscorlib]System.Diagnostics.DebuggableAttribute::'.ctor'(valuetype [mscorlib]System.Diagnostics.DebuggableAttribute/DebuggingModes) =  (01 00 07 01 00 00 00 00 ) // ........

        .custom instance void class [mscorlib]System.Runtime.Versioning.TargetFrameworkAttribute::'.ctor'(string) =  (
                01 00 19 2E 4E 45 54 43 6F 72 65 41 70 70 2C 56   // ....NETCoreApp,V
                65 72 73 69 6F 6E 3D 76 31 30 2E 30 01 00 54 0E   // ersion=v10.0..T.
                14 46 72 61 6D 65 77 6F 72 6B 44 69 73 70 6C 61   // .FrameworkDispla
                79 4E 61 6D 65 09 2E 4E 45 54 20 31 30 2E 30    ) // yName..NET 10.0

        .custom instance void class [mscorlib]System.Reflection.AssemblyCompanyAttribute::'.ctor'(string) =  (
                01 00 0B 63 73 68 61 72 70 5F 74 65 73 74 00 00 ) // ...csharp_test..

        .custom instance void class [mscorlib]System.Reflection.AssemblyConfigurationAttribute::'.ctor'(string) =  (01 00 05 44 65 62 75 67 00 00 ) // ...Debug..

        .custom instance void class [mscorlib]System.Reflection.AssemblyFileVersionAttribute::'.ctor'(string) =  (01 00 07 31 2E 30 2E 30 2E 30 00 00 ) // ...1.0.0.0..

        .custom instance void class [mscorlib]System.Reflection.AssemblyInformationalVersionAttribute::'.ctor'(string) =  (01 00 05 31 2E 30 2E 30 00 00 ) // ...1.0.0..

        .custom instance void class [mscorlib]System.Reflection.AssemblyProductAttribute::'.ctor'(string) =  (
                01 00 0B 63 73 68 61 72 70 5F 74 65 73 74 00 00 ) // ...csharp_test..

        .custom instance void class [mscorlib]System.Reflection.AssemblyTitleAttribute::'.ctor'(string) =  (
                01 00 0B 63 73 68 61 72 70 5F 74 65 73 74 00 00 ) // ...csharp_test..

        .hash algorithm 0x00008004
        .ver  1:0:0:0
}
.module csharp_test.dll // GUID = {74369B37-70F6-43FC-A675-19C8F21EA7AB}

.custom instance void [System.Runtime]System.Runtime.CompilerServices.RefSafetyRulesAttribute::.ctor(int32) =  (01 00 0B 00 00 00 00 00 ) // ........


.class private auto ansi beforefieldinit Program
extends [System.Runtime]System.Object
{
    // method line 1
    .method private static hidebysig 
        default void Main (string[] args)  cil managed 
        {
            .custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(unsigned int8) =  (01 00 01 00 00 ) // .....

                // Method begins at RVA 0x2050
                .entrypoint
                // Code size 23 (0x17)
                .maxstack 2
                .locals init (
                        int32	V_0,
                        int32	V_1)
                IL_0000:  nop 
                IL_0001:  ldc.i4.s 0x14
                IL_0003:  stloc.0 
                IL_0004:  ldc.i4.s 0x28
                IL_0006:  stloc.1 
                IL_0007:  ldloc.1 
                IL_0008:  ldloc.0 
                IL_0009:  add 
                IL_000a:  stloc.1 
                IL_000b:  ldarg.0 
                IL_000c:  ldlen 
                IL_000d:  conv.i4 
                IL_000e:  ldloc.1 
                IL_000f:  add 
                IL_0010:  call void class [mscorlib]System.Console::WriteLine(int32)
                IL_0015:  nop 
                IL_0016:  ret 
        } // end of method Program::Main

    // method line 2
    .method public hidebysig specialname rtspecialname 
        instance default void '.ctor' ()  cil managed 
        {
            // Method begins at RVA 0x2074
            // Code size 8 (0x8)
            .maxstack 8
                IL_0000:  ldarg.0 
                IL_0001:  call instance void object::'.ctor'()
                IL_0006:  nop 
                IL_0007:  ret 
        } // end of method Program::.ctor

} // end of class Program

