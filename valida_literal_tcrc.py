# Validacao: literal mandatorio
    print("Validando campo DESCRICAO_FIS_LITERAL...")
    from pyspark.sql.functions import col, trim
    df_sem_literal = dfCSV.filter(
        (col("DESCRICAO_FIS_LITERAL").isNull()) |
        (trim(col("DESCRICAO_FIS_LITERAL")) == "")
    )
    qtd_sem_literal = df_sem_literal.count()
    if qtd_sem_literal > 0:
        print(f"ERRO: {qtd_sem_literal} registros sem literal preenchido")
        df_sem_literal.show(truncate=False)
        raise RuntimeError(
            f"CSV rejeitado: {qtd_sem_literal} linhas sem DESCRICAO_FIS_LITERAL"
        )
    print(f"Validacao OK: todos os registros possuem literal")
