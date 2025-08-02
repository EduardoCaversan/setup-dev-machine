@echo off
setlocal enabledelayedexpansion

:: Diretório temporário de downloads
set "TEMP_DIR=%~dp0downloads"
mkdir "%TEMP_DIR%" >nul 2>&1

echo ========================================
echo  Verificando e instalando ferramentas de desenvolvimento
echo ========================================

:: Verifica se curl está disponível
where curl >nul 2>&1
if %errorlevel% NEQ 0 (
    echo [ERRO] curl não encontrado. Instale uma versão do Windows com suporte ou adicione curl ao PATH.
    pause
    exit /b 1
)

:: --- 1. Git ---
where git >nul 2>&1
if %errorlevel%==0 (
    echo [OK] Git já está instalado.
) else (
    echo [INSTALANDO] Git...
    curl -L -o "%TEMP_DIR%\git.exe" https://github.com/git-for-windows/git/releases/latest/download/Git-2.45.1-64-bit.exe || exit /b
    start /wait "" "%TEMP_DIR%\git.exe" /VERYSILENT
)

:: --- 2. NVM ---
where nvm >nul 2>&1
if %errorlevel%==0 (
    echo [OK] NVM já está instalado.
) else (
    echo [INSTALANDO] NVM...
    curl -L -o "%TEMP_DIR%\nvm-setup.exe" https://github.com/coreybutler/nvm-windows/releases/latest/download/nvm-setup.exe || exit /b
    start /wait "" "%TEMP_DIR%\nvm-setup.exe" /SILENT
)

:: Atualiza o PATH da sessão atual para NVM funcionar agora
set "NVM_HOME=%ProgramFiles%\nvm"
set "NVM_SYMLINK=%SystemDrive%\Program Files\nodejs"
set "PATH=%NVM_HOME%;%NVM_SYMLINK%;%PATH%"

:: --- 3. Node.js 18 ---
nvm list | findstr /I "18.20.2" >nul
if %errorlevel%==0 (
    echo [OK] Node.js 18.20.2 já está instalado.
) else (
    echo [INSTALANDO] Node.js 18.20.2...
    call nvm install 18.20.2
    call nvm use 18.20.2
)

:: --- 4. Angular CLI ---
npm list -g @angular/cli >nul 2>&1
if %errorlevel%==0 (
    echo [OK] Angular CLI já está instalado.
) else (
    echo [INSTALANDO] Angular CLI...
    call npm install -g @angular/cli
)

:: --- 5. Visual Studio Code ---
where code >nul 2>&1
if %errorlevel%==0 (
    echo [OK] VS Code já está instalado.
) else (
    echo [INSTALANDO] VS Code...
    curl -L -o "%TEMP_DIR%\vscode.exe" https://code.visualstudio.com/sha/download?build=stable&os=win32-x64-user || exit /b
    start /wait "" "%TEMP_DIR%\vscode.exe" /VERYSILENT /MERGETASKS=!runcode
)

:: --- 6. .NET SDK 8.0 ---
dotnet --list-sdks | findstr 8.0 >nul
if %errorlevel%==0 (
    echo [OK] .NET SDK 8.0 já está instalado.
) else (
    echo [INSTALANDO] .NET SDK 8.0...
    curl -L -o "%TEMP_DIR%\dotnet-sdk.exe" https://download.visualstudio.microsoft.com/download/pr/4acdc6fa-c7b4-4e6c-9ce4-dca3f557da10/9fe7e4d82ab5c7745f72bcffcb86e93c/dotnet-sdk-8.0.100-win-x64.exe || exit /b
    start /wait "" "%TEMP_DIR%\dotnet-sdk.exe" /quiet /norestart
)

:: --- 7. JDK 17 (ANTES do Android SDK!) ---
java -version 2>&1 | findstr "17" >nul
if %errorlevel%==0 (
    echo [OK] JDK 17 já está instalado.
) else (
    echo [INSTALANDO] JDK 17 (interação necessária)...
    curl -L -o "%TEMP_DIR%\jdk17.exe" https://download.oracle.com/java/17/latest/jdk-17_windows-x64_bin.exe || exit /b
    start "" "%TEMP_DIR%\jdk17.exe"
)

