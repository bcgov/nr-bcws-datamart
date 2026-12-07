CREATE TABLE [dbo].[Weather_Station] (
    [weather_station_guid]           NVARCHAR (MAX)   NULL,
    [station_code]                   BIGINT           NULL,
    [station_status_code]            NVARCHAR (MAX)   NULL,
    [station_status_desc]            NVARCHAR (MAX)   NULL,
    [site_type_code]                 NVARCHAR (MAX)   NULL,
    [site_type_desc]                 NVARCHAR (MAX)   NULL,
    [influencing_aspect_code]        NVARCHAR (MAX)   NULL,
    [influencing_aspect_desc]        NVARCHAR (MAX)   NULL,
    [station_acronym]                NVARCHAR (MAX)   NULL,
    [station_name]                   NVARCHAR (MAX)   NULL,
    [fire_centre_org_unit_ident]     BIGINT           NULL,
    [fire_centre]                    NVARCHAR (MAX)   NULL,
    [zone_org_unit_identifier]       BIGINT           NULL,
    [fire_zone]                      NVARCHAR (MAX)   NULL,
    [installation_timestamp_msec]    DECIMAL (19)     NULL,
    [over_winter_precip_adj_ind]     NVARCHAR (MAX)   NULL,
    [latitude]                       FLOAT (53)       NULL,
    [longitude]                      FLOAT (53)       NULL,
    [location_geometry]              [sys].[geometry] NULL,
    [elevation_m]                    INT              NULL,
    [influencing_slope]              SMALLINT         NULL,
    [windspeed_adjustment_height]    NVARCHAR (MAX)   NULL,
    [windspeed_adjustment_roughness] REAL             NULL,
    [last_updated_timestamp_msec]    DECIMAL (19)     NULL
);


GO

