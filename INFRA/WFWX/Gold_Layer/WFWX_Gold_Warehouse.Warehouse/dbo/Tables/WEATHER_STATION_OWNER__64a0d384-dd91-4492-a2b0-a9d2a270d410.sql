CREATE TABLE [dbo].[WEATHER_STATION_OWNER__64a0d384-dd91-4492-a2b0-a9d2a270d410] (
    [WEATHER_STATION_OWNER_GUID] VARCHAR (8000) NULL,
    [OWNER_NAME]                 VARCHAR (8000) NULL,
    [OWNER_DISPLAY_NAME]         VARCHAR (8000) NULL,
    [DESCRIPTION]                VARCHAR (8000) NULL,
    [DISPLAY_ORDER]              SMALLINT       NULL,
    [OWNER_COMMENT]              VARCHAR (8000) NULL,
    [CREATE_USER]                VARCHAR (8000) NULL,
    [CREATE_DATE]                DATETIME2 (6)  NULL,
    [UPDATE_USER]                VARCHAR (8000) NULL,
    [UPDATE_DATE]                DATETIME2 (6)  NULL,
    [EFFECTIVE_DATE]             DATETIME2 (6)  NULL,
    [EXPIRY_DATE]                DATETIME2 (6)  NULL
);


GO