prompt --application/pages/page_00090
begin
--   Manifest
--     PAGE: 00090
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.03.30'
,p_release=>'26.1.1'
,p_default_workspace_id=>13144316281138660209
,p_default_application_id=>217526
,p_default_id_offset=>13725543862727633469
,p_default_owner=>'WKSP_MANUELPORTOFOLIO'
);
wwv_flow_imp_page.create_page(
 p_id=>90
,p_name=>'Incident Report Segment'
,p_alias=>'INCIDENT-REPORT-SEGMENT'
,p_step_title=>'Incident Report Segment'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'// var input = $(''#input-a'');',
'// input.clockpicker({',
'//     autoclose: true',
'// });',
'',
'// $(''#button-a'').click(function(e){',
'//     e.stopPropagation();',
'//     input.clockpicker(''show'')',
'//             .clockpicker(''toggleView'', ''minutes'');',
'// });',
'// $(''#button-b'').click(function(e){',
'//     e.stopPropagation();',
'//     input.clockpicker(''show'')',
'//             .clockpicker(''toggleView'', ''hours'');',
'// });'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#P90_INC_TREATMENT_PLAN_LABEL{',
'    position: relative;',
'    display: flex;',
'    padding-top: 24px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    font-weight: bold;',
'    color: #767474;',
'    /* border-style: inherit; */',
'    flex-wrap: wrap;',
'    word-break: break-all;',
'    overflow-wrap: break-word;',
'}',
'',
'#P90_INC_TREATMENT_PLAN{',
'    border-style: initial;',
'    border-color: #adaaaa;',
'}',
'',
'#P90_INC_TREATMENT_PLAN_VALUE{',
'    font-weight: bold;',
'    border-style: initial;',
'    /* border-color: #070606; */',
'    /* background-color: #dbd5d5; */',
'    /* position: relative; */',
'    /* display: flex; */',
'    /* padding-top: 17px; */',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'#P90_INC_TREATMENT_PLAN_1_VALUE{',
'    font-weight: bold;',
'    border-style: double;',
'    border-color: #070606;',
'    background-color: #dbd5d5;',
'    position: relative;',
'    display: flex;',
'    /* padding-top: 17px; */',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'#P90_INC_IMPACT_LABEL{',
'    position: relative;',
'    display: flex;',
'    padding-top: 24px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    font-weight: bold;',
'    color: #767474;',
'    /* border-style: inherit; */',
'    word-break: break-all;',
'    overflow-wrap: break-word;',
'}',
'',
'#P90_INC_IMPACT{',
'    border-style: initial;',
'    border-color: #adaaaa;',
'}',
'',
'#P90_INC_IMPACT_VALUE{',
'    font-weight: bold;',
'    border-style: initial;',
'    /* border-color: #070606; */',
'    /* background-color: #dbd5d5; */',
'    /* position: relative; */',
'    /* display: flex; */',
'    /* padding-top: 17px; */',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'#P90_INC_IMPACT_1_VALUE{',
'    font-weight: bold;',
'    border-style: double;',
'    border-color: #070606;',
'    background-color: #dbd5d5;',
'    position: relative;',
'    display: flex;',
'    /* padding-top: 17px; */',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'#P90_INC_CAUSE_LABEL{',
'    position: relative;',
'    display: flex;',
'    padding-top: 24px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    font-weight: bold;',
'    color: #767474;',
'    /* border-style: inherit; */',
'    word-break: break-all;',
'    overflow-wrap: break-word;',
'}',
'',
'#P90_INC_CAUSE{',
'    border-style: initial;',
'    border-color: #adaaaa;',
'}',
'',
'#P90_INC_CAUSE_VALUE{',
'    font-weight: bold;',
'    border-style: initial;',
'    /* border-color: #070606; */',
'    /* background-color: #dbd5d5; */',
'    /* position: relative; */',
'    /* display: flex; */',
'    /* padding-top: 17px; */',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'#P90_INC_CAUSE_1_VALUE{',
'    font-weight: bold;',
'    border-style: double;',
'    border-color: #070606;',
'    background-color: #dbd5d5;',
'    position: relative;',
'    display: flex;',
'    /* padding-top: 17px; */',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'#P90_INC_CHRONOLOGY_LABEL{',
'    position: relative;',
'    display: flex;',
'    padding-top: 24px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    font-weight: bold;',
'    color: #767474;',
'    /* border-style: inherit; */',
'    word-break: break-all;',
'    overflow-wrap: break-word;',
'}',
'',
'#P90_INC_CHRONOLOGY{',
'    border-style: initial;',
'    border-color: #adaaaa;',
'}',
'',
'#P90_INC_CHRONOLOGY_VALUE{',
'    font-weight: bold;',
'    border-style: initial;',
'    /* border-color: #070606; */',
'    /* background-color: #dbd5d5; */',
'    /* position: relative; */',
'    /* display: flex; */',
'    /* padding-top: 17px; */',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'#P90_INC_CHRONOLOGY_1_VALUE{',
'    font-weight: bold;',
'    border-style: double;',
'    border-color: #070606;',
'    background-color: #dbd5d5;',
'    position: relative;',
'    display: flex;',
'    /* padding-top: 17px; */',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'#P90_INC_DESCRIPTION_LABEL{',
'    position: relative;',
'    display: flex;',
'    padding-top: 24px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    font-weight: bold;',
'    color: #767474;',
'    /* border-style: inherit; */',
'    word-break: break-all;',
'    overflow-wrap: break-word;',
'}',
'',
'#P90_INC_DESCRIPTION{',
'    border-style: initial;',
'    border-color: #adaaaa;',
'}',
'',
'#P90_INC_DESCRIPTION_VALUE{',
'    font-weight: bold;',
'    border-style: initial;',
'    /* border-color: #070606; */',
'    /* background-color: #dbd5d5; */',
'    /* position: relative; */',
'    /* display: flex; */',
'    /* padding-top: 17px; */',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'#P90_INC_DESCRIPTION_1_VALUE{',
'    font-weight: bold;',
'    border-style: double;',
'    border-color: #070606;',
'    background-color: #dbd5d5;',
'    position: relative;',
'    display: flex;',
'    /* padding-top: 17px; */',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'#P90_INC_TYPE_LABEL{',
'    position: relative;',
'    display: flex;',
'    padding-top: 24px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    font-weight: bold;',
'    color: #767474;',
'    /* border-style: inherit; */',
'    word-break: break-all;',
'    overflow-wrap: break-word;',
'}',
'',
'#P90_INC_TYPE{',
'    border-style: initial;',
'    border-color: #adaaaa;',
'}',
'',
'#P90_INC_TYPE_VALUE {',
'    font-weight: bold;',
'    border-style: initial;',
'    /* border-color: #070606; */',
'    /* background-color: #dbd5d5; */',
'    /* position: relative; */',
'    /* display: flex; */',
'    /* padding-top: 17px; */',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'#P90_INC_TYPE_1_VALUE{',
'    font-weight: bold;',
'    border-style: double;',
'    border-color: #070606;',
'    background-color: #dbd5d5;',
'    position: relative;',
'    display: flex;',
'    /* padding-top: 17px; */',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'/* body {',
'	font-family: ''Helvetica Neue'', Helvetica, Arial, sans-serif;',
'	font-size: 14px;',
'}',
'.container {',
'    padding: 20px;',
'} */',
'',
'/* ---------------------------------------------------------------------- */',
'',
'#incident_report_header{',
'    border-radius: 10px;',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'#P90_CREATED_DATE_LABEL{',
'    position: relative;',
'    display: flex;',
'    padding-top: 20px;',
'    font-size: 16px;',
'    font-weight: bold;',
'    color: #767474;',
'    border-style: inherit;',
'}',
'',
'#P90_CREATED_DATE{',
'    border-style:initial;',
'    border-color: #adaaaa;',
'}',
'',
'#P90_CREATED_DATE_VALUE{',
'    font-weight: bold;',
'    border-style:double;',
'    border-color: #070606;',
'    background-color: #dbd5d5;',
'    position: relative;',
'    display: flex;',
'    padding-top: 17px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'#P90_INC_TIMELAPSE_LABEL{',
'    position: relative;',
'    display: flex;',
'    padding-top: 20px;',
'    font-size: 16px;',
'    font-weight: bold;',
'    color: #767474;',
'    border-style: inherit;',
'}',
'',
'#P90_INC_TIMELAPSE{',
'    border-style:initial;',
'    border-color: #adaaaa;',
'}',
'',
'#P90_INC_TIMELAPSE_VALUE{',
'    font-weight: bold;',
'    border-style:double;',
'    border-color: #070606;',
'    background-color: #dbd5d5;',
'    position: relative;',
'    display: flex;',
'    padding-top: 17px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'#P90_INC_REPORT_NUM_HEADER_LABEL{',
'    position: relative;',
'    display: flex;',
'    padding-top: 20px;',
'    font-size: 16px;',
'    font-weight: bold;',
'    color: #767474;',
'    border-style: inherit;',
'    min-width: fit-content;',
'    max-width: fit-content;',
'}',
'',
'#P90_INC_REPORT_NUM_HEADER{',
'    border-style:initial;',
'    border-color: #adaaaa;',
'}',
'',
'#P90_INC_REPORT_NUM_HEADER_VALUE{',
'    font-weight: bold;',
'    border-style:none;',
'    /* border-color: #070606; */',
'    /* background-color: #dbd5d5; */',
'    position: relative;',
'    display: flex;',
'    padding-top: 22px;',
'    /* padding-bottom: 17px; */',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'#P90_INC_REPORT_NUM_LABEL{',
'    position: relative;',
'    display: flex;',
'    padding-top: 20px;',
'    font-size: 16px;',
'    font-weight: bold;',
'    color: #767474;',
'    border-style: inherit;',
'}',
'',
'#P90_INC_REPORT_NUM{',
'    border-style:initial;',
'    border-color: #adaaaa;',
'}',
'',
'#P90_INC_REPORT_NUM_VALUE{',
'    font-weight: bold;',
'    border-style:double;',
'    border-color: #070606;',
'    background-color: #dbd5d5;',
'    position: relative;',
'    display: flex;',
'    padding-top: 17px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'#P90_EMP_NAME_LABEL{',
'    position: relative;',
'    display: flex;',
'    padding-top: 20px;',
'    font-size: 16px;',
'    font-weight: bold;',
'    color: #767474;',
'    border-style: inherit;',
'}',
'',
'#P90_EMP_NAME{',
'    border-style:initial;',
'    border-color: #adaaaa;',
'}',
'',
'#P90_EMP_NAME_VALUE{',
'    font-weight: bold;',
'    border-style:double;',
'    border-color: #070606;',
'    background-color: #dbd5d5;',
'    position: relative;',
'    display: flex;',
'    padding-top: 17px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'#P90_EMP_ID_LABEL{',
'    position: relative;',
'    display: flex;',
'    padding-top: 20px;',
'    font-size: 16px;',
'    font-weight: bold;',
'    color: #767474;',
'    border-style: inherit;',
'}',
'',
'#P90_EMP_ID{',
'    border-style:initial;',
'    border-color: #adaaaa;',
'}',
'',
'#P90_EMP_ID_VALUE{',
'    font-weight: bold;',
'    border-style:double;',
'    border-color: #070606;',
'    background-color: #dbd5d5;',
'    position: relative;',
'    display: flex;',
'    padding-top: 17px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'#P90_EMP_DEPT_LABEL{',
'    position: relative;',
'    display: flex;',
'    padding-top: 20px;',
'    font-size: 16px;',
'    font-weight: bold;',
'    color: #767474;',
'    /* border-style: inherit; */',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'#P90_EMP_DEPT{',
'    border-style:initial;',
'    border-color: #adaaaa;',
'}',
'',
'#P90_EMP_DEPT_VALUE{',
'    font-weight: bold;',
'    border-style:double;',
'    border-color: #070606;',
'    background-color: #dbd5d5;',
'    position: relative;',
'    display: flex;',
'    padding-top: 17px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'#P90_EMP_ADDRESS_LABEL{',
'    position: relative;',
'    display: flex;',
'    padding-top: 20px;',
'    font-size: 16px;',
'    font-weight: bold;',
'    color: #767474;',
'    /* border-style: inherit; */',
'}',
'',
'#P90_EMP_ADDRESS{',
'    border-style:initial;',
'    border-color: #adaaaa;',
'}',
'',
'#P90_EMP_ADDRESS_VALUE{',
'    font-weight: bold;',
'    border-style:double;',
'    border-color: #070606;',
'    background-color: #dbd5d5;',
'    position: relative;',
'    display: flex;',
'    padding-top: 17px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'#P90_EMP_BIRTH_DATE_LABEL{',
'    position: relative;',
'    display: flex;',
'    padding-top: 20px;',
'    font-size: 16px;',
'    font-weight: bold;',
'    color: #767474;',
'    /* border-style: inherit; */',
'}',
'',
'#P90_EMP_BIRTH_DATE{',
'    border-style:initial;',
'    border-color: #adaaaa;',
'}',
'',
'#P90_EMP_BIRTH_DATE_VALUE{',
'    font-weight: bold;',
'    border-style:double;',
'    border-color: #070606;',
'    background-color: #dbd5d5;',
'    position: relative;',
'    display: flex;',
'    padding-top: 17px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'#P90_EMP_JOB_LABEL{',
'    position: relative;',
'    display: flex;',
'    padding-top: 20px;',
'    font-size: 16px;',
'    font-weight: bold;',
'    color: #767474;',
'    /* border-style: inherit; */',
'}',
'',
'#P90_EMP_JOB{',
'    border-style:initial;',
'    border-color: #adaaaa;',
'}',
'',
'#P90_EMP_JOB_VALUE{',
'    font-weight: bold;',
'    border-style:double;',
'    border-color: #070606;',
'    background-color: #dbd5d5;',
'    position: relative;',
'    display: flex;',
'    padding-top: 17px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'#P90_EMP_KPJ_NUM_LABEL{',
'    position: relative;',
'    display: flex;',
'    padding-top: 20px;',
'    font-size: 16px;',
'    font-weight: bold;',
'    color: #767474;',
'    /* border-style: inherit; */',
'}',
'',
'#P90_EMP_KPJ_NUM{',
'    border-style:initial;',
'    border-color: #adaaaa;',
'}',
'',
'#P90_EMP_KPJ_NUM_VALUE{',
'    font-weight: bold;',
'    border-style:double;',
'    border-color: #070606;',
'    background-color: #dbd5d5;',
'    position: relative;',
'    display: flex;',
'    padding-top: 17px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'#P90_EMP_CITIZEN_ID_LABEL{',
'    position: relative;',
'    display: flex;',
'    padding-top: 20px;',
'    font-size: 16px;',
'    font-weight: bold;',
'    color: #767474;',
'    /* border-style: inherit; */',
'}',
'',
'#P90_EMP_CITIZEN_ID{',
'    border-style:initial;',
'    border-color: #adaaaa;',
'}',
'',
'#P90_EMP_CITIZEN_ID_VALUE{',
'    font-weight: bold;',
'    border-style:double;',
'    border-color: #070606;',
'    background-color: #dbd5d5;',
'    position: relative;',
'    display: flex;',
'    padding-top: 17px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'#P90_INC_DATE_LABEL{',
'    position: relative;',
'    display: flex;',
'    padding-top: 20px;',
'    font-size: 16px;',
'    font-weight: bold;',
'    color: #767474;',
'    /* border-style: inherit; */',
'}',
'',
'#P90_INC_DATE{',
'    border-style:initial;',
'    border-color: #adaaaa;',
'}',
'',
'#P90_INC_DATE_VALUE{',
'    font-weight: bold;',
'    border-style:double;',
'    border-color: #070606;',
'    background-color: #dbd5d5;',
'    position: relative;',
'    display: flex;',
'    padding-top: 17px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'#P90_INC_LOCATION_LABEL{',
'    position: relative;',
'    display: flex;',
'    padding-top: 20px;',
'    font-size: 16px;',
'    font-weight: bold;',
'    color: #767474;',
'    /* border-style: inherit; */',
'}',
'',
'#P90_INC_LOCATION{',
'    border-style:initial;',
'    border-color: #adaaaa;',
'}',
'',
'#P90_INC_LOCATION_VALUE{',
'    font-weight: bold;',
'    border-style:double;',
'    border-color: #070606;',
'    background-color: #dbd5d5;',
'    position: relative;',
'    display: flex;',
'    padding-top: 17px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'#P90_EMP_HOSPITAL_LOCATION_LABEL{',
'    position: relative;',
'    display: flex;',
'    padding-top: 20px;',
'    font-size: 16px;',
'    font-weight: bold;',
'    color: #767474;',
'    /* border-style: inherit; */',
'}',
'',
'#P90_EMP_HOSPITAL_LOCATION{',
'    border-style:initial;',
'    border-color: #adaaaa;',
'}',
'',
'#P90_EMP_HOSPITAL_LOCATION_VALUE{',
'    font-weight: bold;',
'    border-style:double;',
'    border-color: #070606;',
'    background-color: #dbd5d5;',
'    position: relative;',
'    display: flex;',
'    padding-top: 17px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'#P90_CREATED_BY_LABEL{',
'    position: relative;',
'    display: flex;',
'    padding-top: 20px;',
'    font-size: 16px;',
'    font-weight: bold;',
'    color: #767474;',
'    /* border-style: inherit; */',
'}',
'',
'#P90_CREATED_BY{',
'    border-style:initial;',
'    border-color: #adaaaa;',
'}',
'',
'/* #P90_CREATED_BY_VALUE{',
'    font-weight: bold;',
'    border-style:double;',
'    border-color: #070606;',
'    background-color: #dbd5d5;',
'    position: relative;',
'    display: flex;',
'    padding-top: 17px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'} */',
'',
'#P90_CREATED_BY_VALUE {',
'    font-weight: bold;',
'    border-style: double;',
'    border-color: #070606;',
'    background-color: #dbd5d5;',
'    position: relative;',
'    display: flex;',
'    /* flex-wrap: wrap; */',
'    padding-top: 17px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'    word-break: break-all;',
'    overflow-wrap: break-word;',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'#P90_STATUS_LABEL{',
'    position: relative;',
'    display: flex;',
'    padding-top: 20px;',
'    font-size: 16px;',
'    font-weight: bold;',
'    color: #767474;',
'    /* border-style: inherit; */',
'}',
'',
'#P90_STATUS{',
'    border-style:initial;',
'    border-color: #adaaaa;',
'}',
'',
'#P90_STATUS_VALUE{',
'    font-weight: bold;',
'    border-style:double;',
'    border-color: #070606;',
'    background-color: #dbd5d5;',
'    position: relative;',
'    display: flex;',
'    padding-top: 17px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'#P90_UPDATED_DATE_LABEL{',
'    position: relative;',
'    display: flex;',
'    padding-top: 20px;',
'    font-size: 16px;',
'    font-weight: bold;',
'    color: #767474;',
'    /* border-style: inherit; */',
'}',
'',
'#P90_UPDATED_DATE{',
'    border-style:initial;',
'    border-color: #adaaaa;',
'}',
'',
'#P90_UPDATED_DATE_VALUE{',
'    font-weight: bold;',
'    border-style:double;',
'    border-color: #070606;',
'    background-color: #dbd5d5;',
'    position: relative;',
'    display: flex;',
'    padding-top: 17px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'#P90_UPDATED_DATE_VALUE_1{',
'    font-weight: bold;',
'    border-style:double;',
'    border-color: #070606;',
'    background-color: #dbd5d5;',
'    position: relative;',
'    display: flex;',
'    padding-top: 17px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'#P90_PIC_LABEL{',
'    position: relative;',
'    display: flex;',
'    /* padding-top: 20px; */',
'    font-size: 16px;',
'    font-weight: bold;',
'    color: #767474;',
'    /* border-style: inherit; */',
'    word-break: break-all;',
'    overflow-wrap: break-word;',
'}',
'',
'#P90_PIC{',
'    border-style:initial;',
'    border-color: #adaaaa;',
'}',
'',
'#P90_PIC_VALUE{',
'    font-weight: bold;',
'    border-style:double;',
'    border-color: #070606;',
'    /* background-color: #dbd5d5; */',
'    position: relative;',
'    display: flex;',
'    padding-top: 17px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'}',
'',
'#P90_PIC_VALUE_1{',
'    font-weight: bold;',
'    border-style:double;',
'    border-color: #070606;',
'    background-color: #dbd5d5;',
'    position: relative;',
'    display: flex;',
'    padding-top: 17px;',
'    padding-bottom: 17px;',
'    font-size: 16px;',
'    color: #070606;',
'    /* flex-wrap: wrap; */',
'    word-break: break-all;',
'    overflow-wrap: break-word;',
'}',
'',
'/* -----------------------VV BUTTON VV------------------------------- */',
'',
'#close_button {',
'    display: flex;',
'    align-items: center;',
'    justify-content: center;',
'    border-color: #070606;',
'    color: #161513;',
'}',
'',
'#close_button:hover {',
'    background-color: #161513;',
'}',
'',
'#close_button .t-Icon {',
'    opacity: 0;',
'    transform: scale(0);',
'    transition: opacity 0.3s ease, transform 0.3s ease;',
'    color: #dbd5d5;',
'}',
'',
'#close_button:hover .t-Icon {',
'    opacity: 1;',
'    transform: scale(1);',
'}',
'',
'#close_button .t-Button-label {',
'    margin-left: -25px;',
'    transition: margin-left 0.3s ease, opacity 0.3s ease;',
'}',
'',
'#close_button:hover .t-Button-label {',
'    margin-left: 0px;',
'    color: #dbd5d5;',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'#submit_button {',
'    display: flex;',
'    align-items: center;',
'    justify-content: center;',
'',
'}',
'',
'#submit_button .t-Icon {',
'    opacity: 0;',
'    transform: translateX(-10px);',
'    transition: opacity 0.3s ease, transform 0.3s ease;',
'}',
'',
'#submit_button:hover {',
'    background-color: green;',
'}',
'',
'#submit_button:hover .t-Icon {',
'    opacity: 1;',
'    transform: translateX(0); ',
'}',
'',
'#submit_button .t-Button-label {',
'    margin-left: -22px;',
'    transition: margin-left 0.3s ease, opacity 0.3s ease;',
'}',
'',
'#submit_button:hover .t-Button-label {',
'    margin-left: 0px;',
'}',
'',
'button#submit_button {',
'    background-color: darkgreen;',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'button#submitted_button {',
'    background-color: #dbd5d5;',
'    pointer-events: none;',
'    color: black;',
'    font-weight: bold;',
'    /* cursor: none; */',
'}',
'',
'/* ---------------------------------------------------------------------- */',
'',
'/* #INC_TREATMENT_PLAN_COL{',
'    position: relative;',
'    display: flex;',
'    flex-wrap: wrap;',
'    white-space: nowrap;',
'    text-overflow: ellipsis;',
'    overflow: hidden; ',
'    max-width: 200px;',
'    word-break: break-all;',
'    overflow-wrap: break-word;   ',
'} */',
'',
'#P90_PIC_VALUE_lov_btn{',
'    color: black;',
'    border-color: black;',
'}',
'',
''))
,p_step_template=>wwv_flow_imp.id(119609025999713557955)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13764374625710340040)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357861984244419791)
,p_plug_display_sequence=>1
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_menu_id=>wwv_flow_imp.id(109357746248383419721)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>wwv_flow_imp.id(109357924295601419830)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13764043413424387291)
,p_plug_name=>'Buttons Container'
,p_static_id=>'buttons-container'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--stickToBottom:t-ButtonRegion--noPadding:t-ButtonRegion--noUI'
,p_plug_template=>wwv_flow_imp.id(109357785782160419748)
,p_plug_display_sequence=>130
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13763711025333407811)
,p_plug_name=>'Incident Report Header'
,p_static_id=>'incident-report-header'
,p_region_name=>'incident_report_header'
,p_region_template_options=>'#DEFAULT#:t-Region--hideHeader:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>100
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13764458131281428016)
,p_plug_name=>'Incident Report Lines'
,p_static_id=>'incident-report-lines'
,p_region_template_options=>'#DEFAULT#:t-Region--hideHeader:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>110
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109442858134306304551)
,p_plug_name=>'Laporan Kejadian'
,p_static_id=>'laporan-kejadian'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--hideHeader:t-Region--noUI:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>90
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<h2 style="margin-top: 10px; margin-left: 10px; text-align: center; color: rgb(85, 85, 85); font-size: 27px; font-weight: bold">',
'    Laporan Kejadian',
'</h2>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13764043732077387294)
,p_plug_name=>'[NEW] Incident Report Lines'
,p_static_id=>'new-incident-report-lines'
,p_region_name=>'incident_report_lines'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357839698895419778)
,p_plug_display_sequence=>140
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ID,',
'       INC_DESCRIPTION,',
'       INC_TYPE,',
'       INC_CHRONOLOGY,',
'       INC_CAUSE,',
'       INC_IMPACT,',
'       INC_TREATMENT_PLAN,',
'    --    EMP_SUPERIOR,',
'       CREATED_DATE,',
'       CREATED_BY,',
'       UPDATED_DATE,',
'       UPDATED_BY',
'  from XTD_PRTDV_INCIDENT_REPORT',
'where ID = :P90_HEADER_ID'))
,p_plug_source_type=>'NATIVE_IG'
,p_plug_display_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_plug_display_when_condition=>'P90_STATUS_VALUE'
,p_plug_display_when_cond2=>'NEW'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'[NEW] Incident Report Lines'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13764144025949922771)
,p_name=>'APEX$ROW_ACTION'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
,p_use_as_row_header=>false
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13764045783099387315)
,p_name=>'CREATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_BY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>120
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>false
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13764045752995387314)
,p_name=>'CREATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>110
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>false
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13764043895475387296)
,p_name=>'ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>true
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_include_in_export=>false
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13764045340491387310)
,p_name=>'INC_CAUSE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INC_CAUSE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Analisa Penyebab Kejadian'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>70
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>2000
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13764045243049387309)
,p_name=>'INC_CHRONOLOGY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INC_CHRONOLOGY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Kronologi Kejadian'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>60
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>2000
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13764143955930922770)
,p_name=>'INC_DESCRIPTION'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INC_DESCRIPTION'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Uraian Masalah'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>50
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>4000
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13764045379311387311)
,p_name=>'INC_IMPACT'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INC_IMPACT'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Dampak Kejadian'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>80
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>2000
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13764045504916387312)
,p_name=>'INC_TREATMENT_PLAN'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INC_TREATMENT_PLAN'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Tindakan Perbaikan atau Pencegahan'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>90
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'Y',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>2000
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_static_id=>'INC_TREATMENT_PLAN_COL'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13764045065707387308)
,p_name=>'INC_TYPE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INC_TYPE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_RADIOGROUP'
,p_heading=>'Jenis Kejadian'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>40
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '1')).to_clob
,p_is_required=>true
,p_lov_type=>'STATIC'
,p_lov_source=>'STATIC2:Kecelakaan Kerja;Kecelakaan Kerja,Non Kecelakaan Kerja;Non Kecelakaan Kerja'
,p_lov_display_extra=>false
,p_lov_display_null=>false
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'LOV'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_escape_on_http_output=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13764144098839922772)
,p_name=>'Select'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_multi_select', 'Y',
  'hide_control', 'N',
  'show_select_all', 'Y')).to_clob
