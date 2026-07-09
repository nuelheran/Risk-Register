prompt --application/pages/page_00030
begin
--   Manifest
--     PAGE: 00030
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
 p_id=>30
,p_name=>'Department Risk Heatmap'
,p_alias=>'RISK-HEATMAP'
,p_step_title=>'Risk Heatmap'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(119609025999713557955)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109397862365125917551)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357861984244419791)
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_menu_id=>wwv_flow_imp.id(109357746248383419721)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>wwv_flow_imp.id(109357924295601419830)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109370852321126782596)
,p_plug_name=>'<i>&P30_DEPARTMENT_TITLE.</i>'
,p_static_id=>'i-p30-department-title-i'
,p_region_name=>'risk_heatmap_non_admin'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- WITH final_data AS',
'--   (SELECT dt.department_id,',
'--     count(*) total_risks',
'--   FROM xtd_prtdv_dept_kpi dt',
'--   GROUP BY dt.department_id ',
'--   )',
'-- SELECT dept.ID heat_map_id, -- Primary key of the Table',
'--        dept.risk_owner heatmap_tootltip,',
'--        apex_string.get_initials(dept.dept_code,6) heatmap_label, -- Initials',
'--        apex_util.prepare_url (''f?p=''||:app_id||'':1:''||:app_session||'':::1:P1_ID:''||1) heatmap_link,',
'--        fd.total_risks heatmap_value -- Note: It must be a number field',
'--   FROM xtd_prtdv_dept_kpi dept,',
'--        final_data fd',
'--  WHERE 1          = 1',
'--    AND dept.department_id = fd.department_id',
'--  ORDER BY fd.total_risks DESC;',
'',
'WITH final_data AS',
'    (SELECT dt.risk_id,',
'      count(*) AS total_risks',
'      FROM xtd_prtdv_dept_kpi dt',
'      WHERE dt.risk_owner = (SELECT department FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username)',
'      GROUP BY dt.risk_id',
'    )',
'SELECT cat.ID heat_map_id, -- Primary key of the Table',
'       cat.CATEGORY || '' ('' || cat.RISK_ID || '')'' heatmap_tooltip, ',
'       apex_string.get_initials(cat.CATEGORY, 3) heatmap_label, -- Initials   ',
'       apex_util.prepare_url (''f?p=''||:app_id||'':29:''||:app_session||''::::P29_RISK_ID:'' || cat.RISK_ID) heatmap_link,  ',
'       fd.total_risks heatmap_value -- Note: It must be a number field',
'  FROM xtd_prtdv_categories cat,',
'       final_data fd',
' WHERE 1 = 1',
'    AND cat.risk_id = fd.risk_id',
' ORDER BY fd.total_risks ASC;'))
,p_plug_source_type=>'PLUGIN_ORCLKING.HEATMAP.REPORT'
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'NOT APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => 101,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'' )'))
,p_plug_display_when_cond2=>'PLSQL'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109396817959425426722)
,p_plug_name=>'<i>&P30_DEPARTMENT_TITLE.</i>'
,p_static_id=>'i-p30-department-title-i-2'
,p_region_name=>'risk_heatmap_admin'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'WITH final_data AS',
'    (SELECT dt.risk_id,',
'      count(*) AS total_risks',
'      FROM xtd_prtdv_dept_kpi dt',
'      WHERE dt.risk_owner = (SELECT department FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username)',
'      GROUP BY dt.risk_id',
'    )',
'SELECT cat.ID heat_map_id, -- Primary key of the Table',
'       cat.CATEGORY || '' ('' || cat.RISK_ID || '')'' heatmap_tooltip, ',
'       apex_string.get_initials(cat.CATEGORY, 3) heatmap_label, -- Initials   ',
'       apex_util.prepare_url (''f?p=''||:app_id||'':29:''||:app_session||''::::P29_RISK_ID:'' || cat.RISK_ID) heatmap_link,  ',
'       fd.total_risks heatmap_value -- Note: It must be a number field',
'  FROM xtd_prtdv_categories cat,',
'       final_data fd',
' WHERE 1 = 1',
'    AND cat.risk_id = fd.risk_id',
' ORDER BY fd.total_risks ASC;'))
,p_plug_source_type=>'PLUGIN_ORCLKING.HEATMAP.REPORT'
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => 101,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'' )'))
,p_plug_display_when_cond2=>'PLSQL'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109370849672468782569)
,p_name=>'P30_DEPARTMENT_TITLE'
,p_item_sequence=>10
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT department ',
'FROM xtd_user_emp ',
'WHERE UPPER(username) = apex_custom_auth.get_username;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109370852430966782597)
,p_name=>'P30_DEPT'
,p_item_sequence=>50
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109370849746337782570)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Region Title'
,p_static_id=>'set-region-title'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  v_department VARCHAR2(100);',
'BEGIN',
'  SELECT department INTO v_department',
'  FROM xtd_user_emp',
'  WHERE department = (SELECT department FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username)',
'  AND ROWNUM = 1;',
'',
'  IF v_department IS NOT NULL THEN',
'  APEX_UTIL.SET_SESSION_STATE(''P30_DEPARTMENT_TITLE'', ''Department Risk Heatmap - '' || v_department);',
'  ELSE',
'  APEX_UTIL.SET_SESSION_STATE(''P30_DEPARTMENT_TITLE'', ''Department Not Found'');',
'  END IF;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>31857959762445210
);
wwv_flow_imp.component_end;
end;
/
