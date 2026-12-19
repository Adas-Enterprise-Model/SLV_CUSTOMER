select 
  MD5(CONCAT_WS('','AFS','SRC',id)  AS ID,
  CAST('AFS' AS STRING)              AS CDE_A,
  CAST('SRC' AS STRING)             AS SRCE_CDE
from stream({ada_silver}.STG_SRC_NAME_SLV_CUSTOMER_APPND);
