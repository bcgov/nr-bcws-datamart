CREATE TABLE [dbo].[WILDFIRE_OU_LOC_ADDRESS] (
    [WILDFIRE_OU_LOC_ADDRESS_GUID] VARCHAR (8000) NULL,
    [ADDRESS_1]                    VARCHAR (8000) NULL,
    [ADDRESS_2]                    VARCHAR (8000) NULL,
    [ADDRESS_3]                    VARCHAR (8000) NULL,
    [CITY]                         VARCHAR (8000) NULL,
    [POSTAL_ZIP_CODE]              VARCHAR (8000) NULL,
    [PROVINCE_STATE]               VARCHAR (8000) NULL,
    [COUNTRY]                      VARCHAR (8000) NULL,
    [REVISION_COUNT]               BIGINT         NULL,
    [CREATE_USER]                  VARCHAR (8000) NULL,
    [CREATE_DATE]                  DATETIME2 (6)  NULL,
    [UPDATE_USER]                  VARCHAR (8000) NULL,
    [UPDATE_DATE]                  DATETIME2 (6)  NULL
);


GO