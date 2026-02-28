public struct
Foo
{
    public int a;
    public int b;
}

class Program
{
    static void
    Main(string[] args)
    {
        Foo foo = new Foo();
        int bar = 20;
        int baz = 40;
        foo.a = baz;
        foo.b = foo.a;

        Func(ref foo.a);
        {
            short bar2 = (short)(foo.b + bar);
            Console.WriteLine(args.Length + bar2);
        }
        Func(ref foo.a);
    }

    static void
    Func(ref int x)
    {
        Console.WriteLine(x * 2);
        x -= 5;
    }
}
