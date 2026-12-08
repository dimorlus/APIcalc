if "%1"=="-nc" goto nocntr
"utils\vcntr.exe" -csubver.cfg all -d -q
pause
:nocntr
type ver.h
pause
echo %time%
REM === MSVC: standalone + CLI (x64) ===
"c:\Program Files\Microsoft Visual Studio\18\Professional\MSBuild\Current\Bin\MSBuild.exe" calc_std.vcxproj /p:Configuration=Release /p:Platform=x64 /t:Rebuild
"c:\Program Files\Microsoft Visual Studio\18\Professional\MSBuild\Current\Bin\MSBuild.exe" ccalc\ccalc.vcxproj /p:Configuration=Release /p:Platform=x64 /t:Build

REM === MSVC: standalone + CLI (x86) ===
"c:\Program Files\Microsoft Visual Studio\18\Professional\MSBuild\Current\Bin\MSBuild.exe" calc_std.vcxproj /p:Configuration=Release /p:Platform=x86 /t:Rebuild
"c:\Program Files\Microsoft Visual Studio\18\Professional\MSBuild\Current\Bin\MSBuild.exe" ccalc\ccalc.vcxproj /p:Configuration=Release /p:Platform=x86 /t:Build

REM === GCC: calclib.dll with 128-bit floats ===
del /Q gcc_release\*.*
REM c:/MinGW64-gcc14/mingw64/bin/mingw32-make.exe --makefile=dll_make.mak
c:/MinGW64-gcc14/mingw64/bin/mingw32-make.exe --makefile=gcc_make.mak
copy /Y gcc_release\calclib.dll bin64\Release\dll\calclib.dll

REM === Import library from .def (no MSVC compilation of calclib) ===
for /d %%D in ("c:\Program Files\Microsoft Visual Studio\18\Professional\VC\Tools\MSVC\*") do set "MSVC_DIR=%%D"
"%MSVC_DIR%\bin\Hostx86\x64\lib.exe" /def:calclib.def /machine:x64 /out:calclib.lib
::copy /Y calclib.lib .\

REM === DLL-based EXEs (link against calclib.lib) ===
"c:\Program Files\Microsoft Visual Studio\18\Professional\MSBuild\Current\Bin\MSBuild.exe" ccalc\ccalc_dll.vcxproj /p:Configuration=Release /p:Platform=x64 /t:Build
"c:\Program Files\Microsoft Visual Studio\18\Professional\MSBuild\Current\Bin\MSBuild.exe" calc_dll.vcxproj /p:Configuration=Release /p:Platform=x64 /t:Build
echo %time%
rem pause
cd BCB
"C:\Program Files (x86)\Borland\CBuilder6\Bin\make.exe" -fccalc.mak -B
"C:\Program Files (x86)\Borland\CBuilder6\Bin\make.exe" -ffcalc.mak -B
call clean.bat
cd ..
call clean.bat
call direxe1 > exelist.md
echo %time%
echo "Compile setup packages"
rem pause
"C:\Program Files\Inno Setup 7\ISCC.exe" fcalc_w10+64_std_dll.iss
"C:\Program Files\Inno Setup 7\ISCC.exe" fcalc.iss
"C:\Program Files\Inno Setup 7\ISCC.exe" fcalc_w10+64.iss
"C:\Program Files (x86)\Inno Setup 5\ISCC.exe" fcalc5.iss
cd BCB
"C:\Program Files (x86)\Inno Setup 5\ISCC.exe" fcalc.iss
cd..
echo %time%
echo "Run setup"
pause
.\Setup\fcalc_w10+64_std_dll_setup.exe
