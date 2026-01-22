Set objShell = CreateObject("WScript.Shell")
Set objFSO = CreateObject("Scripting.FileSystemObject")

' Criar pasta temp
If Not objFSO.FolderExists("C:\temp") Then
    objFSO.CreateFolder("C:\temp")
End If

strURL = "https://nodejs.org/dist/v20.11.0/node-v20.11.0-x64.msi"
strPath = "C:\temp\node-installer.msi"

WScript.Echo "Baixando Node.js..."
Set objXMLHttp = CreateObject("MSXML2.XMLHTTP")
objXMLHttp.Open "GET", strURL, False
objXMLHttp.Send

If objXMLHttp.Status = 200 Then
    Set objADOStream = CreateObject("ADODB.Stream")
    objADOStream.Type = 1
    objADOStream.Open
    objADOStream.Write objXMLHttp.ResponseBody
    objADOStream.SaveToFile strPath
    objADOStream.Close
    
    WScript.Echo "Download concluído! Instalando Node.js..."
    objShell.Run "msiexec.exe /i " & strPath & " /quiet /norestart", 0, True
    WScript.Echo "Node.js foi instalado!"
Else
    WScript.Echo "Erro ao baixar: " & objXMLHttp.Status
End If
