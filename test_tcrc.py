python -c "
import pandas as pd
ft4 = pd.DataFrame([
{'ID':'T01','TCRC':'050000','EVT':'100011','LIT':'NP-POST BAND CPRA VI','VAL':150},
{'ID':'T02','TCRC':'050000','EVT':'100011','LIT':'NP-A FAT BX SUSP COR','VAL':200},
{'ID':'T03','TCRC':'070000','EVT':'100011','LIT':'NP-POST BAND SAQUE','VAL':500},
{'ID':'T04','TCRC':'69EPRI','EVT':'100017','LIT':'NP-PARC EMISSOR PRIN','VAL':1200},
{'ID':'T05','TCRC':'050000','EVT':'100011','LIT':None,'VAL':300},
{'ID':'T06','TCRC':'050000','EVT':'100011','LIT':'','VAL':75},
{'ID':'T07','TCRC':'999999','EVT':'100011','LIT':'NP-INEXISTENTE','VAL':50},
{'ID':'T08','TCRC':'070002','EVT':'100011','LIT':'NP-SAQUE TECBAN','VAL':800},
{'ID':'T09','TCRC':'690028','EVT':'100391','LIT':'NP-ESTOQ CTR PARC LO','VAL':450},
{'ID':'T10','TCRC':'070055','EVT':'100011','LIT':'NP-A FAT BX SUSP COR','VAL':90}
])
tcrc = pd.DataFrame([
{'TC':'050000','EV':'100011','LT':'NP-POST BAND CPRA VI','CLS':'VISTA_BAND'},
{'TC':'050000','EV':'100011','LT':'NP-A FAT BX SUSP COR','CLS':'VISTA_SUSP'},
{'TC':'070000','EV':'100011','LT':'NP-POST BAND SAQUE','CLS':'SAQUE_BAND'},
{'TC':'070002','EV':'100011','LT':'NP-SAQUE TECBAN','CLS':'SAQUE_TECBAN'},
{'TC':'690028','EV':'100391','LT':'NP-ESTOQ CTR PARC LO','CLS':'PARC_SEM_JUROS'},
{'TC':'69EPRI','EV':'100017','LT':'NP-PARC EMISSOR PRIN','CLS':'PARC_COM_JUROS'},
{'TC':'070055','EV':'100011','LT':'NP-A FAT BX SUSP COR','CLS':'VISTA_SUSP_70'}
])
antigo=pd.merge(ft4,tcrc,left_on=['TCRC','EVT'],right_on=['TC','EV'],how='left')
novo=pd.merge(ft4,tcrc,left_on=['TCRC','EVT','LIT'],right_on=['TC','EV','LT'],how='left')
print('=== COMPARATIVO ===')
print(f'JOIN ANTIGO: {len(antigo)} linhas (DUPLICA)')
print(f'JOIN NOVO:   {len(novo)} linhas (CORRETO)')
print()
ok=0
fail=0
r=novo.set_index('ID')
for id,cls in [('T01','VISTA_BAND'),('T02','VISTA_SUSP'),('T03','SAQUE_BAND'),('T04','PARC_COM_JUROS'),('T08','SAQUE_TECBAN'),('T09','PARC_SEM_JUROS'),('T10','VISTA_SUSP_70')]:
 v=r.loc[id,'CLS']
 if v==cls: print(f'OK {id}: {cls}');ok+=1
 else: print(f'FAIL {id}: esperado={cls} atual={v}');fail+=1
for id in ['T05','T06','T07']:
 v=r.loc[id,'CLS']
 if pd.isna(v) or v=='': print(f'OK {id}: sem classificacao (esperado)');ok+=1
 else: print(f'FAIL {id}: deveria ser null, veio {v}');fail+=1
print(f'\n{ok} OK | {fail} FAIL')
"
```

Cobre todos os cenários:
```
T01: Match compra à vista bandeira
T02: Mesmo TCRC+EVENTO, literal diferente
T03: Saque bandeira
T04: Parcelada com juros
T05: Literal NULL
T06: Literal vazio
T07: TCRC inexistente
T08: Saque TECBAN
T09: Parcelada sem juros
T10: TCRC diferente mesmo literal
