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
),
tb_info_completa_cand AS (
     SELECT t1.*,
            COALESCE(t2.total_bens, 0) AS total_bens
     FROM tb_cand AS t1
     LEFT JOIN tb_total_bens AS t2
     ON t1.SQ_CANDIDATO = t2.SQ_CANDIDATO
),
tb_group_uf AS (
     SELECT 
        SG_PARTIDO,
        NM_PARTIDO,
        SG_UF,
        AVG(CASE WHEN DS_GENERO = 'FEMININO' THEN 1 ELSE 0 END) AS txGenFeminino,
        SUM(CASE WHEN DS_GENERO = 'FEMININO' THEN 1 ELSE 0 END) AS totalGenFeminino,
        AVG(CASE WHEN DS_COR_RACA = 'PRETA' THEN 1 ELSE 0 END) AS  txCorRacaPreta,
        AVG(CASE WHEN DS_COR_RACA = 'BRANCA' THEN 1 ELSE 0 END) AS  txCorRacaBranca,
        SUM(CASE WHEN DS_COR_RACA = 'PRETA' THEN 1 ELSE 0 END) AS totalCorRacaPreta,
        SUM(CASE WHEN DS_COR_RACA = 'BRANCA' THEN 1 ELSE 0 END) AS totalCorRacaBranca,
        SUM(CASE WHEN DS_COR_RACA IN ('PRETA','PARDA') THEN 1 ELSE 0 END) AS txCorRacaPretaParda,
        AVG(CASE WHEN DS_COR_RACA IN ('PRETA','PARDA') THEN 1 ELSE 0 END) AS totalCorRacaPretaParda,
        count(*) AS total_candidaturas

FROM tb_info_completa_cand AS t1
GROUP BY 1,2,3

),

