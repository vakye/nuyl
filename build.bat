
@echo off

if not exist build mkdir build

set CompileFlags=/nologo /FC /Zi /Od /Oi /GS- /Gs999999 /std:c11 /W4 /WX /wd4101 /wd4100 /wd4189
set LinkFlags=/incremental:no /opt:icf /opt:ref /nodefaultlib /subsystem:windows kernel32.lib

pushd build
call cl %CompileFlags% /Fe:nuyl.exe "..\code\main.c" /link %LinkFlags%
popd
