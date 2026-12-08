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
