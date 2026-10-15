@ECHO OFF
SETLOCAL EnableDelayedExpansion

:: -------------------------------------------------------
:: Simple Maven Wrapper for Windows
:: Downloads Maven 3.9.6 if not already cached
:: -------------------------------------------------------

SET "BASE_DIR=%~dp0"
SET "PROPS_FILE=%BASE_DIR%.mvn\wrapper\maven-wrapper.properties"

:: Verify the properties file exists
IF NOT EXIST "%PROPS_FILE%" (
    ECHO ERROR: Cannot find %PROPS_FILE%
    EXIT /B 1
)

:: Read distributionUrl from properties file
FOR /F "tokens=1,* delims==" %%A IN (%PROPS_FILE%) DO (
    IF "%%A"=="distributionUrl" SET "DIST_URL=%%B"
)

:: Derive filename and cache dir
FOR %%F IN ("%DIST_URL%") DO SET "DIST_ZIP_NAME=%%~nxF"
FOR %%F IN ("%DIST_URL%") DO SET "DIST_NAME=%%~nF"
SET "CACHE_DIR=%USERPROFILE%\.m2\wrapper\dists\%DIST_NAME%"
SET "MAVEN_HOME=%CACHE_DIR%\apache-maven-3.9.6"

:: Download if Maven is not cached
IF NOT EXIST "%MAVEN_HOME%\bin\mvn.cmd" (
    ECHO Downloading Apache Maven from:
    ECHO   %DIST_URL%
    ECHO Please wait...
    MKDIR "%CACHE_DIR%" 2>NUL
    SET "ZIP_PATH=%CACHE_DIR%\%DIST_ZIP_NAME%"
    powershell -NoProfile -Command "& { $ProgressPreference='SilentlyContinue'; Invoke-WebRequest -Uri '%DIST_URL%' -OutFile '%CACHE_DIR%\%DIST_ZIP_NAME%' }"
    IF NOT EXIST "%CACHE_DIR%\%DIST_ZIP_NAME%" (
        ECHO ERROR: Download failed. Check internet connection.
        EXIT /B 1
    )
    powershell -NoProfile -Command "& { Expand-Archive -Path '%CACHE_DIR%\%DIST_ZIP_NAME%' -DestinationPath '%CACHE_DIR%' -Force }"
    DEL /Q "%CACHE_DIR%\%DIST_ZIP_NAME%"
    ECHO Maven downloaded successfully.
)

:: Find Java
IF "%JAVA_HOME%"=="" (
    FOR /F "tokens=*" %%J IN ('where java 2^>NUL') DO (
        SET "JAVA_EXE=%%J"
    )
) ELSE (
    SET "JAVA_EXE=%JAVA_HOME%\bin\java.exe"
)

IF "%JAVA_EXE%"=="" (
    ECHO ERROR: Java not found. Set JAVA_HOME or add java.exe to PATH.
    EXIT /B 1
)

:: Run Maven
SET "M2_HOME=%MAVEN_HOME%"
"%MAVEN_HOME%\bin\mvn.cmd" %*
EXIT /B %ERRORLEVEL%
