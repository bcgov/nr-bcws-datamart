CREATE TABLE [dbo].[WILDFIRE_ORG_UNIT_EVNT_TP_CODE] (
    [WILDFIRE_ORG_UNIT_EVNT_TP_CODE] VARCHAR (8000) NULL,
    [DESCRIPTION]                    VARCHAR (8000) NULL,
    [DISPLAY_ORDER]                  SMALLINT       NULL,
    [EFFECTIVE_DATE]                 DATETIME2 (6)  NULL,
    [EXPIRY_DATE]                    DATETIME2 (6)  NULL,
    [REVISION_COUNT]                 BIGINT         NULL,
    [CREATE_USER]                    VARCHAR (8000) NULL,
    [CREATE_DATE]                    DATETIME2 (6)  NULL,
    [UPDATE_USER]                    VARCHAR (8000) NULL,
    [UPDATE_DATE]                    DATETIME2 (6)  NULL
);


GO