,p_use_as_row_header=>false
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13764046024828387317)
,p_name=>'UPDATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_BY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>140
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>false
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13764045944458387316)
,p_name=>'UPDATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>130
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>false
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(13764043784880387295)
,p_internal_uid=>38499922152753826
,p_is_editable=>true
,p_edit_operations=>'u'
,p_lost_update_check_type=>'VALUES'
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>false
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_toolbar_buttons=>'SEARCH_COLUMN:SEARCH_FIELD:ACTIONS_MENU:SAVE'
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(13764106524687900957)
,p_interactive_grid_id=>wwv_flow_imp.id(13764043784880387295)
,p_static_id=>'385627'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(13764106699130900957)
,p_report_id=>wwv_flow_imp.id(13764106524687900957)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13764107205073900961)
,p_view_id=>wwv_flow_imp.id(13764106699130900957)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(13764043895475387296)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13764118016711900988)
,p_view_id=>wwv_flow_imp.id(13764106699130900957)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(13764045065707387308)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>153
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13764118925758900990)
,p_view_id=>wwv_flow_imp.id(13764106699130900957)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(13764045243049387309)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>177
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13764119817605900992)
,p_view_id=>wwv_flow_imp.id(13764106699130900957)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(13764045340491387310)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>193
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13764120691378900994)
,p_view_id=>wwv_flow_imp.id(13764106699130900957)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(13764045379311387311)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>142
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13764121636377900996)
,p_view_id=>wwv_flow_imp.id(13764106699130900957)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(13764045504916387312)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>324
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13764123430549901000)
,p_view_id=>wwv_flow_imp.id(13764106699130900957)
,p_display_seq=>9
,p_column_id=>wwv_flow_imp.id(13764045752995387314)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13764124292674901002)
,p_view_id=>wwv_flow_imp.id(13764106699130900957)
,p_display_seq=>10
,p_column_id=>wwv_flow_imp.id(13764045783099387315)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13764125179854901004)
,p_view_id=>wwv_flow_imp.id(13764106699130900957)
,p_display_seq=>11
,p_column_id=>wwv_flow_imp.id(13764045944458387316)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13764126076931901006)
,p_view_id=>wwv_flow_imp.id(13764106699130900957)
,p_display_seq=>12
,p_column_id=>wwv_flow_imp.id(13764046024828387317)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13764149874692924502)
,p_view_id=>wwv_flow_imp.id(13764106699130900957)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(13764143955930922770)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>160
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13764161707469955768)
,p_view_id=>wwv_flow_imp.id(13764106699130900957)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(13764144025949922771)
,p_is_visible=>true
,p_is_frozen=>true
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13764145205544922783)
,p_plug_name=>'Nomor Laporan'
,p_static_id=>'nomor-laporan'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--hideHeader:t-Region--noUI:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>60
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13764146908664922800)
,p_plug_name=>'[SUBMITTED] Incident Report Lines'
,p_static_id=>'submitted-incident-report-lines'
,p_region_name=>'incident_report_lines_ir'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357839698895419778)
,p_plug_display_sequence=>150
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ID,',
'       INC_DESCRIPTION,',
'       INC_TYPE,',
'       INC_CHRONOLOGY,',
'       INC_CAUSE,',
'       INC_IMPACT,',
'       INC_TREATMENT_PLAN,',
'    --    EMP_SUPERIOR,',
'       CREATED_DATE,',
'       CREATED_BY,',
'       UPDATED_DATE,',
'       UPDATED_BY',
'  from XTD_PRTDV_INCIDENT_REPORT',
'where ID = :P90_HEADER_ID'))
,p_plug_source_type=>'NATIVE_IR'
,p_plug_display_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_plug_display_when_condition=>'P90_STATUS_VALUE'
,p_plug_display_when_cond2=>'SUBMITTED'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'[SUBMITTED] Incident Report Lines'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(13764148504207922816)
,p_max_row_count=>'1000000'
,p_max_rows_per_page=>'50'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>38604641480289347
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13764454159778427976)
,p_db_column_name=>'CREATED_BY'
,p_display_order=>110
,p_column_identifier=>'J'
,p_column_label=>'Created By'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13764454010149427975)
,p_db_column_name=>'CREATED_DATE'
,p_display_order=>100
,p_column_identifier=>'I'
,p_column_label=>'Created Date'
,p_column_type=>'DATE'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13764148586604922817)
,p_db_column_name=>'ID'
,p_display_order=>10
,p_column_identifier=>'A'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13764453593761427971)
,p_db_column_name=>'INC_CAUSE'
,p_display_order=>60
,p_column_identifier=>'E'
,p_column_label=>'Analisa Penyebab Kejadian'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13764453550212427970)
,p_db_column_name=>'INC_CHRONOLOGY'
,p_display_order=>50
,p_column_identifier=>'D'
,p_column_label=>'Kronologi Kejadian'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13764148683455922818)
,p_db_column_name=>'INC_DESCRIPTION'
,p_display_order=>30
,p_column_identifier=>'B'
,p_column_label=>'Uraian Masalah'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13764453745232427972)
,p_db_column_name=>'INC_IMPACT'
,p_display_order=>70
,p_column_identifier=>'F'
,p_column_label=>'Dampak Kejadian'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13764453826239427973)
,p_db_column_name=>'INC_TREATMENT_PLAN'
,p_display_order=>80
,p_column_identifier=>'G'
,p_column_label=>'Tindakan Perbaikan atau Pencegahan'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13764148840512922819)
,p_db_column_name=>'INC_TYPE'
,p_display_order=>20
,p_column_identifier=>'C'
,p_column_label=>'Jenis Kejadian'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13764454307589427978)
,p_db_column_name=>'UPDATED_BY'
,p_display_order=>130
,p_column_identifier=>'L'
,p_column_label=>'Updated By'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13764454231297427977)
,p_db_column_name=>'UPDATED_DATE'
,p_display_order=>120
,p_column_identifier=>'K'
,p_column_label=>'Updated Date'
,p_column_type=>'DATE'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(13764474140672435105)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'389303'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'INC_TYPE:INC_DESCRIPTION:INC_CHRONOLOGY:INC_CAUSE:INC_IMPACT:INC_TREATMENT_PLAN'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13764456615377428001)
,p_plug_name=>'Time Picker'
,p_static_id=>'time-picker'
,p_region_name=>'clockpicker'
,p_region_template_options=>'#DEFAULT#:t-Region--hideHeader:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>70
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="container">',
'    <input id="input-a" value="" data-default="20:48">',
'    <button type="button" id="button-a">Check the  minutes</button>',
'    <button type="button" id="button-b">Check the  hours</button>',
'</div>'))
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13764456850796428003)
,p_plug_name=>'Time Picker'
,p_static_id=>'time-picker-2'
,p_region_template_options=>'#DEFAULT#:t-Region--hideHeader:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>80
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13764043599451387293)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_button_name=>'CLOSE'
,p_static_id=>'close'
,p_button_static_id=>'close_button'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Close'
,p_button_position=>'CREATE'
,p_button_redirect_url=>'f?p=&APP_ID.:22:&SESSION.::&DEBUG.:::'
,p_icon_css_classes=>'fas fa-times-circle'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13764144780169922779)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_button_name=>'SUBMIT'
,p_static_id=>'submit'
,p_button_static_id=>'submit_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Submit'
,p_button_position=>'CREATE'
,p_confirm_message=>'Apakah Anda yakin ingin <b>mengirimkan</b> Laporan Insiden ini?'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    BEGIN',
'        SELECT p.STATUS',
'        INTO v_status',
'        FROM XTD_PRTDV_INCIDENT_REPORT p',
'        WHERE p.ID = :P90_HEADER_ID;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            RETURN FALSE;',
'    END;',
'        IF v_status IN (''NEW'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-paper-plane'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13764144987231922781)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_button_name=>'SUBMITTED'
,p_static_id=>'submitted'
,p_button_static_id=>'submitted_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_image_alt=>'Submitted'
,p_button_position=>'CREATE'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    BEGIN',
'        SELECT p.STATUS',
'        INTO v_status',
'        FROM XTD_PRTDV_INCIDENT_REPORT p',
'        WHERE p.ID = :P90_HEADER_ID;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            RETURN FALSE;',
'    END;',
'        IF v_status IN (''SUBMITTED'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764144411025922775)
,p_name=>'P90_CREATED_BY'
,p_item_sequence=>350
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_prompt=>'Yang Membuat'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764144465159922776)
,p_name=>'P90_CREATED_BY_VALUE'
,p_item_sequence=>370
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    CREATED_BY',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764146504185922796)
,p_name=>'P90_CREATED_DATE'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_prompt=>'Dibuat pada'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764146575265922797)
,p_name=>'P90_CREATED_DATE_VALUE'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    TO_CHAR(CREATED_DATE, ''DD-MON-YYYY'')',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764041438895387271)
,p_name=>'P90_EMP_ADDRESS'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_prompt=>'Alamat'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764041470812387272)
,p_name=>'P90_EMP_ADDRESS_VALUE'
,p_item_sequence=>160
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    EMP_ADDRESS',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764041596765387273)
,p_name=>'P90_EMP_BIRTH_DATE'
,p_item_sequence=>230
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_prompt=>'Tanggal Lahir'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764041737021387274)
,p_name=>'P90_EMP_BIRTH_DATE_VALUE'
,p_item_sequence=>240
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_format_mask=>'DD-MON-YYYY'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    TO_CHAR(EMP_BIRTH_DATE, ''DD-MON-YYYY'')',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764042165537387279)
,p_name=>'P90_EMP_CITIZEN_ID'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_prompt=>'NIK KTP '
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764042302643387280)
,p_name=>'P90_EMP_CITIZEN_ID_VALUE'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    EMP_CITIZEN_ID',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13763711805607407819)
,p_name=>'P90_EMP_DEPT'
,p_item_sequence=>270
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_prompt=>'Departemen/Unit'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764041336509387270)
,p_name=>'P90_EMP_DEPT_VALUE'
,p_item_sequence=>280
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    EMP_DEPT',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764042791416387285)
,p_name=>'P90_EMP_HOSPITAL_LOCATION'
,p_item_sequence=>330
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_prompt=>'Rawat Jalan/Inap di'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764042933778387286)
,p_name=>'P90_EMP_HOSPITAL_LOCATION_VALUE'
,p_item_sequence=>340
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    EMP_HOSPITAL_LOCATION',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13763711635483407817)
,p_name=>'P90_EMP_ID'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_prompt=>'NIK Karyawan'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13763711706109407818)
,p_name=>'P90_EMP_ID_VALUE'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    EMP_ID',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764041827334387275)
,p_name=>'P90_EMP_JOB'
,p_item_sequence=>310
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_prompt=>'Jabatan & Masa Kerja'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764041931320387276)
,p_name=>'P90_EMP_JOB_VALUE'
,p_item_sequence=>320
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    EMP_JOB',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764042043863387277)
,p_name=>'P90_EMP_KPJ_NUM'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_prompt=>'No. KPJ'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764042062783387278)
,p_name=>'P90_EMP_KPJ_NUM_VALUE'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    EMP_KPJ_NUM',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13763711405490407815)
,p_name=>'P90_EMP_NAME'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_prompt=>'Nama Karyawan'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13763711512493407816)
,p_name=>'P90_EMP_NAME_VALUE'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    EMP_NAME',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13763711065746407812)
,p_name=>'P90_HEADER_ID'
,p_item_sequence=>50
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764948588457576681)
,p_name=>'P90_INC_CAUSE'
,p_item_sequence=>520
,p_item_plug_id=>wwv_flow_imp.id(13764458131281428016)
,p_prompt=>'Analisa Penyebab Kejadian &ensp;  :'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764948844821576683)
,p_name=>'P90_INC_CAUSE_1_VALUE'
,p_item_sequence=>540
,p_item_plug_id=>wwv_flow_imp.id(13764458131281428016)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    INC_CAUSE',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_grid_column=>4
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    BEGIN',
'        SELECT p.STATUS',
'        INTO v_status',
'        FROM XTD_PRTDV_INCIDENT_REPORT p',
'        WHERE p.ID = :P90_HEADER_ID;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            RETURN FALSE;',
'    END;',
'        IF v_status IN (''SUBMITTED'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'END;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764948683872576682)
,p_name=>'P90_INC_CAUSE_VALUE'
,p_is_required=>true
,p_item_sequence=>530
,p_item_plug_id=>wwv_flow_imp.id(13764458131281428016)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    INC_CAUSE',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>5
,p_begin_on_new_line=>'N'
,p_grid_column=>4
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    BEGIN',
'        SELECT p.STATUS',
'        INTO v_status',
'        FROM XTD_PRTDV_INCIDENT_REPORT p',
'        WHERE p.ID = :P90_HEADER_ID;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            RETURN FALSE;',
'    END;',
'        IF v_status IN (''NEW'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'END;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>wwv_flow_imp.id(109357921489794419828)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764948330913576678)
,p_name=>'P90_INC_CHRONOLOGY'
,p_item_sequence=>460
,p_item_plug_id=>wwv_flow_imp.id(13764458131281428016)
,p_prompt=>'Kronologi Kejadian &emsp;  :'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764948494703576680)
,p_name=>'P90_INC_CHRONOLOGY_1_VALUE'
,p_item_sequence=>500
,p_item_plug_id=>wwv_flow_imp.id(13764458131281428016)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    INC_CHRONOLOGY',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_grid_column=>4
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    BEGIN',
'        SELECT p.STATUS',
'        INTO v_status',
'        FROM XTD_PRTDV_INCIDENT_REPORT p',
'        WHERE p.ID = :P90_HEADER_ID;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            RETURN FALSE;',
'    END;',
'        IF v_status IN (''SUBMITTED'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'END;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764948446063576679)
,p_name=>'P90_INC_CHRONOLOGY_VALUE'
,p_is_required=>true
,p_item_sequence=>480
,p_item_plug_id=>wwv_flow_imp.id(13764458131281428016)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    INC_CHRONOLOGY',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>5
,p_begin_on_new_line=>'N'
,p_grid_column=>4
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    BEGIN',
'        SELECT p.STATUS',
'        INTO v_status',
'        FROM XTD_PRTDV_INCIDENT_REPORT p',
'        WHERE p.ID = :P90_HEADER_ID;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            RETURN FALSE;',
'    END;',
'        IF v_status IN (''NEW'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'END;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>wwv_flow_imp.id(109357921489794419828)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764042423711387281)
,p_name=>'P90_INC_DATE'
,p_item_sequence=>170
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_prompt=>'Tanggal Kejadian'
,p_format_mask=>'DD-MON-YYYY HH24:MI:SS'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764042542596387282)
,p_name=>'P90_INC_DATE_VALUE'
,p_item_sequence=>190
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_format_mask=>'DD-MON-YYYY'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    TO_CHAR(INC_DATE, ''DD-MON-YYYY'')',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764947603042576671)
,p_name=>'P90_INC_DESCRIPTION'
,p_item_sequence=>410
,p_item_plug_id=>wwv_flow_imp.id(13764458131281428016)
,p_prompt=>'Uraian Masalah &emsp;  :'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764947835825576673)
,p_name=>'P90_INC_DESCRIPTION_1_VALUE'
,p_item_sequence=>450
,p_item_plug_id=>wwv_flow_imp.id(13764458131281428016)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    INC_DESCRIPTION',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_grid_column=>4
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    BEGIN',
'        SELECT p.STATUS',
'        INTO v_status',
'        FROM XTD_PRTDV_INCIDENT_REPORT p',
'        WHERE p.ID = :P90_HEADER_ID;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            RETURN FALSE;',
'    END;',
'        IF v_status IN (''SUBMITTED'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'END;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764947757041576672)
,p_name=>'P90_INC_DESCRIPTION_VALUE'
,p_is_required=>true
,p_item_sequence=>430
,p_item_plug_id=>wwv_flow_imp.id(13764458131281428016)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    INC_DESCRIPTION',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>5
,p_begin_on_new_line=>'N'
,p_grid_column=>4
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    BEGIN',
'        SELECT p.STATUS',
'        INTO v_status',
'        FROM XTD_PRTDV_INCIDENT_REPORT p',
'        WHERE p.ID = :P90_HEADER_ID;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            RETURN FALSE;',
'    END;',
'        IF v_status IN (''NEW'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'END;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>wwv_flow_imp.id(109357921489794419828)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764948960488576684)
,p_name=>'P90_INC_IMPACT'
,p_item_sequence=>550
,p_item_plug_id=>wwv_flow_imp.id(13764458131281428016)
,p_prompt=>'Dampak Kejadian &emsp;  :'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764949117159576686)
,p_name=>'P90_INC_IMPACT_1_VALUE'
,p_item_sequence=>570
,p_item_plug_id=>wwv_flow_imp.id(13764458131281428016)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    INC_IMPACT',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_grid_column=>4
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    BEGIN',
'        SELECT p.STATUS',
'        INTO v_status',
'        FROM XTD_PRTDV_INCIDENT_REPORT p',
'        WHERE p.ID = :P90_HEADER_ID;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            RETURN FALSE;',
'    END;',
'        IF v_status IN (''SUBMITTED'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'END;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764949050263576685)
,p_name=>'P90_INC_IMPACT_VALUE'
,p_is_required=>true
,p_item_sequence=>560
,p_item_plug_id=>wwv_flow_imp.id(13764458131281428016)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    INC_IMPACT',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>5
,p_begin_on_new_line=>'N'
,p_grid_column=>4
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    BEGIN',
'        SELECT p.STATUS',
'        INTO v_status',
'        FROM XTD_PRTDV_INCIDENT_REPORT p',
'        WHERE p.ID = :P90_HEADER_ID;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            RETURN FALSE;',
'    END;',
'        IF v_status IN (''NEW'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'END;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>wwv_flow_imp.id(109357921489794419828)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764042614430387283)
,p_name=>'P90_INC_LOCATION'
,p_item_sequence=>290
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_prompt=>'Lokasi Kejadian'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764042750411387284)
,p_name=>'P90_INC_LOCATION_VALUE'
,p_item_sequence=>300
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    INC_LOCATION',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13763711244803407813)
,p_name=>'P90_INC_REPORT_NUM'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_prompt=>'Nomor Laporan'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764145476410922786)
,p_name=>'P90_INC_REPORT_NUM_HEADER'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(13764145205544922783)
,p_prompt=>'Nomor Laporan:'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_grid_column=>9
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#:margin-right-none'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764145586213922787)
,p_name=>'P90_INC_REPORT_NUM_HEADER_VALUE'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(13764145205544922783)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    INC_REPORT_NUM',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_grid_column=>11
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#:margin-left-none'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13763711360551407814)
,p_name=>'P90_INC_REPORT_NUM_VALUE'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    INC_REPORT_NUM',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764146762447922798)
,p_name=>'P90_INC_TIMELAPSE'
,p_item_sequence=>250
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_prompt=>'Jam Kejadian'
,p_format_mask=>'DD-MON-YYYY HH24:MI:SS'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764146811120922799)
,p_name=>'P90_INC_TIMELAPSE_VALUE'
,p_item_sequence=>260
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_format_mask=>'DD-MON-YYYY HH24:MI'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    TO_CHAR(INC_DATE, ''HH24:MI'') || '' WIB''',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764949203447576687)
,p_name=>'P90_INC_TREATMENT_PLAN'
,p_item_sequence=>580
,p_item_plug_id=>wwv_flow_imp.id(13764458131281428016)
,p_prompt=>'Tindakan Perbaikan <br> atau Pencegahan &emsp;  :'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764949417998576689)
,p_name=>'P90_INC_TREATMENT_PLAN_1_VALUE'
,p_item_sequence=>600
,p_item_plug_id=>wwv_flow_imp.id(13764458131281428016)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    INC_TREATMENT_PLAN',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_grid_column=>4
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    BEGIN',
'        SELECT p.STATUS',
'        INTO v_status',
'        FROM XTD_PRTDV_INCIDENT_REPORT p',
'        WHERE p.ID = :P90_HEADER_ID;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            RETURN FALSE;',
'    END;',
'        IF v_status IN (''SUBMITTED'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'END;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764949355624576688)
,p_name=>'P90_INC_TREATMENT_PLAN_VALUE'
,p_is_required=>true
,p_item_sequence=>590
,p_item_plug_id=>wwv_flow_imp.id(13764458131281428016)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    INC_TREATMENT_PLAN',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>5
,p_begin_on_new_line=>'N'
,p_grid_column=>4
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    BEGIN',
'        SELECT p.STATUS',
'        INTO v_status',
'        FROM XTD_PRTDV_INCIDENT_REPORT p',
'        WHERE p.ID = :P90_HEADER_ID;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            RETURN FALSE;',
'    END;',
'        IF v_status IN (''NEW'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'END;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>wwv_flow_imp.id(109357921489794419828)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764457841639428013)
,p_name=>'P90_INC_TYPE'
,p_item_sequence=>360
,p_item_plug_id=>wwv_flow_imp.id(13764458131281428016)
,p_prompt=>'Jenis Kejadian &emsp;  :'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764457942214428014)
,p_name=>'P90_INC_TYPE_1_VALUE'
,p_item_sequence=>400
,p_item_plug_id=>wwv_flow_imp.id(13764458131281428016)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    INC_TYPE',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_grid_column=>4
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    BEGIN',
'        SELECT p.STATUS',
'        INTO v_status',
'        FROM XTD_PRTDV_INCIDENT_REPORT p',
'        WHERE p.ID = :P90_HEADER_ID;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            RETURN FALSE;',
'    END;',
'        IF v_status IN (''SUBMITTED'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'END;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764458016604428015)
,p_name=>'P90_INC_TYPE_VALUE'
,p_item_sequence=>380
,p_item_plug_id=>wwv_flow_imp.id(13764458131281428016)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    INC_TYPE',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>'STATIC2:Kecelakaan Kerja;Kecelakaan Kerja,Non Kecelakaan Kerja;Non Kecelakaan Kerja'
,p_begin_on_new_line=>'N'
,p_grid_column=>4
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    BEGIN',
'        SELECT p.STATUS',
'        INTO v_status',
'        FROM XTD_PRTDV_INCIDENT_REPORT p',
'        WHERE p.ID = :P90_HEADER_ID;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            RETURN FALSE;',
'    END;',
'        IF v_status IN (''NEW'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'END;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>wwv_flow_imp.id(109357921489794419828)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764145710346922788)
,p_name=>'P90_PIC'
,p_item_sequence=>390
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_prompt=>'Yang Mengetahui <br> (Atasan / PIC)'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764145849107922789)
,p_name=>'P90_PIC_VALUE'
,p_item_sequence=>400
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    EMP_SUPERIOR',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    EMAIL',
'FROM ',
'    XTD_USER_EMP',
'ORDER BY ID',
';'))
,p_lov_display_null=>'YES'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    BEGIN',
'        SELECT p.STATUS',
'        INTO v_status',
'        FROM XTD_PRTDV_INCIDENT_REPORT p',
'        WHERE p.ID = :P90_HEADER_ID;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            RETURN FALSE;',
'    END;',
'        IF v_status IN (''NEW'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'END;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>wwv_flow_imp.id(109357921489794419828)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'Y',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'Y',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764146259052922793)
,p_name=>'P90_PIC_VALUE_1'
,p_item_sequence=>410
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    EMP_SUPERIOR',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    BEGIN',
'        SELECT p.STATUS',
'        INTO v_status',
'        FROM XTD_PRTDV_INCIDENT_REPORT p',
'        WHERE p.ID = :P90_HEADER_ID;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            RETURN FALSE;',
'    END;',
'        IF v_status IN (''SUBMITTED'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'END;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764144636916922777)
,p_name=>'P90_STATUS'
,p_item_sequence=>450
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_prompt=>'Status'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764144700753922778)
,p_name=>'P90_STATUS_VALUE'
,p_item_sequence=>460
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    STATUS',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764456901742428004)
,p_name=>'P90_TIMEPICKER'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(13764456850796428003)
,p_format_mask=>'HH24:MI'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_tag_attributes=>'class="apex-item-timepicker"'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--stretchInputs'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764145870475922790)
,p_name=>'P90_UPDATED_DATE'
,p_item_sequence=>420
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_prompt=>'Di-submit pada'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764146013338922791)
,p_name=>'P90_UPDATED_DATE_VALUE'
,p_item_sequence=>430
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    BEGIN',
'        SELECT p.STATUS',
'        INTO v_status',
'        FROM XTD_PRTDV_INCIDENT_REPORT p',
'        WHERE p.ID = :P90_HEADER_ID;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            RETURN FALSE;',
'    END;',
'        IF v_status IN (''NEW'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'END;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13764146085313922792)
,p_name=>'P90_UPDATED_DATE_VALUE_1'
,p_item_sequence=>440
,p_item_plug_id=>wwv_flow_imp.id(13763711025333407811)
,p_format_mask=>'DD-MON-YYYY HH24:MI:SS'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    TO_CHAR(UPDATED_DATE, ''DD-MON-YYYY HH24:MI:SS'') || '' WIB''',
'FROM ',
'    XTD_PRTDV_INCIDENT_REPORT',
'WHERE',
'    ID = :P90_HEADER_ID',
';'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    BEGIN',
'        SELECT p.STATUS',
'        INTO v_status',
'        FROM XTD_PRTDV_INCIDENT_REPORT p',
'        WHERE p.ID = :P90_HEADER_ID;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            RETURN FALSE;',
'    END;',
'        IF v_status IN (''SUBMITTED'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'END;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(13764454529439427980)
,p_validation_name=>'Value Required'
,p_static_id=>'value-required'
,p_validation_sequence=>10
,p_validation=>'P90_PIC_VALUE'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Atasan / PIC must have a value.'
,p_when_button_pressed=>wwv_flow_imp.id(13764144780169922779)
,p_associated_item=>wwv_flow_imp.id(13764145849107922789)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13764947990381576675)
,p_name=>'CLEAR'
,p_static_id=>'clear'
,p_event_sequence=>50
,p_condition_element=>'P90_STATUS_VALUE'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'NEW'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13764948092998576676)
,p_event_id=>wwv_flow_imp.id(13764947990381576675)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_static_id=>'native-clear'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P90_INC_TYPE_VALUE,P90_INC_DESCRIPTION_VALUE,P90_PIC_VALUE,P90_INC_CHRONOLOGY_VALUE'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13764456192179427997)
,p_name=>'Hide Edit Button'
,p_static_id=>'hide-edit-button'
,p_event_sequence=>20
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
,p_display_when_type=>'FUNCTION_BODY'
,p_display_when_cond=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    BEGIN',
'        SELECT p.STATUS',
'        INTO v_status',
'        FROM XTD_PRTDV_INCIDENT_REPORT p',
'        WHERE p.ID = :P90_HEADER_ID;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            RETURN FALSE;',
'    END;',
'        IF v_status IN (''NEW'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'END;'))
,p_display_when_cond2=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13764456347417427998)
,p_event_id=>wwv_flow_imp.id(13764456192179427997)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.region("incident_report_lines").call("getActions").hide("edit");')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13764455784255427993)
,p_name=>'Hide Save Button'
,p_static_id=>'hide-save-button'
,p_event_sequence=>10
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
,p_display_when_type=>'FUNCTION_BODY'
,p_display_when_cond=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    BEGIN',
'        SELECT p.STATUS',
'        INTO v_status',
'        FROM XTD_PRTDV_INCIDENT_REPORT p',
'        WHERE p.ID = :P90_HEADER_ID;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            RETURN FALSE;',
'    END;',
'        IF v_status IN (''NEW'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'END;'))
,p_display_when_cond2=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13764455928800427994)
,p_event_id=>wwv_flow_imp.id(13764455784255427993)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.region("incident_report_lines").call("getActions").hide("save");')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13764456453000427999)
,p_name=>'Show Edit Button'
,p_static_id=>'show-edit-button'
,p_event_sequence=>30
,p_triggering_element_type=>'COLUMN'
,p_triggering_region_id=>wwv_flow_imp.id(13764043732077387294)
,p_triggering_element=>'INC_TYPE,INC_DESCRIPTION,INC_CHRONOLOGY,INC_CAUSE,INC_IMPACT,INC_TREATMENT_PLAN'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_display_when_type=>'FUNCTION_BODY'
,p_display_when_cond=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    BEGIN',
'        SELECT p.STATUS',
'        INTO v_status',
'        FROM XTD_PRTDV_INCIDENT_REPORT p',
'        WHERE p.ID = :P90_HEADER_ID;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            RETURN FALSE;',
'    END;',
'        IF v_status IN (''NEW'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'END;'))
,p_display_when_cond2=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13764456510778428000)
,p_event_id=>wwv_flow_imp.id(13764456453000427999)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.region("incident_report_lines").call("getActions").show("edit"); ')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13764456003443427995)
,p_name=>'Show Save Button'
,p_static_id=>'show-save-button'
,p_event_sequence=>40
,p_triggering_element_type=>'COLUMN'
,p_triggering_region_id=>wwv_flow_imp.id(13764043732077387294)
,p_triggering_element=>'INC_TYPE,INC_DESCRIPTION,INC_CHRONOLOGY,INC_CAUSE,INC_IMPACT,INC_TREATMENT_PLAN'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_display_when_type=>'FUNCTION_BODY'
,p_display_when_cond=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    BEGIN',
'        SELECT p.STATUS',
'        INTO v_status',
'        FROM XTD_PRTDV_INCIDENT_REPORT p',
'        WHERE p.ID = :P90_HEADER_ID;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            RETURN FALSE;',
'    END;',
'        IF v_status IN (''NEW'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'END;'))
,p_display_when_cond2=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13764456125229427996)
,p_event_id=>wwv_flow_imp.id(13764456003443427995)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.region("incident_report_lines").call("getActions").show("save");')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13764947934517576674)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get INC_DESCRIPTION'
,p_static_id=>'get-inc-description'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    MERGE INTO XTD_PRTDV_INCIDENT_REPORT tgt',
'    USING (',
'        SELECT ',
'            :P90_HEADER_ID AS ID,',
'            :P90_INC_DESCRIPTION_VALUE AS INC_DESCRIPTION,',
'            FROM_TZ(CAST(SYSTIMESTAMP AS TIMESTAMP), ''UTC'') AT TIME ZONE ''+07:00'' AS UPDATED_DATE',
'        FROM dual',
'    ) src',
'    ON (tgt.ID = src.ID)',
'    WHEN MATCHED THEN',
'        UPDATE SET ',
'            tgt.INC_DESCRIPTION = src.INC_DESCRIPTION,',
'            tgt.UPDATED_DATE = src.UPDATED_DATE',
'    WHEN NOT MATCHED THEN',
'        INSERT (ID, INC_DESCRIPTION, UPDATED_DATE)',
'        VALUES (src.ID, src.INC_DESCRIPTION, src.UPDATED_DATE);',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13764144780169922779)
,p_internal_uid=>39404071789943205
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13764458220274428017)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get INC_TYPE'
,p_static_id=>'get-inc-type'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    MERGE INTO XTD_PRTDV_INCIDENT_REPORT tgt',
'    USING (',
'        SELECT ',
'            :P90_HEADER_ID AS ID,',
'            :P90_INC_TYPE_VALUE AS INC_TYPE,',
'            FROM_TZ(CAST(SYSTIMESTAMP AS TIMESTAMP), ''UTC'') AT TIME ZONE ''+07:00'' AS UPDATED_DATE',
'        FROM dual',
'    ) src',
'    ON (tgt.ID = src.ID)',
'    WHEN MATCHED THEN',
'        UPDATE SET ',
'            tgt.INC_TYPE = src.INC_TYPE,',
'            tgt.UPDATED_DATE = src.UPDATED_DATE',
'    WHEN NOT MATCHED THEN',
'        INSERT (ID, INC_TYPE, UPDATED_DATE)',
'        VALUES (src.ID, src.INC_TYPE, src.UPDATED_DATE);',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13764144780169922779)
,p_internal_uid=>38914357546794548
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13764454387624427979)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get PIC Value'
,p_static_id=>'get-pic-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    MERGE INTO XTD_PRTDV_INCIDENT_REPORT tgt',
'    USING (',
'        SELECT ',
'            :P90_HEADER_ID AS ID,',
'            :P90_PIC_VALUE AS PIC,',
'            FROM_TZ(CAST(SYSTIMESTAMP AS TIMESTAMP), ''UTC'') AT TIME ZONE ''+07:00'' AS UPDATED_DATE',
'        FROM dual',
'    ) src',
'    ON (tgt.ID = src.ID)',
'    WHEN MATCHED THEN',
'        UPDATE SET ',
'            tgt.EMP_SUPERIOR = src.PIC,',
'            tgt.UPDATED_DATE = src.UPDATED_DATE',
'    WHEN NOT MATCHED THEN',
'        INSERT (ID, EMP_SUPERIOR, UPDATED_DATE)',
'        VALUES (src.ID, src.PIC, src.UPDATED_DATE);',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13764144780169922779)
,p_internal_uid=>38910524896794510
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13764144253167922773)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(13764043732077387294)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'Incident Report Lines - Save Interactive Grid Data'
,p_static_id=>'incident-report-lines-save-interactive-grid-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>38600390440289304
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13764145098867922782)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Submit (Submitted Status)'
,p_static_id=>'submit-submitted-status'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'',
'    UPDATE XTD_PRTDV_INCIDENT_REPORT',
'    SET ',
'        STATUS = ''SUBMITTED'',',
'        UPDATED_DATE = FROM_TZ(CAST(SYSTIMESTAMP AS TIMESTAMP), ''UTC'') AT TIME ZONE ''+07:00''',
'    WHERE ID = :P90_HEADER_ID;',
'',
'COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13764144780169922779)
,p_process_success_message=>'Incident Report berhasil di-submit.'
,p_internal_uid=>38601236140289313
);
wwv_flow_imp.component_end;
end;
/
