; "Open in Evigcode" shell verbs for folders, folder backgrounds, and drives.
; HKCU matches installer currentUser scope. %V = clicked path.
; NoWorkingDirectory keeps Explorer from overriding %V (System32 on Drive).

!macro NSIS_HOOK_POSTINSTALL
  WriteRegStr HKCU "Software\Classes\Directory\shell\OpenInEvigcode" "" "Open in Evigcode"
  WriteRegStr HKCU "Software\Classes\Directory\shell\OpenInEvigcode" "Icon" '"$INSTDIR\evigcode.exe",0'
  WriteRegStr HKCU "Software\Classes\Directory\shell\OpenInEvigcode" "NoWorkingDirectory" ""
  WriteRegStr HKCU "Software\Classes\Directory\shell\OpenInEvigcode\command" "" '"$INSTDIR\evigcode.exe" "%V"'

  WriteRegStr HKCU "Software\Classes\Directory\Background\shell\OpenInEvigcode" "" "Open in Evigcode"
  WriteRegStr HKCU "Software\Classes\Directory\Background\shell\OpenInEvigcode" "Icon" '"$INSTDIR\evigcode.exe",0'
  WriteRegStr HKCU "Software\Classes\Directory\Background\shell\OpenInEvigcode" "NoWorkingDirectory" ""
  WriteRegStr HKCU "Software\Classes\Directory\Background\shell\OpenInEvigcode\command" "" '"$INSTDIR\evigcode.exe" "%V"'

  WriteRegStr HKCU "Software\Classes\Drive\shell\OpenInEvigcode" "" "Open in Evigcode"
  WriteRegStr HKCU "Software\Classes\Drive\shell\OpenInEvigcode" "Icon" '"$INSTDIR\evigcode.exe",0'
  WriteRegStr HKCU "Software\Classes\Drive\shell\OpenInEvigcode" "NoWorkingDirectory" ""
  WriteRegStr HKCU "Software\Classes\Drive\shell\OpenInEvigcode\command" "" '"$INSTDIR\evigcode.exe" "%V"'
!macroend

!macro NSIS_HOOK_POSTUNINSTALL
  DeleteRegKey HKCU "Software\Classes\Directory\shell\OpenInEvigcode"
  DeleteRegKey HKCU "Software\Classes\Directory\Background\shell\OpenInEvigcode"
  DeleteRegKey HKCU "Software\Classes\Drive\shell\OpenInEvigcode"
!macroend
