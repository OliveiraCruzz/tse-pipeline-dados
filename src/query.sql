WITH tb_cand AS (

    SELECT  SQ_CANDIDATO,
             SG_UF,
             DS_CARGO,
             SG_PARTIDO,
             NM_PARTIDO,
             DT_NASCIMENTO,
             DS_GENERO,
             DS_GRAU_INSTRUCAO,
             DS_ESTADO_CIVIL,
             DS_COR_RACA,
             DS_OCUPACAO

    FROM tb_candidaturas
),

tb_total_bens AS (

    SELECT SQ_CANDIDATO,
        sum(cast(replace( VR_BEM_CANDIDATO, ',', '.') as DECIMAL(15,10))) AS total_bens
    
    FROM tb_bens
    
    GROUP BY 1

)

SELECT * FROM tb_total_bens
