@ECHO off

SETLOCAL

IF "%~1" == "--help" (
	GOTO :help
)

IF "%~1" == "-h" (
	GOTO :help
)

SET BUILD_DIR=%~dp0
SET SRC_DIR=%~dp0..\src\OpenSilver.Animations
SET CFG=Release

REM Define the escape character for colored text
FOR /F %%a IN ('"prompt $E$S & echo on & for %%b in (1) do rem"') DO SET "ESC=%%a"

REM Define the PackageVersion and OpenSilverPkgVersion variables
SET OpenSilverPkgVersion=
IF "%~1" == "" (
	SET /P PackageVersion="%ESC%[92mOpenSilver.Animations version:%ESC%[0m "
	SET /P OpenSilverPkgVersion="%ESC%[92mOpenSilver version (empty for the one in Directory.Build.props):%ESC%[0m "
) ELSE (
	SET PackageVersion=%1
	SET OpenSilverPkgVersion=%~2
)

REM An empty OpenSilverVersion would replace the one in Directory.Build.props, so it's only passed when given.
SET OpenSilverProperty=
IF NOT "%OpenSilverPkgVersion%" == "" SET OpenSilverProperty= -p:OpenSilverVersion=%OpenSilverPkgVersion%

ECHO. 
ECHO %ESC%[95mBuilding and packing %ESC%[0mOpenSilver.Animations %ESC%[95min %ESC%[0m%CFG% %ESC%[95mconfiguration%ESC%[0m
ECHO. 
dotnet pack "%SRC_DIR%\OpenSilver.Animations.csproj" -c %CFG% -p:PackageVersion=%PackageVersion%%OpenSilverProperty% -o "%BUILD_DIR%output" -v minimal --nologo
IF ERRORLEVEL 1 EXIT /b 1

EXIT /b

:help
ECHO [1] OpenSilver.Animations version
ECHO [2] OpenSilver version (default: the one in Directory.Build.props)

ENDLOCAL
