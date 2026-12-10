CREATE TABLE [dbo].[WeatherStationsStaging] (
    [WEATHER_STATION_GUID]           NVARCHAR (MAX) NULL,
    [STATION_STATUS_CODE]            NVARCHAR (MAX) NULL,
    [STATION_STATUS_DESC]            NVARCHAR (MAX) NULL,
    [STATION_CODE]                   BIGINT         NULL,
    [STATION_ACRONYM]                NVARCHAR (MAX) NULL,
    [STATION_NAME]                   NVARCHAR (MAX) NULL,
    [SITE_TYPE_CODE]                 NVARCHAR (MAX) NULL,
    [SITE_TYPE_DESC]                 NVARCHAR (MAX) NULL,
    [INFLUENCING_ASPECT_CODE]        NVARCHAR (MAX) NULL,
    [INFLUENCING_ASPECT_DESC]        NVARCHAR (MAX) NULL,
    [FIRE_CENTRE_ORG_UNIT_IDENT]     BIGINT         NULL,
    [FIRE_CENTRE]                    NVARCHAR (MAX) NULL,
    [ZONE_ORG_UNIT_IDENTIFIER]       BIGINT         NULL,
    [FIRE_ZONE]                      NVARCHAR (MAX) NULL,
    [OVER_WINTER_PRECIP_ADJ_IND]     NVARCHAR (MAX) NULL,
    [PLUVIO_SNOW_GUAGE_IND]          NVARCHAR (MAX) NULL,
    [LATITUDE]                       FLOAT (53)     NULL,
    [LONGITUDE]                      FLOAT (53)     NULL,
    [ELEVATION_M]                    INT            NULL,
    [INFLUENCING_SLOPE]              SMALLINT       NULL,
    [WINDSPEED_ADJUSTMENT_HEIGHT]    NVARCHAR (MAX) NULL,
    [WINDSPEED_ADJUSTMENT_ROUGHNESS] REAL           NULL,
    [INSTALLATION_TIMESTAMP_MSEC]    DECIMAL (19)   NULL,
    [LAST_UPDATED_TIMESTAMP_MSEC]    DECIMAL (19)   NULL,
    [WKT_Point]                      NVARCHAR (MAX) NULL
);


GO

