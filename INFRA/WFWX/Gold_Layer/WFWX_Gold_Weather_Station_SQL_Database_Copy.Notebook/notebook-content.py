# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {}
# META }

# CELL ********************

# ---------------------------------------------------------------------------------
# Create weather station staging table in SQL Database
# ---------------------------------------------------------------------------------
from pyspark.sql.functions import col, concat, lit
from notebookutils import mssparkutils

# 1. Pull data from your raw Warehouse
df_warehouse = spark.read.table("FOR_WF_DEV.WFWX_Gold_Warehouse.dbo.WEATHER_STATION")

# 2. Build the WKT Point string and add as a column to warehouse table read in previous step
df_spatial = df_warehouse.withColumn(
    "WKT_Point", 
    concat(lit("POINT("), col("Longitude").cast("string"), lit(" "), col("Latitude").cast("string"), lit(")"))
)

# 3. Securely grab the Power BI/Fabric DB token via Python. 
db_token = mssparkutils.credentials.getToken("pbi")

# 4. Define connection parameters. Connection information can be found in SQL Database settings in workspace
server = "abjnw3ynhwfevmbw2nuf4nm23q-4pj4gmw6tfievkaxet3rl6dn5m.database.fabric.microsoft.com"
database = "WFWX_Gold_SQL_Database-826a9d7d-1f53-4197-94c2-ca42e906db6a"
base_url = f"jdbc:sqlserver://{server}:1433;databaseName={database};encrypt=true;trustServerCertificate=false"

# 5. Create staging table with pseudo point column
df_spatial.write \
    .format("jdbc") \
    .option("url", base_url) \
    .option("driver", "com.microsoft.sqlserver.jdbc.SQLServerDriver") \
    .option("accessToken", db_token) \
    .option("dbtable", "dbo.WeatherStationsStaging") \
    .option("packetSize", "4096") \
    .option("batchsize", "1000") \
    .option("isolationLevel", "READ_COMMITTED") \
    .mode("overwrite") \
    .save()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# ---------------------------------------------------------------------------------
# Create weather station table with geometry column in SQL Database and populate
#  with data from dbo.WeatherStationsStaging staging table.
# ---------------------------------------------------------------------------------
from pyspark.sql.functions import col, concat, lit
from notebookutils import mssparkutils

# 1. Securely grab the Power BI/Fabric DB token via Python. 
db_token = mssparkutils.credentials.getToken("pbi")

# 2. Define connection parameters. Connection information can be found in SQL Database settings in workspace
server = "abjnw3ynhwfevmbw2nuf4nm23q-4pj4gmw6tfievkaxet3rl6dn5m.database.fabric.microsoft.com"
database = "WFWX_Gold_SQL_Database-826a9d7d-1f53-4197-94c2-ca42e906db6a"
base_url = f"jdbc:sqlserver://{server}:1433;databaseName={database};encrypt=true;trustServerCertificate=false"

# 4. Create DDL statement and execute using a secured token-based approach
driver_manager = spark._sc._gateway.jvm.java.sql.DriverManager

# Construct properties collection for Java
props = spark._sc._gateway.jvm.java.util.Properties()
props.setProperty("accessToken", db_token)

conn = driver_manager.getConnection(f"{base_url}", props)
stmt = conn.createStatement()

# Define T_SQL Statement to create table with geometry column, populate with data, and create spatial index
tsql_batch = """
IF OBJECT_ID('dbo.Weather_Station', 'U') IS NOT NULL DROP TABLE dbo.Weather_Station;

CREATE TABLE [dbo].[Weather_Station](
	[weather_station_guid] [nvarchar](max) NULL,
	[station_code] [bigint] NULL,
	[station_status_code] [nvarchar](max) NULL,
	[station_status_desc] [nvarchar](max) NULL,
	[site_type_code] [nvarchar](max) NULL,
	[site_type_desc] [nvarchar](max) NULL,
	[influencing_aspect_code] [nvarchar](max) NULL,
	[influencing_aspect_desc] [nvarchar](max) NULL,
	[station_acronym] [nvarchar](max) NULL,
	[station_name] [nvarchar](max) NULL,
	[fire_centre_org_unit_ident] [bigint] NULL,
	[fire_centre] [nvarchar](max) NULL,
	[zone_org_unit_identifier] [bigint] NULL,
	[fire_zone] [nvarchar](max) NULL,
	[installation_timestamp_msec] [decimal](19, 0) NULL,
	[over_winter_precip_adj_ind] [nvarchar](max) NULL,
	[latitude] [float] NULL,
	[longitude] [float] NULL,
    [location_geometry] GEOMETRY, 
	[elevation_m] [int] NULL,
	[influencing_slope] [smallint] NULL,
	[windspeed_adjustment_height] [nvarchar](max) NULL,
	[windspeed_adjustment_roughness] [real] NULL,
	[last_updated_timestamp_msec] [decimal](19, 0) NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY];

INSERT INTO dbo.Weather_Station (
    weather_station_guid,
    station_code,
    station_status_code,
    station_status_desc,
    site_type_code,
    site_type_desc,
    influencing_aspect_code,
	influencing_aspect_desc,
    station_acronym,
    station_name,
    fire_centre_org_unit_ident,
	fire_centre,
    zone_org_unit_identifier,
	fire_zone,
    installation_timestamp_msec,
    over_winter_precip_adj_ind,
    latitude,
    longitude,
    location_geometry, 
    elevation_m,
    influencing_slope,
    windspeed_adjustment_height,
    windspeed_adjustment_roughness,
    last_updated_timestamp_msec
)
SELECT weather_station_guid,
	   station_code,
	   station_status_code,
	   station_status_desc,
	   site_type_code,
	   site_type_desc,
	   influencing_aspect_code,
	   influencing_aspect_desc,
	   station_acronym,
	   station_name,
	   fire_centre_org_unit_ident,
	   fire_centre,
	   zone_org_unit_identifier,
	   fire_zone,
	   installation_timestamp_msec,
	   over_winter_precip_adj_ind,
	   latitude,
	   longitude,
       geometry::STGeomFromText(WKT_Point, 4326), 
	   elevation_m,
	   influencing_slope,
	   windspeed_adjustment_height,
	   windspeed_adjustment_roughness,
	   last_updated_timestamp_msec
FROM dbo.WeatherStationsStaging;

CREATE SPATIAL INDEX IX_Weather_Station_SpatialLocation
ON dbo.Weather_Station (location_geometry)
USING GEOMETRY_AUTO_GRID;

DROP TABLE [dbo].[WeatherStationsStaging];
"""

stmt.execute(tsql_batch)
stmt.close()
conn.close()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
