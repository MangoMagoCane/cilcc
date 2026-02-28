new: new.il
	ilasm new.il /output:new.dll /dll
	cp new.dll bin/Debug/net10.0/csharp_test.dll

run_new: new.il
	make new
	bin/Debug/net10.0/csharp_test

dec:
	dotnet build
	monodis bin/Debug/net10.0/csharp_test.dll --output=out.il

