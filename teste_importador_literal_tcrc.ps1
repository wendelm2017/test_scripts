$ok=0;$fail=0
Write-Host "=== TESTE IMPORTADOR - VALIDACAO LITERAL ===" -ForegroundColor Cyan
Write-Host ""
# Cenario 1: CSV com todos os literais preenchidos
$csv1 = @(
@{TCRC="050000";EVENTO="100011";LITERAL="NP-POST BAND CPRA VI"}
@{TCRC="070000";EVENTO="100011";LITERAL="NP-POST BAND SAQUE"}
@{TCRC="69EPRI";EVENTO="100017";LITERAL="NP-PARC EMISSOR PRIN"}
)
$sem=@($csv1|Where-Object{$null -eq $_.LITERAL -or $_.LITERAL.Trim() -eq ""})
if($sem.Count -eq 0){Write-Host "OK C1: CSV valido - todos com literal" -ForegroundColor Green;$ok++}else{Write-Host "FAIL C1: deveria ser valido" -ForegroundColor Red;$fail++}
# Cenario 2: CSV com 1 literal NULL
$csv2 = @(
@{TCRC="050000";EVENTO="100011";LITERAL="NP-POST BAND CPRA VI"}
@{TCRC="070000";EVENTO="100011";LITERAL=$null}
@{TCRC="69EPRI";EVENTO="100017";LITERAL="NP-PARC EMISSOR PRIN"}
)
$sem=@($csv2|Where-Object{$null -eq $_.LITERAL -or $_.LITERAL.Trim() -eq ""})
if($sem.Count -eq 1){Write-Host "OK C2: Rejeitou 1 registro sem literal (NULL)" -ForegroundColor Green;$ok++}else{Write-Host "FAIL C2: esperado 1 rejeitado, veio $($sem.Count)" -ForegroundColor Red;$fail++}
# Cenario 3: CSV com 1 literal vazio
$csv3 = @(
@{TCRC="050000";EVENTO="100011";LITERAL="NP-POST BAND CPRA VI"}
@{TCRC="070000";EVENTO="100011";LITERAL=""}
@{TCRC="69EPRI";EVENTO="100017";LITERAL="NP-PARC EMISSOR PRIN"}
)
$sem=@($csv3|Where-Object{$null -eq $_.LITERAL -or $_.LITERAL.Trim() -eq ""})
if($sem.Count -eq 1){Write-Host "OK C3: Rejeitou 1 registro sem literal (vazio)" -ForegroundColor Green;$ok++}else{Write-Host "FAIL C3: esperado 1 rejeitado, veio $($sem.Count)" -ForegroundColor Red;$fail++}
# Cenario 4: CSV com literal so espacos
$csv4 = @(
@{TCRC="050000";EVENTO="100011";LITERAL="NP-POST BAND CPRA VI"}
@{TCRC="070000";EVENTO="100011";LITERAL="   "}
)
$sem=@($csv4|Where-Object{$null -eq $_.LITERAL -or $_.LITERAL.Trim() -eq ""})
if($sem.Count -eq 1){Write-Host "OK C4: Rejeitou 1 registro com literal so espacos" -ForegroundColor Green;$ok++}else{Write-Host "FAIL C4: esperado 1 rejeitado, veio $($sem.Count)" -ForegroundColor Red;$fail++}
# Cenario 5: CSV inteiro sem literal
$csv5 = @(
@{TCRC="050000";EVENTO="100011";LITERAL=$null}
@{TCRC="070000";EVENTO="100011";LITERAL=""}
@{TCRC="69EPRI";EVENTO="100017";LITERAL="   "}
)
$sem=@($csv5|Where-Object{$null -eq $_.LITERAL -or $_.LITERAL.Trim() -eq ""})
if($sem.Count -eq 3){Write-Host "OK C5: Rejeitou CSV inteiro (3 sem literal)" -ForegroundColor Green;$ok++}else{Write-Host "FAIL C5: esperado 3 rejeitados, veio $($sem.Count)" -ForegroundColor Red;$fail++}
# Cenario 6: CSV vazio
$csv6 = @()
$sem=@($csv6|Where-Object{$null -eq $_.LITERAL -or $_.LITERAL.Trim() -eq ""})
if($sem.Count -eq 0){Write-Host "OK C6: CSV vazio - nenhum rejeitado" -ForegroundColor Green;$ok++}else{Write-Host "FAIL C6: esperado 0 rejeitados" -ForegroundColor Red;$fail++}
# Cenario 7: Todos os 7 TCRCs da Q5 preenchidos
$csv7 = @(
@{TCRC="050000";EVENTO="100011";LITERAL="NP-POST BAND CPRA VI"}
@{TCRC="050055";EVENTO="100011";LITERAL="NP-A FAT BX SUSP COR"}
@{TCRC="070000";EVENTO="100011";LITERAL="NP-POST BAND SAQUE"}
@{TCRC="070002";EVENTO="100011";LITERAL="NP-SAQUE TECBAN"}
@{TCRC="070055";EVENTO="100011";LITERAL="NP-A FAT BX SUSP COR"}
@{TCRC="690028";EVENTO="100391";LITERAL="NP-ESTOQ CTR PARC LO"}
@{TCRC="69EPRI";EVENTO="100017";LITERAL="NP-PARC EMISSOR PRIN"}
)
$sem=@($csv7|Where-Object{$null -eq $_.LITERAL -or $_.LITERAL.Trim() -eq ""})
if($sem.Count -eq 0){Write-Host "OK C7: Todos 7 TCRCs Q5 validos" -ForegroundColor Green;$ok++}else{Write-Host "FAIL C7: deveria ser valido" -ForegroundColor Red;$fail++}
Write-Host ""
Write-Host "$ok OK | $fail FAIL" -ForegroundColor $(if($fail -eq 0){"Green"}else{"Red"})
