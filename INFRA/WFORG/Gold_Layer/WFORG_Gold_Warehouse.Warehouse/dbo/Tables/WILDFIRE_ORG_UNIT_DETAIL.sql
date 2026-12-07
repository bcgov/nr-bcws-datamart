CREATE TABLE [dbo].[WILDFIRE_ORG_UNIT_DETAIL] (
    [WILDFIRE_ORG_UNIT_DETAIL_GUID] VARCHAR (8000) NULL,
    [WILDFIRE_ORG_UNIT_GUID]        VARCHAR (8000) NULL,
    [EFFECTIVE_DATE]                DATETIME2 (6)  NULL,
    [EXPIRY_DATE]                   DATETIME2 (6)  NULL,
    [WILDFIRE_ORG_UNIT_TYPE_CODE]   VARCHAR (8000) NULL,
    [WILDFIRE_ORG_UNIT_NAME]        VARCHAR (8000) NULL,
    [INTEGER_ALIAS]                 INT            NULL,
    [CHARACTER_ALIAS]               VARCHAR (8000) NULL,
    [REVISION_COUNT]                BIGINT         NULL,
    [CREATE_USER]                   VARCHAR (8000) NULL,
    [CREATE_DATE]                   DATETIME2 (6)  NULL,
    [UPDATE_USER]                   VARCHAR (8000) NULL,
    [UPDATE_DATE]                   DATETIME2 (6)  NULL
);


GO