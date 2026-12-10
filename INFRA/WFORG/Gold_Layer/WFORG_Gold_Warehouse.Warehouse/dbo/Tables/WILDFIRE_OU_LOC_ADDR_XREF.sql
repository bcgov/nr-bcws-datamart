CREATE TABLE [dbo].[WILDFIRE_OU_LOC_ADDR_XREF] (
    [WILDFIRE_OU_LOC_ADDR_XREF_GUID] VARCHAR (8000) NULL,
    [WILDFIRE_OU_LOCATION_GUID]      VARCHAR (8000) NULL,
    [WILDFIRE_OU_LOC_ADDRESS_GUID]   VARCHAR (8000) NULL,
    [EFFECTIVE_DATE]                 DATETIME2 (6)  NULL,
    [EXPIRY_DATE]                    DATETIME2 (6)  NULL,
    [REVISION_COUNT]                 BIGINT         NULL,
    [CREATE_USER]                    VARCHAR (8000) NULL,
    [CREATE_DATE]                    DATETIME2 (6)  NULL,
    [UPDATE_USER]                    VARCHAR (8000) NULL,
    [UPDATE_DATE]                    DATETIME2 (6)  NULL
);


GO