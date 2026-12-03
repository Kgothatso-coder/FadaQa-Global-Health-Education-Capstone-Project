import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

# Load your already-cleaned dataset
df = clean_conutry_data.csv")

sns.set_theme(style="whitegrid")
fig, axes = plt.subplots(2, 2, figsize=(15, 11))
fig.suptitle("Global Health & Well-being Visualizations", fontsize=15, fontweight="bold")

# 1. Top 10 & Bottom 10 Life Expectancy
le_df = df.dropna(subset=["Life expectancy"])
mean_le = le_df["Life expectancy"].mean()
comb_le = pd.concat([
    le_df.nlargest(10, "Life expectancy"),
    le_df.nsmallest(10, "Life expectancy"),
]).sort_values("Life expectancy")

colors_le = ["#2b8cbe" if x >= mean_le else "#d95f02" for x in comb_le["Life expectancy"]]
axes[0, 0].barh(comb_le["Country"], comb_le["Life expectancy"], color=colors_le)
axes[0, 0].axvline(mean_le, color="black", linestyle="--", linewidth=1, label=f"Mean ({mean_le:.1f} yrs)")
axes[0, 0].set_title("Highest & Lowest Life Expectancy (Top/Bottom 10)")
axes[0, 0].set_xlabel("Life Expectancy (Years)")
axes[0, 0].legend()

# 2. Top 10 Maternal Mortality Ratio
mm_df = (
    df.dropna(subset=["Maternal mortality ratio"])
    .nlargest(10, "Maternal mortality ratio")
    .sort_values("Maternal mortality ratio")
)
axes[0, 1].barh(mm_df["Country"], mm_df["Maternal mortality ratio"], color="#c51b8a")
axes[0, 1].set_title("Top 10 Maternal Mortality Ratios")
axes[0, 1].set_xlabel("Maternal Deaths per 100,000 Live Births")

# 3. Physicians per Thousand vs. Life Expectancy
scatter_df = df.dropna(subset=["Physicians per thousand", "Life expectancy"])
sns.regplot(
    data=scatter_df,
    x="Physicians per thousand",
    y="Life expectancy",
    ax=axes[1, 0],
    scatter_kws={"alpha": 0.65, "s": 35, "color": "#1b9e77"},
    line_kws={"color": "#d95f02"},
)
axes[1, 0].set_title("Physicians per Thousand vs. Life Expectancy")
axes[1, 0].set_xlabel("Physicians per 1,000 People")
axes[1, 0].set_ylabel("Life Expectancy (Years)")

# 4. Top 10 Infant Mortality
im_df = (
    df.dropna(subset=["Infant mortality"])
    .nlargest(10, "Infant mortality")
    .sort_values("Infant mortality")
)
axes[1, 1].barh(im_df["Country"], im_df["Infant mortality"], color="#7570b3")
axes[1, 1].set_title("Top 10 Infant Mortality Rates")
axes[1, 1].set_xlabel("Infant Deaths per 1,000 Live Births")

plt.tight_layout(rect=[0, 0, 1, 0.96])
plt.savefig("wellness_charts.png", dpi=200)

# Example: Out-of-pocket health expenditure distribution
oop_col = "Out of pocket health expenditure"  # update if renamed in your cleaned CSV
oop_df = df.dropna(subset=[oop_col])

plt.figure(figsize=(8, 5))
sns.histplot(oop_df[oop_col], bins=18, kde=True, color="#7570b3")
plt.axvline(
    oop_df[oop_col].median(),
    color="black",
    linestyle="--",
    linewidth=1,
    label=f"Median ({oop_df[oop_col].median():.1f}%)",
)
plt.title("Variation in Out-of-Pocket Health Expenditure Across Countries")
plt.xlabel("Out-of-Pocket Health Expenditure (%)")
plt.ylabel("Number of Countries")
plt.legend()
plt.tight_layout()
plt.savefig("out_of_pocket_expenditure.png", dpi=200)
plt.show()
