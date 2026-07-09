prompt --application/deployment/definition
begin
--   Manifest
--     INSTALL: 217526
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.03.30'
,p_release=>'26.1.1'
,p_default_workspace_id=>13144316281138660209
,p_default_application_id=>217526
,p_default_id_offset=>13725543862727633469
,p_default_owner=>'WKSP_MANUELPORTOFOLIO'
);
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '-- Drop Triggers'||wwv_flow.LF||
'DROP TRIGGER BIU_EBA_DEMO_LOAD_EMP;'||wwv_flow.LF||
'DROP TRIGGER BIU_EBA_DEMO_LOAD_SALES;'||wwv_flow.LF||
'DROP T';
wwv_flow_imp.g_varchar2_table(2) := 'RIGGER XTD_PRTDV_DEPTLIST_INTERFACE_BIU;'||wwv_flow.LF||
'DROP TRIGGER XTD_PRTDV_DEPT_KPI_BIU;'||wwv_flow.LF||
'DROP TRIGGER XTD_PRT';
wwv_flow_imp.g_varchar2_table(3) := 'DV_DEPT_KPI_AFTER_BIU;'||wwv_flow.LF||
'DROP TRIGGER XTD_PRTDV_DEPT_KPI_REVIEW_BIU;'||wwv_flow.LF||
'DROP TRIGGER XTD_PRTDV_DEPT_KPI';
wwv_flow_imp.g_varchar2_table(4) := '_REVISION_BIU;'||wwv_flow.LF||
'DROP TRIGGER XTD_PRTDV_INCIDENT_REPORT_BIU;'||wwv_flow.LF||
'DROP TRIGGER XTD_USER_EMP_BIU;'||wwv_flow.LF||
'DROP TR';
wwv_flow_imp.g_varchar2_table(5) := 'IGGER XTD_PRTDV_DEPT_KPI_INTERFACE_BIU;'||wwv_flow.LF||
''||wwv_flow.LF||
'-- Drop Packages & Procedures'||wwv_flow.LF||
'DROP PACKAGE APX_PRITHADEV';
wwv_flow_imp.g_varchar2_table(6) := 'I_MGMT_PKG;'||wwv_flow.LF||
'DROP PACKAGE EBA_DEMO_DATA_LOAD;'||wwv_flow.LF||
'DROP PROCEDURE FORGOT_PASSWORD_PROC;'||wwv_flow.LF||
''||wwv_flow.LF||
'-- Drop Views';
wwv_flow_imp.g_varchar2_table(7) := ''||wwv_flow.LF||
'DROP VIEW APX_PRITHADEVI_USERS_END_DATE_ACTIVE_V;'||wwv_flow.LF||
''||wwv_flow.LF||
'-- Drop Sequences'||wwv_flow.LF||
'DROP SEQUENCE XTD_PRTDV_DE';
wwv_flow_imp.g_varchar2_table(8) := 'PT_KPI_SEQ;'||wwv_flow.LF||
'DROP SEQUENCE XTD_PRTDV_DEPT_KPI_REVISION_SEQ;'||wwv_flow.LF||
'DROP SEQUENCE XTD_PRTDV_DEPT_KPI_REVIEW';
wwv_flow_imp.g_varchar2_table(9) := '_SEQ;'||wwv_flow.LF||
'DROP SEQUENCE XTD_PRTDV_USER_EMP_SEQ;'||wwv_flow.LF||
'DROP SEQUENCE SEQ_INC_REPORT_NUM;'||wwv_flow.LF||
''||wwv_flow.LF||
'-- Drop Tables - ';
wwv_flow_imp.g_varchar2_table(10) := 'Main'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV_DEPT_KPI_REVIEW CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV_DEPT_KPI';
wwv_flow_imp.g_varchar2_table(11) := '_REVISION CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV_DEPT_KPI_INTERFACE CASCADE CONSTRAINTS PU';
wwv_flow_imp.g_varchar2_table(12) := 'RGE;'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV_DEPT_KPI_BEFORE CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV_DEPT_KPI';
wwv_flow_imp.g_varchar2_table(13) := '_AFTER CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV_DEPT_KPI CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TA';
wwv_flow_imp.g_varchar2_table(14) := 'BLE XTD_PRTDV_DATA_LOAD1 CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV_DATA_LOAD CASCADE CONSTRAI';
wwv_flow_imp.g_varchar2_table(15) := 'NTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV_DOC_DETAIL CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV_DISTRIB';
wwv_flow_imp.g_varchar2_table(16) := 'UTE_DOC CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV_STAGING_UPLOAD_DOC CASCADE CONSTRAINTS PURG';
wwv_flow_imp.g_varchar2_table(17) := 'E;'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV_BLOB_DOC CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV_SYSDUR_TRANSACTIO';
wwv_flow_imp.g_varchar2_table(18) := 'N CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV_INCIDENT_REPORT CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
''||wwv_flow.LF||
'-- ';
wwv_flow_imp.g_varchar2_table(19) := 'Drop Tables - Master Data'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV_UNIT CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_PRTD';
wwv_flow_imp.g_varchar2_table(20) := 'V_DEPARTMENT CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV_DEPTLIST_INTERFACE CASCADE CONSTRAINTS';
wwv_flow_imp.g_varchar2_table(21) := ' PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV_DEPTLIST CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV_DIVISION CAS';
wwv_flow_imp.g_varchar2_table(22) := 'CADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV_DIRECTORATE CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD';
wwv_flow_imp.g_varchar2_table(23) := '_PRTDV_COMPANY CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
''||wwv_flow.LF||
'-- Drop Tables - Master Reference'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV';
wwv_flow_imp.g_varchar2_table(24) := '_OVERALL CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV_LIKELIHOOD CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DRO';
wwv_flow_imp.g_varchar2_table(25) := 'P TABLE XTD_PRTDV_IMPACT CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV_CATEGORIES CASCADE CONSTRA';
wwv_flow_imp.g_varchar2_table(26) := 'INTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV_GUIDANCE CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV_STATUS C';
wwv_flow_imp.g_varchar2_table(27) := 'ASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV_MD_USER_TYPE CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE ';
wwv_flow_imp.g_varchar2_table(28) := 'XTD_PRTDV_MD_SYSDUR_MOVEMENT CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV_MD_SYSDUR_DOC_STATUS C';
wwv_flow_imp.g_varchar2_table(29) := 'ASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV_MD_DOC_TYPE CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
''||wwv_flow.LF||
'-- Drop Ta';
wwv_flow_imp.g_varchar2_table(30) := 'bles - Error & Logging'||wwv_flow.LF||
'DROP TABLE XTD_PRTDV_FILE_PROCESSING_ERRORS CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP';
wwv_flow_imp.g_varchar2_table(31) := ' TABLE XTD_PRTDV_RR_FILE_PROCESSING_ERRORS CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_GL_COLUMN_DEFI';
wwv_flow_imp.g_varchar2_table(32) := 'NITIONS CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_GL_FILE_PROCESSING_ERRORS CASCADE CONSTRAINTS PUR';
wwv_flow_imp.g_varchar2_table(33) := 'GE;'||wwv_flow.LF||
''||wwv_flow.LF||
'-- Drop Tables - Document & User Management'||wwv_flow.LF||
'DROP TABLE XTD_MASTER_DOCUMENT_LIST CASCADE CONS';
wwv_flow_imp.g_varchar2_table(34) := 'TRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_MASTER_DOCUMENT_TYPE CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_USER_';
wwv_flow_imp.g_varchar2_table(35) := 'EMP CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE XTD_PASSWORD_RESET_TOKEN CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP';
wwv_flow_imp.g_varchar2_table(36) := ' TABLE PASSWORD_RESET_TOKEN CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE RESET_PASSWORD_TOKENS CASCADE CON';
wwv_flow_imp.g_varchar2_table(37) := 'STRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE UPLOAD_TRACKING_FILE_NAMES_RISK_OWNER_LIST CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'D';
wwv_flow_imp.g_varchar2_table(38) := 'ROP TABLE UPLOAD_TRACKING_FILE_NAMES_RISK_REGISTER CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
''||wwv_flow.LF||
'-- Drop Tables - De';
wwv_flow_imp.g_varchar2_table(39) := 'mo'||wwv_flow.LF||
'DROP TABLE EBA_DEMO_LOAD_SALES CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE EBA_DEMO_LOAD_EMP CASCADE ';
wwv_flow_imp.g_varchar2_table(40) := 'CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE EBA_DEMO_LOAD_DEPT CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
'DROP TABLE HTMLDB_PLAN';
wwv_flow_imp.g_varchar2_table(41) := '_TABLE CASCADE CONSTRAINTS PURGE;'||wwv_flow.LF||
''||wwv_flow.LF||
'-- Drop remaining indexes'||wwv_flow.LF||
'DROP INDEX EBA_DEMO_LOAD_EMP_1;'||wwv_flow.LF||
'DRO';
wwv_flow_imp.g_varchar2_table(42) := 'P INDEX EBA_DEMO_LOAD_EMP_2;';
wwv_flow_imp_shared.create_install(
 p_id=>wwv_flow_imp.id(109364929139367284293)
,p_deinstall_script_clob=>wwv_flow_imp.varchar2_to_clob(wwv_flow_imp.g_varchar2_table)
,p_required_free_kb=>100
,p_required_sys_privs=>'CREATE PROCEDURE:CREATE TABLE:CREATE TRIGGER:CREATE VIEW'
);
wwv_flow_imp.component_end;
end;
/
