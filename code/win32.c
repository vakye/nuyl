
#pragma once

#include <windows.h>

void EntryPoint(void);

void WinMainCRTStartup()
{
    EntryPoint();
    ExitProcess(0);
}
