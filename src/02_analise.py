# %%
from adjustText import adjust_text
import pandas as pd
import sqlalchemy as sa
import matplotlib.pyplot as plt
import seaborn as sns

# %%
with open("partidos.sql", "r") as open_file:
    query = open_file.read()

engine = sa.create_engine("sqlite:///../data/database.db")
df = pd.read_sql_query(query, engine)
df.head()

# %%
plt.figure(dpi=850)

sns.scatterplot(data=df, x="txGenFemininoBR", y="txCorRacaPretaBR")

texts = []

for index, row in df.iterrows():
    x = row['txGenFemininoBR']
    y = row['txCorRacaPretaBR']
    partido = row['SG_PARTIDO']
    texts.append(plt.text(x, y, partido, fontsize=8))
adjust_text(texts, only_move={'points': 'y', 'texts': 'y'}, arrowprops=dict(arrowstyle="->", color='gray', lw=0.5))

plt.grid(True)
plt.title("Partidos: Cor vs Genero - Eleições 2024")
plt.xlabel("Taxa de Mulheres")
plt.ylabel("Taxa de Pessoas Pretas")

plt.xlim(df['txGenFemininoBR'].min() - 0.03, df['txGenFemininoBR'].max() + 0.05)
plt.ylim(df['txCorRacaPretaBR'].min() - 0.03, df['txCorRacaPretaBR'].max() + 0.03)

plt.tight_layout()
# %%
