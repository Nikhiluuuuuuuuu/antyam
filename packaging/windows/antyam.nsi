; Antyam Windows installer (NSIS, per-user, no admin required).
Unicode true
!include "MUI2.nsh"

!define APPNAME "Antyam"
!define VERSION "0.1.0"
!define PUBLISHER "Antyam contributors"
!define EXE "antyam.exe"

Name "${APPNAME} ${VERSION}"
OutFile "..\..\dist\Antyam-Setup-${VERSION}.exe"
InstallDir "$LOCALAPPDATA\Programs\Antyam"
InstallDirRegKey HKCU "Software\Antyam" "InstallDir"
RequestExecutionLevel user
SetCompressor /SOLID lzma

!define MUI_ABORTWARNING
!define MUI_WELCOMEPAGE_TITLE "Welcome to Antyam ${VERSION}"
!define MUI_WELCOMEPAGE_TEXT "Antyam is a fast, premium terminal emulator written in Blood.$\r$\n$\r$\nThis installs Antyam for your user account: shortcuts, PATH, Explorer 'Open Antyam here', and automatic updates. No administrator rights are needed."
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_COMPONENTS
!insertmacro MUI_PAGE_INSTFILES
!define MUI_FINISHPAGE_RUN "$INSTDIR\${EXE}"
!define MUI_FINISHPAGE_RUN_TEXT "Launch Antyam"
!define MUI_FINISHPAGE_LINK "GitHub repository"
!define MUI_FINISHPAGE_LINK_LOCATION "https://github.com/Nikhiluuuuuuuuu/antyam"
!insertmacro MUI_PAGE_FINISH

!insertmacro MUI_LANGUAGE "English"

Section "Antyam (required)" SecMain
    SectionIn RO
    SetOutPath "$INSTDIR"
    File "/oname=${EXE}" "..\..\dist\antyam-windows-x64.exe"
    File "..\..\README.md"
    File "..\..\NOTICE.md"
    File "..\..\LICENSE"
    WriteUninstaller "$INSTDIR\uninstall.exe"

    CreateDirectory "$SMPROGRAMS\Antyam"
    CreateShortcut "$SMPROGRAMS\Antyam\Antyam.lnk" "$INSTDIR\${EXE}" "" "$INSTDIR\${EXE}" 0
    CreateShortcut "$SMPROGRAMS\Antyam\Uninstall Antyam.lnk" "$INSTDIR\uninstall.exe"

    WriteRegStr HKCU "Software\Antyam" "InstallDir" "$INSTDIR"
    WriteRegStr HKCU "Software\Antyam" "Version" "${VERSION}"

    ; Add/Remove Programs (per-user)
    WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\Antyam" "DisplayName" "${APPNAME}"
    WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\Antyam" "DisplayVersion" "${VERSION}"
    WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\Antyam" "Publisher" "${PUBLISHER}"
    WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\Antyam" "InstallLocation" "$INSTDIR"
    WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\Antyam" "DisplayIcon" "$INSTDIR\${EXE},0"
    WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\Antyam" "UninstallString" '"$INSTDIR\uninstall.exe"'
    WriteRegDWORD HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\Antyam" "NoModify" 1
    WriteRegDWORD HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\Antyam" "NoRepair" 1

    ; App Paths so Win+R "antyam" works
    WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\App Paths\antyam.exe" "" "$INSTDIR\${EXE}"
    WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\App Paths\antyam.exe" "Path" "$INSTDIR"

    ; Explorer context menu
    WriteRegStr HKCU "Software\Classes\Directory\shell\Antyam" "" "Open Antyam here"
    WriteRegStr HKCU "Software\Classes\Directory\shell\Antyam" "Icon" "$INSTDIR\${EXE}"
    WriteRegStr HKCU "Software\Classes\Directory\shell\Antyam\command" "" '"$INSTDIR\${EXE}" --dir "%V"'
    WriteRegStr HKCU "Software\Classes\Directory\Background\shell\Antyam" "" "Open Antyam here"
    WriteRegStr HKCU "Software\Classes\Directory\Background\shell\Antyam" "Icon" "$INSTDIR\${EXE}"
    WriteRegStr HKCU "Software\Classes\Directory\Background\shell\Antyam\command" "" '"$INSTDIR\${EXE}" --dir "%V"'

    ; Append install dir to user PATH when missing
    ReadRegStr $0 HKCU "Environment" "Path"
    StrCmp $0 "" path_empty
    WriteRegExpandStr HKCU "Environment" "Path" "$0;$INSTDIR"
    Goto path_done
    path_empty:
    WriteRegExpandStr HKCU "Environment" "Path" "$INSTDIR"
    path_done:
SectionEnd

Section "Desktop shortcut" SecDesktop
    CreateShortcut "$DESKTOP\Antyam.lnk" "$INSTDIR\${EXE}" "" "$INSTDIR\${EXE}" 0
SectionEnd

Section "Uninstall"
    Delete "$INSTDIR\${EXE}"
    Delete "$INSTDIR\README.md"
    Delete "$INSTDIR\NOTICE.md"
    Delete "$INSTDIR\LICENSE"
    Delete "$INSTDIR\uninstall.exe"
    RMDir "$INSTDIR"
    Delete "$SMPROGRAMS\Antyam\Antyam.lnk"
    Delete "$SMPROGRAMS\Antyam\Uninstall Antyam.lnk"
    RMDir "$SMPROGRAMS\Antyam"
    Delete "$DESKTOP\Antyam.lnk"
    DeleteRegKey HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\Antyam"
    DeleteRegKey HKCU "Software\Classes\Directory\shell\Antyam"
    DeleteRegKey HKCU "Software\Classes\Directory\Background\shell\Antyam"
    DeleteRegKey HKCU "Software\Microsoft\Windows\CurrentVersion\App Paths\antyam.exe"
    DeleteRegKey HKCU "Software\Antyam"
SectionEnd
