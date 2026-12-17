"""Capstone: VHR valuation summary.

Pulls together the valuation evidence for ValueHub Retail (VHR) and builds:
  * a "football field" chart of valuation methods vs the share price
  * a simple single-stage DCF check, with a WACC x growth sensitivity table
  * a WACC comparison using the assumed beta vs the historical beta from the R section

Run from the repo root:  python 06_capstone/capstone_analysis.py
Data is fictional classroom content.
"""
from pathlib import Path
import sqlite3

import matplotlib.pyplot as plt
import pandas as pd

HERE = Path(__file__).resolve().parent
DB = HERE.parent / "data" / "vhr_peers.db"
OUT = HERE / "outputs"
OUT.mkdir(exist_ok=True)

VHR_BLUE, GREY = "#257de0", "#b5b5b5"
HISTORICAL_BETA = 0.543   # from 03_r/vhr_returns_analysis.R

con = sqlite3.connect(DB)
val = pd.read_sql_query(
    "SELECT * FROM Scenario_Valuation_Matrix WHERE Ticker='VHR' AND Year='2025'", con
).iloc[0]
fs = pd.read_sql_query(
    "SELECT * FROM Financial_Statements WHERE Ticker='VHR' AND Year='2025'", con
).iloc[0]
wacc_in = pd.read_sql_query(
    "SELECT * FROM Valuation_Assumptions WHERE Ticker='VHR'", con
).iloc[0]
con.close()

val = val.drop(["Ticker", "Company_Name", "Implied_Recommendation"]).astype(float)
fs = fs.drop(["Ticker"]).astype(float)
wacc_in = wacc_in.drop(["Ticker", "Company_Name"]).astype(float)

price = val["Current_Share_Price"]

# ---- 1. Football field --------------------------------------------------------
methods = pd.Series({
    "DCF": val["DCF_Value_per_Share"],
    "EV/EBITDA (peer 7.0x)": val["EV_EBITDA_Implied_Value"],
    "P/E (peer 12.0x)": val["P_E_Implied_Value"],
    "P/B (peer 1.32x)": val["P_B_Implied_Value"],
    "Blended target": val["Target_Price"],
})

fig, ax = plt.subplots(figsize=(9, 4.2))
ax.barh(["Scenario range\n(bear to bull)"], [val["Bull_Target_Price"] - val["Bear_Target_Price"]],
        left=val["Bear_Target_Price"], color=VHR_BLUE, alpha=0.35, height=0.5)
for label, x in [("Bear", val["Bear_Target_Price"]), ("Bull", val["Bull_Target_Price"])]:
    ax.text(x, 0.32, f"{label} R{x:.2f}", ha="center", fontsize=9)
ax.scatter(methods.values, methods.index, color=VHR_BLUE, s=70, zorder=3)
for name, v in methods.items():
    ax.text(v + 0.8, name, f"R{v:.2f}", va="center", fontsize=9)
ax.axvline(price, color="black", linestyle="--", linewidth=1.2)
ax.text(price + 0.5, 3.5, f"Share price R{price:.2f}", ha="left", va="center", fontsize=9)
ax.set_xlim(20, 70)
ax.set_title("VHR FY2025 valuation: most methods sit above the share price", loc="left")
ax.set_xlabel("Value per share (R)")
ax.spines[["top", "right"]].set_visible(False)
ax.grid(axis="x", color="#e6e6e6")
plt.tight_layout()
plt.savefig(OUT / "valuation_football_field.png", dpi=150)
plt.close()

# ---- 2. WACC: assumed beta vs historical beta ---------------------------------
def wacc(beta):
    ke = wacc_in["Risk_Free"] + beta * wacc_in["Equity_Risk_Premium"]
    d = wacc_in["Target_Debt_to_Cap"]
    return ke, (1 - d) * ke + d * wacc_in["AfterTax_Cost_of_Debt"]

rows = []
for label, beta in [("Assumed beta", wacc_in["Beta"]), ("Historical beta (R)", HISTORICAL_BETA)]:
    ke, w = wacc(beta)
    rows.append({"Case": label, "Beta": round(beta, 2), "Cost_of_Equity": round(ke, 4),
                 "WACC": round(w, 4)})
wacc_table = pd.DataFrame(rows)

# ---- 3. Simple single-stage DCF check ------------------------------------------
# Value per share = [FCFF x (1 + g) / (WACC - g) - net debt] / shares
fcff, net_debt, shares = fs["FCFF"], fs["Net_Debt"], fs["Shares_Outstanding_m"] * 1e3  # R'000 / '000 shares


def value_per_share(w, g):
    return (fcff * (1 + g) / (w - g) - net_debt) / shares


wacc_table["Simple_DCF_Value"] = [round(value_per_share(w, wacc_in["Terminal_Growth"]), 2)
                                  for w in wacc_table["WACC"]]
wacc_table["Upside_vs_Price"] = (wacc_table["Simple_DCF_Value"] / price - 1).round(3)
wacc_table.to_csv(OUT / "wacc_beta_comparison.csv", index=False)

waccs = [0.10, 0.11, 0.12, 0.1245, 0.13]
growths = [0.03, 0.04, 0.05]
sens = pd.DataFrame({f"g = {g:.0%}": [value_per_share(w, g) for w in waccs] for g in growths},
                    index=[f"WACC {w:.2%}" for w in waccs]).round(2)
sens.to_csv(OUT / "dcf_sensitivity.csv")

# ---- 4. Print a summary ----------------------------------------------------------
print(f"Share price: R{price:.2f}")
print(f"Blended target: R{val['Target_Price']:.2f}  (base upside {val['Base_Upside_Pct']:.1f}%)")
print(f"Bear / Bull: R{val['Bear_Target_Price']:.2f} / R{val['Bull_Target_Price']:.2f}\n")
print(wacc_table.to_string(index=False))
print("\nSimple DCF sensitivity (R per share):")
print(sens.to_string())
