; Startup + chatgpt-windows:// protocol

!macro NSIS_HOOK_POSTINSTALL
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "ChatGPT" '"$INSTDIR\ChatGPT.exe"'
  WriteRegStr HKCU "Software\Classes\chatgpt-windows" "" "URL:ChatGPT"
  WriteRegStr HKCU "Software\Classes\chatgpt-windows" "URL Protocol" ""
  WriteRegStr HKCU "Software\Classes\chatgpt-windows\shell\open\command" "" '"$INSTDIR\ChatGPT.exe" "%1"'
!macroend

!macro NSIS_HOOK_PREUNINSTALL
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "ChatGPT"
  DeleteRegKey HKCU "Software\Classes\chatgpt-windows"
!macroend
