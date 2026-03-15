// =========================================================================
// 1. CONFIGURATION & REGIONS
// =========================================================================

var startDate = '2022-02-02';
var endDate   = '2025-01-21';

// Load Ukraine Regions (Oblasts) from FAO GAUL dataset
var regions = ee.FeatureCollection("FAO/GAUL/2015/level1")
  .filter(ee.Filter.eq('ADM0_NAME', 'Ukraine'));

// =========================================================================
// 2. DATASET PREPARATION (ERA5)
// =========================================================================

// Load ERA5 Hourly. We use the Standard ERA5 (not ERA5-Land) because
// it specifically contains 'mean_sea_level_pressure' which you need.
var era5 = ee.ImageCollection("ECMWF/ERA5/HOURLY")
  .select([
    'temperature_2m',
    'dewpoint_temperature_2m',
    'total_precipitation',
    'u_component_of_wind_10m',
    'v_component_of_wind_10m',
    'mean_sea_level_pressure'
  ])
  .filterDate(startDate, endDate);

// =========================================================================
// 3. PHYSICS & FORMULAS (Hourly Calculations)
// =========================================================================

// Helper function to add calculated bands (Wind Speed, RH, Celsius)
var addVariables = function(image) {

  // 1. Temperature Kelvin -> Celsius
  var tempC = image.select('temperature_2m').subtract(273.15).rename('temp_c');
  var dewC = image.select('dewpoint_temperature_2m').subtract(273.15).rename('dew_c');

  // 2. Wind Speed Magnitude (Pythagoras of U and V vectors)
  var windSpeed = image.select(['u_component_of_wind_10m', 'v_component_of_wind_10m'])
    .pow(2)
    .reduce(ee.Reducer.sum())
    .sqrt()
    .rename('wind_speed_ms');

  // 3. Relative Humidity (August-Roche-Magnus approximation)
  // RH = 100 * exp((17.625 * Td)/(243.04 + Td)) / exp((17.625 * T)/(243.04 + T))
  var rh = ee.Image.constant(100).multiply(
    (ee.Image.constant(17.625).multiply(dewC).divide(ee.Image.constant(243.04).add(dewC))).exp()
    .divide(
      (ee.Image.constant(17.625).multiply(tempC).divide(ee.Image.constant(243.04).add(tempC))).exp()
    )
  ).rename('humidity_relative');

  // 4. Pressure Pa -> hPa
  var slp = image.select('mean_sea_level_pressure').divide(100).rename('slp_hpa');

  // 5. Precip m -> mm
  var precip = image.select('total_precipitation').multiply(1000).rename('precip_mm');

  return image.addBands([tempC, windSpeed, rh, slp, precip]);
};

// Apply math to every hour in the collection
var era5_calc = era5.map(addVariables);

// =========================================================================
// 4. TEMPORAL SQUASHING (Hourly -> Daily)
// =========================================================================

// Create a list of days to iterate over
var numberOfDays = ee.Date(endDate).difference(ee.Date(startDate), 'day');
var daysList = ee.List.sequence(0, numberOfDays.subtract(1));

var dailyImages = ee.ImageCollection.fromImages(
  daysList.map(function(d) {
    var start = ee.Date(startDate).advance(d, 'day');
    var end = start.advance(1, 'day');
    var daily_hourly = era5_calc.filterDate(start, end);

    // --- SQUASHING LOGIC ---
    // Here we choose the correct reducer for each variable type

    var means = daily_hourly.select(['temp_c', 'humidity_relative', 'slp_hpa', 'wind_speed_ms'])
      .reduce(ee.Reducer.mean())
      .rename(['temp_mean', 'humidity_mean', 'slp_mean', 'wind_speed_mean']);

    var maxs = daily_hourly.select(['temp_c', 'wind_speed_ms'])
      .reduce(ee.Reducer.max())
      .rename(['temp_max', 'wind_speed_max']); // Crucial for drones

    var mins = daily_hourly.select(['temp_c'])
      .reduce(ee.Reducer.min())
      .rename(['temp_min']); // Crucial for freezing ground

    var sums = daily_hourly.select(['precip_mm'])
      .reduce(ee.Reducer.sum())
      .rename(['precip_sum']); // Total daily rainfall

    // Combine all stats into one image for this day
    return means.addBands([maxs, mins, sums])
      .set('system:time_start', start.millis())
      .set('date_str', start.format('YYYY-MM-dd'));
  })
);

// =========================================================================
// 5. SPATIAL REDUCTION (Zonal Stats per Region) & EXPORT
// =========================================================================

// Flatten the ImageCollection into a Table (FeatureCollection)
var table = dailyImages.map(function(image) {
  return image.reduceRegions({
    collection: regions,
    reducer: ee.Reducer.mean(), // Average the pixel values across the whole Oblast
    scale: 10000 // 10km resolution (ERA5 is ~30km native, so this is safe)
  }).map(function(f) {
    // Add the date to every row so you can merge them later
    return f.set('date', image.get('date_str'));
  });
}).flatten();

// Remove geometry to make the CSV lighter
var tableOut = table.select([
  'date', 'ADM1_NAME',
  'temp_mean', 'temp_min', 'temp_max',
  'humidity_mean',
  'precip_sum',
  'wind_speed_mean', 'wind_speed_max',
  'slp_mean'
]);

// Export to Google Drive
Export.table.toDrive({
  collection: tableOut,
  description: 'Ukraine_War_Weather_Daily_ERA5',
  fileFormat: 'CSV',
  selectors: [
    'date', 'ADM1_NAME',
    'temp_mean', 'temp_min', 'temp_max',
    'humidity_mean',
    'precip_sum',
    'wind_speed_mean', 'wind_speed_max',
    'slp_mean'
  ]
});

// Print first 100 rows to console for verification
print('Preview of data:', tableOut.limit(100));

Map.centerObject(regions, 6); // Zoom level 6 fits the whole country

// 2. Create a styling image for the outlines
// We paint the polygon edges onto an empty image
var outlines = ee.Image().byte().paint({
  featureCollection: regions,
  color: 1,     // This sets the pixel value to 1 where the line is
  width: 2      // Line width in pixels
});

// 3. Add the Outlines Layer (Blue)
Map.addLayer(outlines, {palette: ['0044FF']}, 'Oblast Boundaries');

// 4. Add a Transparent Fill Layer
// This allows you to click on a region to identify it in the Inspector
Map.addLayer(regions, {color: 'blue', opacity: 0.1}, 'Oblast Fill (Clickable)');