tb_all AS (
    SELECT
        SG_PARTIDO,
        NM_PARTIDO,
            SUM(CASE WHEN SG_UF = 'AL' THEN txGenFeminino ELSE 0 END) AS txGenFemininoAL,
            SUM(CASE WHEN SG_UF = 'AM' THEN txGenFeminino ELSE 0 END) AS txGenFemininoAM,
            SUM(CASE WHEN SG_UF = 'AP' THEN txGenFeminino ELSE 0 END) AS txGenFemininoAP,
            SUM(CASE WHEN SG_UF = 'BA' THEN txGenFeminino ELSE 0 END) AS txGenFemininoBA,
            SUM(CASE WHEN SG_UF = 'CE' THEN txGenFeminino ELSE 0 END) AS txGenFemininoCE,
            SUM(CASE WHEN SG_UF = 'ES' THEN txGenFeminino ELSE 0 END) AS txGenFemininoES,
            SUM(CASE WHEN SG_UF = 'GO' THEN txGenFeminino ELSE 0 END) AS txGenFemininoGO,
            SUM(CASE WHEN SG_UF = 'MA' THEN txGenFeminino ELSE 0 END) AS txGenFemininoMA,
            SUM(CASE WHEN SG_UF = 'MG' THEN txGenFeminino ELSE 0 END) AS txGenFemininoMG,
            SUM(CASE WHEN SG_UF = 'MS' THEN txGenFeminino ELSE 0 END) AS txGenFemininoMS,
            SUM(CASE WHEN SG_UF = 'MT' THEN txGenFeminino ELSE 0 END) AS txGenFemininoMT,
            SUM(CASE WHEN SG_UF = 'PA' THEN txGenFeminino ELSE 0 END) AS txGenFemininoPA,
            SUM(CASE WHEN SG_UF = 'PB' THEN txGenFeminino ELSE 0 END) AS txGenFemininoPB,
            SUM(CASE WHEN SG_UF = 'PE' THEN txGenFeminino ELSE 0 END) AS txGenFemininoPE,
            SUM(CASE WHEN SG_UF = 'PI' THEN txGenFeminino ELSE 0 END) AS txGenFemininoPI,
            SUM(CASE WHEN SG_UF = 'PR' THEN txGenFeminino ELSE 0 END) AS txGenFemininoPR,
            SUM(CASE WHEN SG_UF = 'RJ' THEN txGenFeminino ELSE 0 END) AS txGenFemininoRJ,
            SUM(CASE WHEN SG_UF = 'RN' THEN txGenFeminino ELSE 0 END) AS txGenFemininoRN,
            SUM(CASE WHEN SG_UF = 'RO' THEN txGenFeminino ELSE 0 END) AS txGenFemininoRO,
            SUM(CASE WHEN SG_UF = 'RR' THEN txGenFeminino ELSE 0 END) AS txGenFemininoRR,
            SUM(CASE WHEN SG_UF = 'RS' THEN txGenFeminino ELSE 0 END) AS txGenFemininoRS,
            SUM(CASE WHEN SG_UF = 'SC' THEN txGenFeminino ELSE 0 END) AS txGenFemininoSC,
            SUM(CASE WHEN SG_UF = 'SE' THEN txGenFeminino ELSE 0 END) AS txGenFemininoSE,
            SUM(CASE WHEN SG_UF = 'SP' THEN txGenFeminino ELSE 0 END) AS txGenFemininoSP,
            SUM(CASE WHEN SG_UF = 'TO' THEN txGenFeminino ELSE 0 END) AS txGenFemininoTO,
            1.0 * SUM(totalGenFeminino) / SUM(total_candidaturas) AS txGenFemininoBR,
    
            SUM(CASE WHEN SG_UF = 'AL' THEN txCorRacaPreta ELSE 0 END) AS txCorRacaPretaAL,
            SUM(CASE WHEN SG_UF = 'AM' THEN txCorRacaPreta ELSE 0 END) AS txCorRacaPretaAM,
            SUM(CASE WHEN SG_UF = 'AP' THEN txCorRacaPreta ELSE 0 END) AS txCorRacaPretaAP,
            SUM(CASE WHEN SG_UF = 'BA' THEN txCorRacaPreta ELSE 0 END) AS txCorRacaPretaBA,
            SUM(CASE WHEN SG_UF = 'CE' THEN txCorRacaPreta ELSE 0 END) AS txCorRacaPretaCE,
            SUM(CASE WHEN SG_UF = 'ES' THEN txCorRacaPreta ELSE 0 END) AS txCorRacaPretaES,
            SUM(CASE WHEN SG_UF = 'GO' THEN txCorRacaPreta ELSE 0 END) AS txCorRacaPretaGO,
            SUM(CASE WHEN SG_UF = 'MA' THEN txCorRacaPreta ELSE 0 END) AS txCorRacaPretaMA,
            SUM(CASE WHEN SG_UF = 'MG' THEN txCorRacaPreta ELSE 0 END) AS txCorRacaPretaMG,
            SUM(CASE WHEN SG_UF = 'MS' THEN txCorRacaPreta ELSE 0 END) AS txCorRacaPretaMS,
            SUM(CASE WHEN SG_UF = 'MT' THEN txCorRacaPreta ELSE 0 END) AS txCorRacaPretaMT,
            SUM(CASE WHEN SG_UF = 'PA' THEN txCorRacaPreta ELSE 0 END) AS txCorRacaPretaPA,
            SUM(CASE WHEN SG_UF = 'PB' THEN txCorRacaPreta ELSE 0 END) AS txCorRacaPretaPB,
            SUM(CASE WHEN SG_UF = 'PE' THEN txCorRacaPreta ELSE 0 END) AS txCorRacaPretaPE,
            SUM(CASE WHEN SG_UF = 'PI' THEN txCorRacaPreta ELSE 0 END) AS txCorRacaPretaPI,
            SUM(CASE WHEN SG_UF = 'PR' THEN txCorRacaPreta ELSE 0 END) AS txCorRacaPretaPR,
            SUM(CASE WHEN SG_UF = 'RJ' THEN txCorRacaPreta ELSE 0 END) AS txCorRacaPretaRJ,
            SUM(CASE WHEN SG_UF = 'RN' THEN txCorRacaPreta ELSE 0 END) AS txCorRacaPretaRN,
            SUM(CASE WHEN SG_UF = 'RO' THEN txCorRacaPreta ELSE 0 END) AS txCorRacaPretaRO,
            SUM(CASE WHEN SG_UF = 'RR' THEN txCorRacaPreta ELSE 0 END) AS txCorRacaPretaRR,
            SUM(CASE WHEN SG_UF = 'RS' THEN txCorRacaPreta ELSE 0 END) AS txCorRacaPretaRS,
            SUM(CASE WHEN SG_UF = 'SC' THEN txCorRacaPreta ELSE 0 END) AS txCorRacaPretaSC,
            SUM(CASE WHEN SG_UF = 'SE' THEN txCorRacaPreta ELSE 0 END) AS txCorRacaPretaSE,
            SUM(CASE WHEN SG_UF = 'SP' THEN txCorRacaPreta ELSE 0 END) AS txCorRacaPretaSP,
            SUM(CASE WHEN SG_UF = 'TO' THEN txCorRacaPreta ELSE 0 END) AS txCorRacaPretaTO,
            1.0 * SUM(totalCorRacaPreta) / SUM(total_candidaturas) AS txCorRacaPretaBR,
    
            SUM(CASE WHEN SG_UF = 'AL' THEN txCorRacaBranca ELSE 0 END) AS txCorRacaBrancaAL,
            SUM(CASE WHEN SG_UF = 'AM' THEN txCorRacaBranca ELSE 0 END) AS txCorRacaBrancaAM,
            SUM(CASE WHEN SG_UF = 'AP' THEN txCorRacaBranca ELSE 0 END) AS txCorRacaBrancaAP,
            SUM(CASE WHEN SG_UF = 'BA' THEN txCorRacaBranca ELSE 0 END) AS txCorRacaBrancaBA,
            SUM(CASE WHEN SG_UF = 'CE' THEN txCorRacaBranca ELSE 0 END) AS txCorRacaBrancaCE,
            SUM(CASE WHEN SG_UF = 'ES' THEN txCorRacaBranca ELSE 0 END) AS txCorRacaBrancaES,
            SUM(CASE WHEN SG_UF = 'GO' THEN txCorRacaBranca ELSE 0 END) AS txCorRacaBrancaGO,
            SUM(CASE WHEN SG_UF = 'MA' THEN txCorRacaBranca ELSE 0 END) AS txCorRacaBrancaMA,
            SUM(CASE WHEN SG_UF = 'MG' THEN txCorRacaBranca ELSE 0 END) AS txCorRacaBrancaMG,
            SUM(CASE WHEN SG_UF = 'MS' THEN txCorRacaBranca ELSE 0 END) AS txCorRacaBrancaMS,
            SUM(CASE WHEN SG_UF = 'MT' THEN txCorRacaBranca ELSE 0 END) AS txCorRacaBrancaMT,
            SUM(CASE WHEN SG_UF = 'PA' THEN txCorRacaBranca ELSE 0 END) AS txCorRacaBrancaPA,
            SUM(CASE WHEN SG_UF = 'PB' THEN txCorRacaBranca ELSE 0 END) AS txCorRacaBrancaPB,
            SUM(CASE WHEN SG_UF = 'PE' THEN txCorRacaBranca ELSE 0 END) AS txCorRacaBrancaPE,
            SUM(CASE WHEN SG_UF = 'PI' THEN txCorRacaBranca ELSE 0 END) AS txCorRacaBrancaPI,
            SUM(CASE WHEN SG_UF = 'PR' THEN txCorRacaBranca ELSE 0 END) AS txCorRacaBrancaPR,
            SUM(CASE WHEN SG_UF = 'RJ' THEN txCorRacaBranca ELSE 0 END) AS txCorRacaBrancaRJ,
            SUM(CASE WHEN SG_UF = 'RN' THEN txCorRacaBranca ELSE 0 END) AS txCorRacaBrancaRN,
            SUM(CASE WHEN SG_UF = 'RO' THEN txCorRacaBranca ELSE 0 END) AS txCorRacaBrancaRO,
            SUM(CASE WHEN SG_UF = 'RR' THEN txCorRacaBranca ELSE 0 END) AS txCorRacaBrancaRR,
            SUM(CASE WHEN SG_UF = 'RS' THEN txCorRacaBranca ELSE 0 END) AS txCorRacaBrancaRS,
            SUM(CASE WHEN SG_UF = 'SC' THEN txCorRacaBranca ELSE 0 END) AS txCorRacaBrancaSC,
            SUM(CASE WHEN SG_UF = 'SE' THEN txCorRacaBranca ELSE 0 END) AS txCorRacaBrancaSE,
            SUM(CASE WHEN SG_UF = 'SP' THEN txCorRacaBranca ELSE 0 END) AS txCorRacaBrancaSP,
            SUM(CASE WHEN SG_UF = 'TO' THEN txCorRacaBranca ELSE 0 END) AS txCorRacaBrancaTO,
            1.0 * SUM(totalCorRacaBranca) / SUM(total_candidaturas) AS txCorRacaBrancaTotalBR,

            SUM(CASE WHEN SG_UF = 'AL' THEN txCorRacaPretaParda ELSE 0 END) AS txCorRacaPretaPardaAL,
            SUM(CASE WHEN SG_UF = 'AM' THEN txCorRacaPretaParda ELSE 0 END) AS txCorRacaPretaPardaAM,
            SUM(CASE WHEN SG_UF = 'AP' THEN txCorRacaPretaParda ELSE 0 END) AS txCorRacaPretaPardaAP,
            SUM(CASE WHEN SG_UF = 'BA' THEN txCorRacaPretaParda ELSE 0 END) AS txCorRacaPretaPardaBA,
            SUM(CASE WHEN SG_UF = 'CE' THEN txCorRacaPretaParda ELSE 0 END) AS txCorRacaPretaPardaCE,
            SUM(CASE WHEN SG_UF = 'ES' THEN txCorRacaPretaParda ELSE 0 END) AS txCorRacaPretaPardaES,
            SUM(CASE WHEN SG_UF = 'GO' THEN txCorRacaPretaParda ELSE 0 END) AS txCorRacaPretaPardaGO,
            SUM(CASE WHEN SG_UF = 'MA' THEN txCorRacaPretaParda ELSE 0 END) AS txCorRacaPretaPardaMA,
            SUM(CASE WHEN SG_UF = 'MG' THEN txCorRacaPretaParda ELSE 0 END) AS txCorRacaPretaPardaMG,
            SUM(CASE WHEN SG_UF = 'MS' THEN txCorRacaPretaParda ELSE 0 END) AS txCorRacaPretaPardaMS,
            SUM(CASE WHEN SG_UF = 'MT' THEN txCorRacaPretaParda ELSE 0 END) AS txCorRacaPretaPardaMT,
            SUM(CASE WHEN SG_UF = 'PA' THEN txCorRacaPretaParda ELSE 0 END) AS txCorRacaPretaPardaPA,
            SUM(CASE WHEN SG_UF = 'PB' THEN txCorRacaPretaParda ELSE 0 END) AS txCorRacaPretaPardaPB,
            SUM(CASE WHEN SG_UF = 'PE' THEN txCorRacaPretaParda ELSE 0 END) AS txCorRacaPretaPardaPE,
            SUM(CASE WHEN SG_UF = 'PI' THEN txCorRacaPretaParda ELSE 0 END) AS txCorRacaPretaPardaPI,
            SUM(CASE WHEN SG_UF = 'PR' THEN txCorRacaPretaParda ELSE 0 END) AS txCorRacaPretaPardaPR,
            SUM(CASE WHEN SG_UF = 'RJ' THEN txCorRacaPretaParda ELSE 0 END) AS txCorRacaPretaPardaRJ,
            SUM(CASE WHEN SG_UF = 'RN' THEN txCorRacaPretaParda ELSE 0 END) AS txCorRacaPretaPardaRN,
            SUM(CASE WHEN SG_UF = 'RO' THEN txCorRacaPretaParda ELSE 0 END) AS txCorRacaPretaPardaRO,
            SUM(CASE WHEN SG_UF = 'RR' THEN txCorRacaPretaParda ELSE 0 END) AS txCorRacaPretaPardaRR,
            SUM(CASE WHEN SG_UF = 'RS' THEN txCorRacaPretaParda ELSE 0 END) AS txCorRacaPretaPardaRS,
            SUM(CASE WHEN SG_UF = 'SC' THEN txCorRacaPretaParda ELSE 0 END) AS txCorRacaPretaPardaSC,
            SUM(CASE WHEN SG_UF = 'SE' THEN txCorRacaPretaParda ELSE 0 END) AS txCorRacaPretaPardaSE,
            SUM(CASE WHEN SG_UF = 'SP' THEN txCorRacaPretaParda ELSE 0 END) AS txCorRacaPretaPardaSP,
            SUM(CASE WHEN SG_UF = 'TO' THEN txCorRacaPretaParda ELSE 0 END) AS txCorRacaPretaPardaTO,
            1.0 * SUM(totalCorRacaPretaParda) / SUM(total_candidaturas) AS txRacaPretaPardaBR,

            SUM(totalGenFeminino) AS totalGenFeminino,
            SUM(totalCorRacaPreta) AS totalCorRacaPreta,
            SUM(totalCorRacaBranca) AS totalCorRacaNaoBranca,
            SUM(totalCorRacaPretaParda) AS totalCorRacaPretaParda,
            SUM(total_Candidaturas) AS total_Candidaturas




FROM tb_group_uf
GROUP BY 1,2
)

SELECT * FROM tb_all