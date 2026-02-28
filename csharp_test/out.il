.assembly extern System.Runtime
{
  .ver 10:0:0:0
  .publickeytoken = (B0 3F 5F 7F 11 D5 0A 3A ) // .?_....:
}
.assembly extern System.Console
{
  .ver 10:0:0:0
  .publickeytoken = (B0 3F 5F 7F 11 D5 0A 3A ) // .?_....:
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
.module csharp_test.dll // GUID = {39DDD436-7061-49D9-AE5C-4B755E52F719}

.custom instance void [System.Runtime]System.Runtime.CompilerServices.RefSafetyRulesAttribute::.ctor(int32) =  (01 00 0B 00 00 00 00 00 ) // ........


  .class public sequential ansi sealed beforefieldinit Foo
  	extends [System.Runtime]System.ValueType
  {
    .field  public  int32 a
    .field  public  int32 b

  } // end of class Foo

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
	// Code size 86 (0x56)
	.maxstack 2
	.locals init (
		valuetype Foo	V_0,
		int32	V_1,
		int32	V_2,
		int16	V_3)
	IL_0000:  nop 
	IL_0001:  ldloca.s 0
	IL_0003:  initobj Foo
	IL_0009:  ldc.i4.s 0x14
	IL_000b:  stloc.1 
	IL_000c:  ldc.i4.s 0x28
	IL_000e:  stloc.2 
	IL_000f:  ldloca.s 0
	IL_0011:  ldloc.2 
	IL_0012:  stfld int32 Foo::a
	IL_0017:  ldloca.s 0
	IL_0019:  ldloc.0 
	IL_001a:  ldfld int32 Foo::a
	IL_001f:  stfld int32 Foo::b
	IL_0024:  ldloca.s 0
	IL_0026:  ldflda int32 Foo::a
	IL_002b:  call void class Program::Func([out] int32&)
	IL_0030:  nop 
	IL_0031:  nop 
	IL_0032:  ldloc.0 
	IL_0033:  ldfld int32 Foo::b
	IL_0038:  ldloc.1 
	IL_0039:  add 
	IL_003a:  conv.i2 
	IL_003b:  stloc.3 
	IL_003c:  ldarg.0 
	IL_003d:  ldlen 
	IL_003e:  conv.i4 
	IL_003f:  ldloc.3 
	IL_0040:  add 
	IL_0041:  call void class [mscorlib]System.Console::WriteLine(int32)
	IL_0046:  nop 
	IL_0047:  nop 
	IL_0048:  ldloca.s 0
	IL_004a:  ldflda int32 Foo::a
	IL_004f:  call void class Program::Func([out] int32&)
	IL_0054:  nop 
	IL_0055:  ret 
    } // end of method Program::Main

    // method line 2
    .method private static hidebysig 
           default void Func (int32& x)  cil managed 
    {
        // Method begins at RVA 0x20b2
	// Code size 18 (0x12)
	.maxstack 8
	IL_0000:  nop 
	IL_0001:  ldarg.0 
	IL_0002:  ldind.i4 
	IL_0003:  ldc.i4.2 
	IL_0004:  mul 
	IL_0005:  call void class [mscorlib]System.Console::WriteLine(int32)
	IL_000a:  nop 
	IL_000b:  ldarg.0 
	IL_000c:  ldarg.0 
	IL_000d:  ldind.i4 
	IL_000e:  ldc.i4.5 
	IL_000f:  sub 
	IL_0010:  stind.i4 
	IL_0011:  ret 
    } // end of method Program::Func

    // method line 3
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x20c5
	// Code size 8 (0x8)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  nop 
	IL_0007:  ret 
    } // end of method Program::.ctor

  } // end of class Program