:: --- 8. Dart SDK ---
if exist "%ProgramFiles%\Dart\dart-sdk\bin\dart.exe" (
    echo [OK] Dart SDK já está instalado.
) else (
    echo [INSTALANDO] Dart SDK...
    curl -L -o "%TEMP_DIR%\dart-sdk.zip" https://storage.googleapis.com/dart-archive/channels/stable/release/latest/sdk/dartsdk-windows-x64-release.zip || exit /b
    mkdir "%ProgramFiles%\Dart" >nul 2>&1
    powershell -Command "Expand-Archive -Force -Path '%TEMP_DIR%\dart-sdk.zip' -DestinationPath '%ProgramFiles%\Dart'"
)

:: Atualiza PATH local e persistente para Dart
set "PATH=%ProgramFiles%\Dart\dart-sdk\bin;%PATH%"
setx PATH "%ProgramFiles%\Dart\dart-sdk\bin;%PATH%"

:: --- 9. FVM ---
if exist "%USERPROFILE%\.pub-cache\bin\fvm.bat" (
    echo [OK] FVM já está instalado.
) else (
    echo [INSTALANDO] FVM...
    call dart pub global activate fvm
    set "PATH=%USERPROFILE%\.pub-cache\bin;%PATH%"
    setx PATH "%USERPROFILE%\.pub-cache\bin;%PATH%"
)

:: --- 10. Flutter via FVM ---
fvm list | findstr 3.24.0 >nul
if %errorlevel%==0 (
    echo [OK] Flutter 3.24.0 já está instalado.
) else (
    echo [INSTALANDO] Flutter 3.24.0 via FVM...
    call fvm install 3.24.0
    call fvm global 3.24.0
)

:: --- 11. Android SDK ---
if exist "%TEMP_DIR%\android-sdk\platform-tools" (
    echo [OK] Android SDK já está configurado.
) else (
    echo [INSTALANDO] Android SDK...
    curl -L -o "%TEMP_DIR%\cmdtools.zip" https://dl.google.com/android/repository/commandlinetools-win-10406996_latest.zip || exit /b
    mkdir "%TEMP_DIR%\android-sdk\cmdline-tools\latest" >nul 2>&1
    powershell -Command "Expand-Archive -Force -Path '%TEMP_DIR%\cmdtools.zip' -DestinationPath '%TEMP_DIR%\android-sdk\cmdline-tools\latest'"
    setx ANDROID_SDK_ROOT "%TEMP_DIR%\android-sdk"
    set "ANDROID_SDK_ROOT=%TEMP_DIR%\android-sdk"
    call "%ANDROID_SDK_ROOT%\cmdline-tools\latest\bin\sdkmanager.bat" --licenses
    call "%ANDROID_SDK_ROOT%\cmdline-tools\latest\bin\sdkmanager.bat" "platform-tools" "platforms;android-35" "build-tools;35.0.0"
)

:: --- 12. SQL Server ---
where sqlservr >nul 2>&1
if %errorlevel%==0 (
    echo [OK] SQL Server já está instalado.
) else (
    echo [INSTALANDO] SQL Server (interação necessária)...
    curl -L -o "%TEMP_DIR%\sql-installer.exe" https://go.microsoft.com/fwlink/?linkid=866658 || exit /b
    call "%TEMP_DIR%\sql-installer.exe"
)

:: --- 13. SSMS ---
where ssms >nul 2>&1
if %errorlevel%==0 (
    echo [OK] SSMS já está instalado.
) else (
    echo [INSTALANDO] SQL Server Management Studio...
    curl -L -o "%TEMP_DIR%\ssms.exe" https://aka.ms/ssmsfullsetup || exit /b
    start /wait "" "%TEMP_DIR%\ssms.exe" /install /quiet /norestart
)

:: Finalização
echo.
echo ========================================
echo Instalação concluída!
echo Reinicie o PC para aplicar todas as variáveis de ambiente.
echo ========================================
pause
endlocal
