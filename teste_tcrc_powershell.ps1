$ft4 = @(
@{ID="T01";TCRC="050000";EVT="100011";LIT="NP-POST BAND CPRA VI"}
@{ID="T02";TCRC="050000";EVT="100011";LIT="NP-A FAT BX SUSP COR"}
@{ID="T03";TCRC="070000";EVT="100011";LIT="NP-POST BAND SAQUE"}
@{ID="T04";TCRC="69EPRI";EVT="100017";LIT="NP-PARC EMISSOR PRIN"}
@{ID="T05";TCRC="050000";EVT="100011";LIT=$null}
@{ID="T06";TCRC="050000";EVT="100011";LIT=""}
@{ID="T07";TCRC="999999";EVT="100011";LIT="NP-INEXISTENTE"}
@{ID="T08";TCRC="070002";EVT="100011";LIT="NP-SAQUE TECBAN"}
@{ID="T09";TCRC="690028";EVT="100391";LIT="NP-ESTOQ CTR PARC LO"}
@{ID="T10";TCRC="070055";EVT="100011";LIT="NP-A FAT BX SUSP COR"}
)
$tcrc = @(
@{TC="050000";EV="100011";LT="NP-POST BAND CPRA VI";CLS="VISTA_BAND"}
@{TC="050000";EV="100011";LT="NP-A FAT BX SUSP COR";CLS="VISTA_SUSP"}
@{TC="070000";EV="100011";LT="NP-POST BAND SAQUE";CLS="SAQUE_BAND"}
@{TC="070002";EV="100011";LT="NP-SAQUE TECBAN";CLS="SAQUE_TECBAN"}
@{TC="690028";EV="100391";LT="NP-ESTOQ CTR PARC LO";CLS="PARC_SEM_JUROS"}
@{TC="69EPRI";EV="100017";LT="NP-PARC EMISSOR PRIN";CLS="PARC_COM_JUROS"}
@{TC="070055";EV="100011";LT="NP-A FAT BX SUSP COR";CLS="VISTA_SUSP_70"}
)
$ok=0;$fail=0;$antigo=0
foreach($f in $ft4){foreach($t in $tcrc){if($f.TCRC -eq $t.TC -and $f.EVT -eq $t.EV){$antigo++}}}
Write-Host "=== COMPARATIVO ===" -ForegroundColor Cyan
Write-Host "JOIN ANTIGO (sem literal): $antigo matches (DUPLICA)" -ForegroundColor Red
$novo=0
foreach($f in $ft4){foreach($t in $tcrc){if($f.TCRC -eq $t.TC -and $f.EVT -eq $t.EV -and $f.LIT -eq $t.LT){$novo++}}}
Write-Host "JOIN NOVO (com literal):   $novo matches (CORRETO)" -ForegroundColor Green
Write-Host ""
$expect=@{T01="VISTA_BAND";T02="VISTA_SUSP";T03="SAQUE_BAND";T04="PARC_COM_JUROS";T08="SAQUE_TECBAN";T09="PARC_SEM_JUROS";T10="VISTA_SUSP_70"}
foreach($f in $ft4){$cls=$null;foreach($t in $tcrc){if($f.TCRC -eq $t.TC -and $f.EVT -eq $t.EV -and $f.LIT -eq $t.LT){$cls=$t.CLS;break}};if($expect.ContainsKey($f.ID)){if($cls -eq $expect[$f.ID]){Write-Host "OK $($f.ID): $cls" -ForegroundColor Green;$ok++}else{Write-Host "FAIL $($f.ID): esperado=$($expect[$f.ID]) atual=$cls" -ForegroundColor Red;$fail++}}else{if($null -eq $cls -or $cls -eq ""){Write-Host "OK $($f.ID): sem classificacao (esperado)" -ForegroundColor Green;$ok++}else{Write-Host "FAIL $($f.ID): deveria ser null, veio $cls" -ForegroundColor Red;$fail++}}}
Write-Host ""
Write-Host "$ok OK | $fail FAIL" -ForegroundColor $(if($fail -eq 0){"Green"}else{"Red"})
