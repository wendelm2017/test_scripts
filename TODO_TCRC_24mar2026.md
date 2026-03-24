# ══════════════════════════════════════════════════════════════
# RESUMÃO — TCRC LITERAL | 23/03/2026
# ══════════════════════════════════════════════════════════════


# ╔═══════════════════════════════════════════════╗
# ║  FEITO HOJE ✅                                ║
# ╚═══════════════════════════════════════════════╝

## 1. BACKEND — Fita4 Vencimentário (Glue Job)
   Repo: batch--curated-eco-cessoes-vencimentario-fita4
   Branch: feature/tcrc-regra-literal-fita4venc
   Arquivo: jb_batch_curated_eco_cessoes_vencimentario_fita4.py

   Alterações:
   - Linha 497: F.col("literal").cast("string").alias("LITERAL_VARCHAR")
   - Linha 510: & (corrigido vírgula → &)
   - Linha 511: (df_fita4_cedidos["LITERAL_VARCHAR"] == df_tcrc["DESCRICAO_FIS_LITERAL"])
   
   Teste: 10 cenários PowerShell — 10 OK | 0 FAIL
   Status: COMMITADO ✅


## 2. FRONTEND — Tela Classificação TCRC (Angular 14)
   Repo: web--contabil-cessao-eco
   Branch: feature/ajuste-front-webcontabil-literal
   Arquivo: detalhe-classificacao.component.ts + .html

   Alterações TS:
   - descricaoFisLiteral: Validators.required adicionado
   - criarChaveTcrc(): literal no lugar de evento na composição da chave

   Alterações HTML:
   - Linha 68: required adicionado no campo descricaoFisLiteral
   
   Status: COMMITADO ✅


## 3. BACKEND — Importador (Glue Job)
   Repo: ing--eco-contabil-cessao-classificacao-tcrc
   Branch: cessao-validação-literal-tcrc
   Arquivo: jb_ing_interno_eco_contabil_cessao_classificacao_tcrc.py

   Alterações:
   - Após linha 248: validação literal mandatório
   - Rejeita CSV inteiro se qualquer linha vier sem DESCRICAO_FIS_LITERAL
   - Print dos registros inválidos + RuntimeError
   - Job cai no except → move arquivo pra /falhas/ → email de alerta
   
   Teste: 7 cenários PowerShell — 7 OK | 0 FAIL
   Status: COMMITADO ✅


# ╔═══════════════════════════════════════════════╗
# ║  PENDENTE AMANHÃ 📋                           ║
# ╚═══════════════════════════════════════════════╝

## 4. PRs — Abrir e aguardar aprovação
   □ PR do Fita4 (backend)
   □ PR do Front (Angular)
   □ PR do Importador (backend)


## 5. TCRCs "65" — Remover RC (Reason Code)
   Os TCRCs tipo "65" (indicados pelo OCC) são só TC, sem RC.
   Hoje o TCRC_MONTADO concatena TC + RC:
     F.concat(F.col("codigo_transacao"), F.col("reason_code")).alias("TCRC_MONTADO")
   
   Para os "65", o RC não deve entrar.
   
   PERGUNTAR PRO TIME:
   □ Quais TCRCs específicos são "65 sem RC"?
   □ É pra ignorar o RC na montagem do TCRC_MONTADO?
   □ Ou o RC vem vazio/zero e concatena normalmente?
   □ Onde essa lógica precisa mudar? (Fita4? Acelerados? Todos?)
   
   POSSÍVEL IMPLEMENTAÇÃO:
   - Se RC = null ou vazio para TC "65":
     F.when(F.col("codigo_transacao") == "65", F.col("codigo_transacao"))
      .otherwise(F.concat(F.col("codigo_transacao"), F.col("reason_code")))
      .alias("TCRC_MONTADO")
   
   - Ou se for uma lista de TCs sem RC:
     lista_sem_rc = ["65", ...]
     F.when(F.col("codigo_transacao").isin(lista_sem_rc), F.col("codigo_transacao"))
      .otherwise(F.concat(F.col("codigo_transacao"), F.col("reason_code")))
      .alias("TCRC_MONTADO")


## 6. Elves — Validação dos outros jobs
   Elves vai validar amanhã:
   □ Acelerados — where "tcrc" → where "tcrc" and "literal"
   □ Recompra — where "tcrc" → where "tcrc" and "literal"
   □ Confirmar se a lógica é igual ao Fita4 (JOIN com literal)


## 7. Testes no Glue Dev
   □ Rodar Fita4 alterado no Glue dev
   □ Rodar Importador alterado no Glue dev
   □ Validar que CSV com literal processa corretamente
   □ Validar que CSV sem literal é rejeitado


## 8. Q10 e Q11 — Mudanças de filtros
   Ainda não implementados:
   □ Q10 Creli: LIKE '%CRELI%' → valores explícitos
   □ Q11 Rotativo: reorganização dos filtros tipo_financiamento


# ╔═══════════════════════════════════════════════╗
# ║  MAPA COMPLETO DAS 5 PONTAS                  ║
# ╚═══════════════════════════════════════════════╝

   PONTA              │ STATUS          │ RESPONSÁVEL
   ────────────────────┼─────────────────┼────────────
   1. Tela (front)     │ ✅ FEITO        │ Wendel
   2. Importador       │ ✅ FEITO        │ Wendel
   3. Fita4 (diário)   │ ✅ FEITO        │ Wendel
   4. Recompra         │ ⏳ Elves valida │ Elves
   5. Acelerados       │ ⏳ Elves valida │ Elves


# ╔═══════════════════════════════════════════════╗
# ║  STACK TRABALHADA HOJE                        ║
# ╚═══════════════════════════════════════════════╝

   Python/PySpark (Glue Jobs)
   Angular 14/TypeScript (Frontend)
   AWS Glue, DynamoDB, S3, Athena
   Azure DevOps (repos, branches)
   PowerShell (testes)
