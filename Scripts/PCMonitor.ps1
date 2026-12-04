$Data = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
$Json = Invoke-RestMethod "http://localhost:8085/data.json" -ErrorAction SilentlyContinue
function Get-AllNodes($n) { $n; foreach ($c in $n.Children) { Get-AllNodes $c } }

$Righe = Get-AllNodes $Json | Where-Object { $_.Value -and $_.Type } | ForEach-Object {
"$Data;$($_.Type);$($_.Text);$($_.Value)"
}

if ($Righe) {
$Righe | Add-Content $LogFile -Encoding UTF8
} else {
"$Data;Errore;Connessione;Nessun dato letto" | Add-Content $LogFile -Encoding UTF8
}
$Data = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
$Json = Invoke-RestMethod "http://localhost:8085/data.json" -ErrorAction SilentlyContinue
function Get-AllNodes($n) { $n; foreach ($c in $n.Children) { Get-AllNodes $c } }

$Righe = Get-AllNodes $Json | Where-Object { $_.Value -and $_.Type } | ForEach-Object {
"$Data;$($_.Type);$($_.Text);$($_.Value)"
}

if ($Righe) {
$Righe | Add-Content $LogFile -Encoding UTF8
} else {
"$Data;Errore;Connessione;Nessun dato letto" | Add-Content $LogFile -Encoding UTF8
}
