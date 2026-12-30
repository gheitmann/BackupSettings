@ECHO OFF
CLS

Title Creating BackupSettings Installer

IF "%programfiles(x86)%XXX"=="XXX" GOTO 32BIT
    :: 64-bit
    SET PROGS=%programfiles(x86)%
    GOTO CONT
:32BIT
    SET PROGS=%ProgramFiles%
:CONT

IF NOT EXIST "%PROGS%\Team MediaPortal\MediaPortal\" SET PROGS=C:

:: Stage freshly built binaries for the xmp2 package definition
SET ROOT=..\BackupSettings
FOR %%F IN (BackupSettingsMP.dll BackupSettingsMP.exe BackupSettingsTV.dll RestartSetupTV.exe) DO (
  FOR %%P IN (Release x86\Release x64\Release) DO (
    IF EXIST "%ROOT%\%%~nF\%%~nF\bin\%%P\%%F" COPY /Y "%ROOT%\%%~nF\%%~nF\bin\%%P\%%F" ..\MPEI\_build\%%F >NUL
  )
)

:: Get version from DLL
SET DLL=
FOR %%P IN (Release x86\Release x64\Release) DO (
  IF EXIST "%ROOT%\BackupSettingsMP\BackupSettingsMP\bin\%%P\BackupSettingsMP.dll" SET DLL=%ROOT%\BackupSettingsMP\BackupSettingsMP\bin\%%P\BackupSettingsMP.dll
)
IF NOT DEFINED DLL SET DLL=..\MPEI\_build\BackupSettingsMP.dll
FOR /F "tokens=*" %%i IN ('..\Tools\Tools\sigcheck.exe /accepteula /nobanner /n "%DLL%"') DO (SET version=%%i)

:: Temp xmp2 file
COPY ..\MPEI\BackupSettings.xmp2 ..\MPEI\BackupSettingsTemp.xmp2

:: Build MPE1
CD ..\MPEI
"%PROGS%\Team MediaPortal\MediaPortal\MPEMaker.exe" BackupSettingsTemp.xmp2 /B /V=%version% /UpdateXML
CD ..\build

:: Cleanup
DEL ..\MPEI\BackupSettingsTemp.xmp2
