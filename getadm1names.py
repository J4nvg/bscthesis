import pandas as pd

dataset = pd.read_csv("./data/rus_attack_ukr_infra.csv", sep=";")
acledAdminRegions = dataset["ADMIN1"].unique()

print(acledAdminRegions, len(acledAdminRegions)
      )


