import pandas as pd
import geopandas as gpd


geo_df = gpd.read_file("gn_UA_tess.geojson")


geo_df = geo_df.to_crs(epsg=3035)
geo_df['area_km2'] = geo_df.geometry.area / 10**6

area_lookup = geo_df[['geonameid', 'area_km2']]

control_df = pd.read_csv("control_latest_2022.csv")

merged_df = control_df.merge(area_lookup, on='geonameid', how='left')

# 5. Calculate Total Russian Control per Day
# Filter for status = 'RU' (Russian)
# You could also include 'CONTESTED' depending on your definition of "loss"
ru_occupied = merged_df[merged_df['status'] == 'RU']

# Group by date and sum the area
daily_stats = ru_occupied.groupby('date')['area_km2'].sum().reset_index()

print(daily_stats)

