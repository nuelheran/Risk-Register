prompt --application/pages/page_00023
begin
--   Manifest
--     PAGE: 00023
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
 p_id=>23
,p_name=>'Risk Heatmap (All Dept)'
,p_alias=>'HEATMAP'
,p_step_title=>'Risk Heatmap'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/* ----------------------------------------------------------------------- */',
'#download_button {',
'    display: flex;',
'    align-items: center;',
'    justify-content: center;',
'}',
'#download_button .t-Icon {',
'    position: relative;',
'    animation: none;',
'    transition: transform 0.3s ease;',
'}',
'#download_button:hover .t-Icon {',
'    animation: moveDown 0.8s ease-in-out infinite;',
'}',
'@keyframes moveDown {',
'    0% {',
'        transform: translateY(3px);',
'    }',
'    50% {',
'        transform: translateY(-3px);',
'    }',
'    100% {',
'        transform: translateY(3px);',
'    }',
'}',
'/* ----------------------------------------------------------------------- */',
'#apex-edit-view{',
'    border-color: #000000;',
'}',
'body {',
'    width: 100%;',
'    overflow-x: hidden;',
'}',
'#heatmap-controls {',
'    position: relative;',
'    display: inline-block;',
'    top: 10px;',
'    left: 50%;',
'    transform: translateX(-50%);',
'    /* z-index: 1000; */',
'    /* width: 100%; */',
'    overflow-x: hidden;',
'}',
'.collapsed {',
'    display: none;',
'}',
'',
'#collapse-expand-btn {',
'    /* width: 150px; */',
'    /* height: 25px; */',
'    width: 170px;',
'    height: 40px;',
'    display: inline-block;',
'    background: linear-gradient(90deg, #22d3ee, #8b5cf6, #ec4899);',
'    background-size: 160% 160%;',
'    color: #05070d;',
'    text-align: center;',
'    cursor: pointer;',
'    margin-bottom: 20px;',
'    border-radius: 999px;',
'    border: none;',
'    font-size: 12px;',
'    font-weight: 800;',
'    box-shadow: 0 6px 18px rgba(139,92,246,.35);',
'    transition: background-position .35s ease, box-shadow .25s ease, color .2s ease;',
'    white-space: nowrap;',
'}',
'#collapse-expand-btn:hover {',
'    background-position: 100% 0%;',
'    box-shadow: 0 8px 24px rgba(236,72,153,.45);',
'    border: none;',
'}',
'#expand-icon {',
'    margin-top: 1px;',
'}',
'.region-grandparent{',
'    position: relative;',
'    display: flex;',
'    flex-wrap: wrap;',
'    text-align: center;',
'    align-items: center;',
'    min-width: fit-content;',
'    justify-content: center;',
'}',
'.region-parent{',
'    position: relative;',
'    display: flex;',
'    flex-wrap: nowrap;',
'    max-width: fit-content;',
'    min-width: fit-content;',
'    text-align: center;',
'    align-items: center;',
'    justify-content: center;',
'}',
'.region {',
'    position: relative;',
'    max-width: fit-content;',
'    min-width: fit-content;',
'    max-height: fit-content;',
'    align-items: center;',
'    text-align: center;',
'    height: fit-content;',
'    justify-content: center;',
'    margin: 0 auto;',
'    width: 100%;',
'    display: flex;',
'    flex-direction: column;',
'    flex-wrap: nowrap;',
'}',
'',
'.heatmap-block {',
'  position: relative;',
'  width: 72px;',
'  height: 72px;',
'  display: flex;',
'  justify-content: center;',
'  align-items: center;',
'  margin: 2px;',
'  cursor: pointer;',
'  overflow: hidden;',
'  border-radius: 14px;',
'  border: 1px solid rgba(255,255,255,.14);',
'  box-shadow: 0 6px 16px rgba(0,0,0,.35), inset 0 1px 0 rgba(255,255,255,.16);',
'  transition: all 0.3s;',
'}',
'.heatmap-block:hover {',
'  transform: scale(1.1);',
'  box-shadow: 0 10px 26px rgba(0,0,0,.5), inset 0 1px 0 rgba(255,255,255,.25);',
'}',
'.heatmap-block:hover .heatmap-value {',
'  display: block;',
'  font-size: 16px;',
'  margin-top: -12px;',
'}',
'.heatmap-block:hover .heatmap-label {',
'  margin-bottom: 14px;',
'}',
'.heatmap-block:hover .heatmap-label.low-to-medium,',
'.heatmap-block:hover .heatmap-label.medium-to-high {',
'    margin-bottom: 25px;',
'}',
'.heatmap-block:hover .heatmap-value.low-to-medium,',
'.heatmap-block:hover .heatmap-value.medium-to-high {',
'    display: block;',
'    font-size: 14;',
'    margin-top: -10px;',
'}',
'.heatmap-value {',
'  display: block;',
'  position: absolute;',
'  top: 50%;',
'  left: 50%;',
'  transform: translate(-50%, 50%);',
'  font-weight: bold;',
'  font-size: 14px;',
'  text-align: center;',
'  transition: all 0.3s;',
'  margin-top: -2px;',
'}',
'.heatmap-matrix {',
'  display: flex;',
'  align-items: center;',
'  text-align: center;',
'  justify-content: center;',
'  min-width: fit-content;',
'  max-width: 100%;',
'  margin: 0 auto;',
'}',
'',
'.heatmap-high {',
'  background: linear-gradient(160deg, rgba(239,68,68,.92) 0%, rgba(153,27,27,.92) 100%);',
'  box-shadow: 0 0 18px rgba(239,68,68,.35);',
'}',
'.heatmap-block.heatmap-high .heatmap-label,',
'.heatmap-block.heatmap-high .heatmap-value {',
'  color: #fff5f5;',
'}',
'',
'.heatmap-medium-high {',
'  background: linear-gradient(160deg, rgba(249,115,22,.92) 0%, rgba(194,65,12,.9) 100%);',
'  box-shadow: 0 0 18px rgba(249,115,22,.32);',
'}',
'.heatmap-block.heatmap-medium-high .heatmap-label,',
'.heatmap-block.heatmap-medium-high .heatmap-value {',
'  color: #fff8f0;',
'}',
'',
'.heatmap-medium {',
'  background: linear-gradient(160deg, rgba(234,179,8,.94) 0%, rgba(161,98,7,.88) 100%);',
'  box-shadow: 0 0 18px rgba(234,179,8,.30);',
'}',
'.heatmap-block.heatmap-medium .heatmap-label,',
'.heatmap-block.heatmap-medium .heatmap-value {',
'  color: #241a00;',
'}',
'',
'.heatmap-medium-low {',
'  background: linear-gradient(160deg, rgba(34,197,94,.92) 0%, rgba(21,128,61,.9) 100%);',
'  box-shadow: 0 0 18px rgba(34,197,94,.32);',
'}',
'.heatmap-block.heatmap-medium-low .heatmap-label,',
'.heatmap-block.heatmap-medium-low .heatmap-value {',
'  color: #f0fff6;',
'}',
'',
'.heatmap-low {',
'  background: linear-gradient(160deg, rgba(134,239,172,.90) 0%, rgba(74,222,128,.88) 100%);',
'  box-shadow: 0 0 18px rgba(134,239,172,.30);',
'}',
'.heatmap-block.heatmap-low .heatmap-label,',
'.heatmap-block.heatmap-low .heatmap-value {',
'  color: #06210f;',
'}',
'',
'.heatmap-label {',
'  display: block;',
'  text-align: center;',
'  font-size: 12px;',
'  font-weight: 450;',
'  transition: all 0.3s;',
'}',
'.heatmap-label-x {',
'  text-align: center;',
'  font-size: 14px;',
'  color: #eef2ff;',
'  font-weight: bold;',
'  margin-top: -2px;',
'  text-shadow: 0 0 8px rgba(34,211,238,.25);',
'}',
'.heatmap-label-y {',
'  display: flex;',
'  text-align: center;',
'  align-items: center;',
'  justify-content: center;',
'  font-size: 14px;',
'  color: #eef2ff;',
'  font-weight: bold;',
'  transform: rotate(-90deg);',
'  margin-right: -15px;',
'  margin-top: -20px;',
'  flex-wrap: nowrap;',
'  text-shadow: 0 0 8px rgba(34,211,238,.25);',
'}',
'#risk_id_column{',
'    min-width: 90px;',
'}',
'#period_column{',
'    min-width: 90px;',
'}',
'#risk_owner_column{',
'    min-width: 100px;',
'}',
'#kpi_column{',
'    min-width: 200px;',
'}',
'#activity_column{',
'    min-width: 200px;',
'}',
'#loss_event_column{',
'    min-width: 200px;',
'}',
''))
,p_step_template=>wwv_flow_imp.id(119609025999713557955)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'10'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109365981621698948812)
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
 p_id=>wwv_flow_imp.id(109403173344961239540)
,p_plug_name=>'<p style="text-align:center;">Department Risk Heatmap <br> <i> - &P23_TITLE. - </i></p>'
,p_static_id=>'p-style-text-align-center-department-risk-heatmap-br-i-p23-title-i-p'
,p_region_name=>'risk_heatmap_non_admin'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>100
,p_plug_grid_column_span=>5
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
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109364937215998457983)
,p_plug_name=>'<p style="text-align:center;">Departments Risk Heatmap Spread <br> <i> - All Departments - </i> </p>'
,p_static_id=>'p-style-text-align-center-departments-risk-heatmap-spread-br-i-all-departments-i-p'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>70
,p_plug_grid_column_span=>5
,p_plug_display_column=>2
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- WITH final_data AS',
'--   (SELECT dt.department_id,',
'--     count(*) total_risks',
'--   FROM xtd_prtdv_dept_kpi dt',
'--   GROUP BY dt.department_id ',
'--   )',
'-- SELECT dept.ID heat_map_id,',
'--        dept.risk_owner heatmap_tootltip,',
'--        apex_string.get_initials(dept.dept_code,6) heatmap_label, -- Initials',
'--        apex_util.prepare_url (''f?p=''||:app_id||'':1:''||:app_session||'':::1:P1_ID:''||1) heatmap_link,',
'--        fd.total_risks heatmap_value ',
'--   FROM xtd_prtdv_dept_kpi dept,',
'--        final_data fd',
'--  WHERE 1          = 1',
'--    AND dept.department_id = fd.department_id',
'--  ORDER BY fd.total_risks DESC;',
'',
'WITH final_data AS',
'    (SELECT dt.department_id,',
'      count(*) AS total_risks',
'      FROM xtd_prtdv_dept_kpi dt',
'      GROUP BY dt.department_id',
'    )',
'SELECT dept.ID heat_map_id, ',
'       dept.department || '' ',
'- '' || dept.division heatmap_tooltip, ',
'       apex_string.get_initials(dept.department || dept.division_id, 3) heatmap_label, -- Initials   ',
'       apex_util.prepare_url (''f?p=''||:app_id||'':28:''||:app_session||''::::P28_DEPT_ID:'' || dept.ID) heatmap_link,  ',
'       fd.total_risks heatmap_value',
'  FROM xtd_prtdv_department dept,',
'       final_data fd',
' WHERE 1 = 1',
'    AND dept.ID = fd.department_id',
' ORDER BY fd.total_risks ASC;'))
,p_plug_source_type=>'PLUGIN_ORCLKING.HEATMAP.REPORT'
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => 101,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'' )'))
,p_plug_display_when_cond2=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109374021094219994161)
,p_plug_name=>'<p style="text-align:center;">Inherent Risk Heatmap <br> <i> - &P23_TITLE. Division - </i></p>'
,p_static_id=>'p-style-text-align-center-inherent-risk-heatmap-br-i-p23-title-division-i-p'
,p_region_template_options=>'#DEFAULT#:js-showMaximizeButton:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>170
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  l_heatmap_id      VARCHAR2(50);',
'  l_heatmap_tooltip VARCHAR2(50);',
'  l_heatmap_label   VARCHAR2(50);',
'  l_heatmap_link    VARCHAR2(255);',
'  l_heatmap_value   NUMBER;',
'  l_matrix_css      VARCHAR2(255);',
'',
'  CURSOR c_risk_data is',
'    SELECT',
'      ovr.id,',
'      ovr.impact || '' - '' || ovr.likelihood AS heatmap_id,',
'      apex_string.get_initials(ovr.overall, 6) AS heatmap_label,',
'      apex_util.prepare_url(''f?p=''||:APP_ID||'':31:''||:APP_SESSION||''::::P31_DEPT_ID_2:'' || ovr.id) AS heatmap_link,',
'      ovr.no_matrix,',
'      COUNT(dept.id) AS heatmap_value,',
'      ovr.overall',
'    FROM',
'      xtd_prtdv_overall ovr',
'      LEFT JOIN xtd_prtdv_dept_kpi dept ON ovr.id = dept.inherent_overall_id',
'      AND (SELECT ue.division ',
'           FROM xtd_user_emp ue ',
'           WHERE UPPER(ue.username) = apex_custom_auth.get_username',
'           ) = dept.division ',
'    GROUP BY',
'      ovr.id,',
'      ovr.impact || '' - '' || ovr.likelihood,',
'      apex_string.get_initials(ovr.overall, 6),',
'      apex_util.prepare_url(''f?p=''||:APP_ID||'':31:''||:APP_SESSION||''::::P31_DEPT_ID_2:'' || ovr.id),',
'      ovr.no_matrix,',
'      ovr.overall',
'    ORDER BY',
'      ovr.no_matrix; ',
'',
'  TYPE t_heatmap_data IS TABLE OF c_risk_data%ROWTYPE INDEX BY PLS_INTEGER;',
'  l_heatmap_data t_heatmap_data;',
'  l_row_count    PLS_INTEGER := 0;',
'  l_col_count    CONSTANT PLS_INTEGER := 5;',
'',
'BEGIN',
'  OPEN c_risk_data;',
'  FETCH c_risk_data BULK COLLECT INTO l_heatmap_data;',
'  CLOSE c_risk_data;',
'',
'  -- Output HTML for IMPACT label',
'  htp.p(''<div class="heatmap-label-y">IMPACT</div>'');',
'  htp.p(''<div class="heatmap-matrix">'');',
'',
'  FOR i IN REVERSE l_heatmap_data.FIRST .. l_heatmap_data.LAST LOOP',
'    l_heatmap_id      := l_heatmap_data(i).heatmap_id;',
'    l_heatmap_tooltip := l_heatmap_data(i).heatmap_id;',
'    l_heatmap_label   := l_heatmap_data(i).heatmap_label;',
'    l_heatmap_link    := l_heatmap_data(i).heatmap_link;',
'    l_heatmap_value   := l_heatmap_data(i).heatmap_value;',
'',
'    -- Determine matrix CSS based on overall value',
'    CASE l_heatmap_data(i).overall',
'      WHEN ''Low'' THEN l_matrix_css := ''heatmap-low'';',
'      WHEN ''Low to Medium'' THEN ',
'        l_matrix_css := ''heatmap-medium-low''; ',
'        l_heatmap_label := ''Low to Medium''; ',
'      WHEN ''Medium'' THEN l_matrix_css := ''heatmap-medium'';',
'      WHEN ''Medium to High'' THEN ',
'        l_matrix_css := ''heatmap-medium-high''; ',
'        l_heatmap_label := ''Medium to High''; ',
'      WHEN ''High'' THEN l_matrix_css := ''heatmap-high'';',
'      ELSE l_matrix_css := ''heatmap-low''; ',
'    END CASE;',
'',
'    -- Determine font size and line spacing based on label type',
'    DECLARE',
'      l_font_size NUMBER;',
'      l_line_height VARCHAR2(10);',
'      l_additional_class VARCHAR2(50);',
'    BEGIN',
'      IF l_heatmap_data(i).overall IN (''Low to Medium'', ''Medium to High'') THEN',
'        l_font_size := 10; ',
'        l_line_height := ''1.2''; ',
'        l_additional_class := ''low-to-medium''; ',
'      ELSE',
'        l_font_size := 12; ',
'        l_line_height := ''1.4''; ',
'        l_additional_class := NULL; ',
'      END IF;',
'',
'      -- Output HTML for each matrix block',
'      htp.p(''<div class="heatmap-block '' || l_matrix_css || ''" title="'' || l_heatmap_tooltip || ''" onclick="location.href='''''' || l_heatmap_link || ''''''">'');',
'      htp.p(''<span class="heatmap-label '' || l_additional_class || ''" style="font-size: '' || l_font_size || ''px; line-height: '' || l_line_height || '';">'' || l_heatmap_label || ''</span>'');',
'      htp.p(''<span class="heatmap-value">'' || l_heatmap_value || ''</span>'');',
'      htp.p(''</div>'');',
'    END;',
'    ',
'    l_row_count := l_row_count + 1;',
'',
'    -- Start a new row after reaching the column count',
'    IF MOD(l_row_count, l_col_count) = 0 THEN',
'      htp.p(''</div>''); -- Close the current row',
'      IF i > l_heatmap_data.FIRST THEN',
'        htp.p(''<div class="heatmap-matrix">''); -- Start a new row',
'      END IF;',
'    END IF;',
'END LOOP;',
'',
'  htp.p(''</div>'');',
'  ',
'  -- Output HTML for LIKELIHOOD label',
'  htp.p(''<div class="heatmap-label-x">LIKELIHOOD</div>'');',
'END;'))
,p_plug_source_type=>'NATIVE_PLSQL'
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''UNIT_HEAD'' )'))
,p_plug_display_when_cond2=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109371404435560084271)
,p_plug_name=>'<p style="text-align:center;">Inherent Risk Overall Heatmap Spread <br> <i> - All Departments - </i> </p>'
,p_static_id=>'p-style-text-align-center-inherent-risk-overall-heatmap-spread-br-i-all-departments-i-p'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>80
,p_plug_grid_column_span=>5
,p_plug_display_column=>1
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- WITH final_data AS',
'--   (SELECT dt.department_id,',
'--     count(*) total_risks',
'--   FROM xtd_prtdv_dept_kpi dt',
'--   GROUP BY dt.department_id ',
'--   )',
'-- SELECT dept.ID heat_map_id, ',
'--        dept.risk_owner heatmap_tootltip,',
'--        apex_string.get_initials(dept.dept_code,6) heatmap_label, -- Initials',
'--        apex_util.prepare_url (''f?p=''||:app_id||'':1:''||:app_session||'':::1:P1_ID:''||1) heatmap_link,',
'--        fd.total_risks heatmap_value ',
'--   FROM xtd_prtdv_dept_kpi dept,',
'--        final_data fd',
'--  WHERE 1          = 1',
'--    AND dept.department_id = fd.department_id',
'--  ORDER BY fd.total_risks DESC;',
'',
'WITH final_data AS',
'    (SELECT dt.inherent_overall_id,',
'      count(*) AS total_risks',
'      FROM xtd_prtdv_dept_kpi dt',
'      WHERE 1=1',
'    --   AND dt.inherent_impact = (SELECT impact FROM xtd_prtdv_overall)',
'    --   AND dt.inherent_likelihood = (SELECT inherent_likelihood FROM xtd_prtdv_overall)',
'      GROUP BY dt.inherent_overall_id',
'    )',
'SELECT ovr.ID heat_map_id, ',
'       ovr.impact || '' - '' || ovr.likelihood heatmap_tooltip, ',
'       apex_string.get_initials(ovr.OVERALL, 6) heatmap_label,   ',
'       apex_util.prepare_url (''f?p=''||:app_id||'':31:''||:app_session||''::::P31_DEPT_ID:'' || ovr.ID) heatmap_link,  ',
'       fd.total_risks heatmap_value ',
'  FROM xtd_prtdv_overall ovr,',
'       final_data fd',
' WHERE 1 = 1',
'    AND ovr.ID = fd.INHERENT_OVERALL_ID',
' ORDER BY ovr.no_matrix desc;'))
,p_plug_source_type=>'PLUGIN_ORCLKING.HEATMAP.REPORT'
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => 101,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'' )'))
,p_plug_display_when_cond2=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109371407295251084300)
,p_plug_name=>'<p style="text-align:center;">Inherent Risk Overall Heatmap Spread <br> <i> - All Departments - </i> </p>'
,p_static_id=>'p-style-text-align-center-inherent-risk-overall-heatmap-spread-br-i-all-departments-i-p-2'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>90
,p_plug_grid_column_span=>5
,p_plug_display_column=>1
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'WITH final_data AS',
'    (SELECT dt.inherent_overall,',
'      count(*) AS total_risks',
'      FROM xtd_prtdv_dept_kpi dt',
'      WHERE 1=1',
'      GROUP BY dt.inherent_overall',
'    )',
'SELECT ovr.ID heat_map_id, -- Primary key of the Table',
'       ovr.impact || '' - '' || ovr.likelihood heatmap_tooltip, ',
'       apex_string.get_initials(ovr.OVERALL, 6) heatmap_label,   ',
'       apex_util.prepare_url (''f?p=''||:app_id||'':31:''||:app_session||''::::P31_DEPT_ID:'' || ovr.ID) heatmap_link,  ',
'       fd.total_risks heatmap_value -- Note: It must be a number field',
'  FROM xtd_prtdv_overall ovr,',
'       final_data fd',
' WHERE 1 = 1',
'    AND ovr.overall = fd.inherent_overall',
' ORDER BY ovr.no_matrix desc;'))
,p_plug_source_type=>'PLUGIN_ORCLKING.HEATMAP.REPORT'
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => 101,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'' )'))
,p_plug_display_when_cond2=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109371407395957084301)
,p_plug_name=>'<p style="text-align:center;">Inherent Risk Overall Heatmap Spread <br> <i> - All Departments - </i> </p>'
,p_static_id=>'p-style-text-align-center-inherent-risk-overall-heatmap-spread-br-i-all-departments-i-p-3'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>110
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  l_heatmap_id      VARCHAR2(50);',
'  l_heatmap_tooltip VARCHAR2(50);',
'  l_heatmap_label   VARCHAR2(50);',
'  l_heatmap_link    VARCHAR2(255);',
'  l_heatmap_value   NUMBER;',
'  l_matrix_css      VARCHAR2(255);',
'',
'  CURSOR c_risk_data IS',
'    SELECT',
'      ovr.id,',
'      ovr.impact || '' - '' || ovr.likelihood AS heatmap_id,',
'      apex_string.get_initials(ovr.overall, 6) AS heatmap_label,',
'      apex_util.prepare_url(''f?p=''||:APP_ID||'':31:''||:APP_SESSION||''::::P31_DEPT_ID:'' || ovr.id) AS heatmap_link,',
'      ovr.no_matrix,',
'      COUNT(dept.id) AS heatmap_value',
'    FROM',
'      xtd_prtdv_overall ovr',
'      LEFT JOIN xtd_prtdv_dept_kpi dept ON ovr.id = dept.inherent_overall_id',
'    GROUP BY',
'      ovr.id,',
'      ovr.impact || '' - '' || ovr.likelihood,',
'      apex_string.get_initials(ovr.overall, 6),',
'      apex_util.prepare_url(''f?p=''||:APP_ID||'':31:''||:APP_SESSION||''::::P31_DEPT_ID:'' || ovr.id),',
'      ovr.no_matrix',
'    ORDER BY',
'      ovr.no_matrix;',
'',
'BEGIN',
'  htp.p(''<div class="heatmap-matrix">'');',
'',
'  FOR rec IN c_risk_data LOOP',
'    l_heatmap_id      := rec.heatmap_id;',
'    l_heatmap_tooltip := rec.heatmap_id;',
'    l_heatmap_label   := rec.heatmap_label;',
'    l_heatmap_link    := rec.heatmap_link;',
'    l_heatmap_value   := rec.heatmap_value;',
'',
'    CASE rec.no_matrix',
'      WHEN 1 THEN l_matrix_css := ''heatmap-high'';',
'      WHEN 2 THEN l_matrix_css := ''heatmap-medium-high'';',
'      WHEN 3 THEN l_matrix_css := ''heatmap-medium'';',
'      WHEN 4 THEN l_matrix_css := ''heatmap-medium-low'';',
'      WHEN 5 THEN l_matrix_css := ''heatmap-low'';',
'      ELSE l_matrix_css := ''heatmap-low''; ',
'    END CASE;',
'',
'    htp.p(''<div class="heatmap-block '' || l_matrix_css || ''" title="'' || l_heatmap_tooltip || ''" onclick="location.href='''''' || l_heatmap_link || ''''''">'');',
'    htp.p(''<span class="heatmap-label">'' || l_heatmap_label || ''</span>'');',
'    htp.p(''<span class="heatmap-value">'' || l_heatmap_value || ''</span>'');',
'    htp.p(''</div>'');',
'  END LOOP;',
'',
'  htp.p(''</div>'');',
'END;'))
,p_plug_source_type=>'NATIVE_PLSQL'
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => 101,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'' )'))
,p_plug_display_when_cond2=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109371408094670084308)
,p_plug_name=>'<p style="text-align:center;">Inherent Risk Overall Heatmap Spread <br> <i> - All Departments - </i> </p>'
,p_static_id=>'p-style-text-align-center-inherent-risk-overall-heatmap-spread-br-i-all-departments-i-p-4'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>120
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  l_heatmap_id      VARCHAR2(50);',
'  l_heatmap_tooltip VARCHAR2(50);',
'  l_heatmap_label   VARCHAR2(50);',
'  l_heatmap_link    VARCHAR2(255);',
'  l_heatmap_value   NUMBER;',
'  l_matrix_css      VARCHAR2(255);',
'',
'  CURSOR c_risk_data IS',
'    SELECT',
'      ovr.id,',
'      ovr.impact || '' - '' || ovr.likelihood AS heatmap_id,',
'      apex_string.get_initials(ovr.overall, 6) AS heatmap_label,',
'      apex_util.prepare_url(''f?p=''||:APP_ID||'':31:''||:APP_SESSION||''::::P31_DEPT_ID:'' || ovr.id) AS heatmap_link,',
'      ovr.no_matrix,',
'      COUNT(dept.id) AS heatmap_value',
'    FROM',
'      xtd_prtdv_overall ovr',
'      LEFT JOIN xtd_prtdv_dept_kpi dept ON ovr.id = dept.inherent_overall_id',
'    GROUP BY',
'      ovr.id,',
'      ovr.impact || '' - '' || ovr.likelihood,',
'      apex_string.get_initials(ovr.overall, 6),',
'      apex_util.prepare_url(''f?p=''||:APP_ID||'':31:''||:APP_SESSION||''::::P31_DEPT_ID:'' || ovr.id),',
'      ovr.no_matrix',
'    ORDER BY',
'      ovr.no_matrix DESC; ',
'',
'BEGIN',
'  htp.p(''<div class="heatmap-matrix">'');',
'',
'  FOR rec IN c_risk_data LOOP',
'    l_heatmap_id      := rec.heatmap_id;',
'    l_heatmap_tooltip := rec.heatmap_id;',
'    l_heatmap_label   := rec.heatmap_label;',
'    l_heatmap_link    := rec.heatmap_link;',
'    l_heatmap_value   := rec.heatmap_value;',
'',
'    CASE rec.no_matrix',
'      WHEN 1 THEN l_matrix_css := ''heatmap-high'';',
'      WHEN 2 THEN l_matrix_css := ''heatmap-medium-high'';',
'      WHEN 3 THEN l_matrix_css := ''heatmap-medium'';',
'      WHEN 4 THEN l_matrix_css := ''heatmap-medium-low'';',
'      WHEN 5 THEN l_matrix_css := ''heatmap-low'';',
'      ELSE l_matrix_css := ''heatmap-low''; ',
'    END CASE;',
'',
'    htp.p(''<div class="heatmap-block '' || l_matrix_css || ''" title="'' || l_heatmap_tooltip || ''" onclick="location.href='''''' || l_heatmap_link || ''''''">'');',
'    htp.p(''<span class="heatmap-label">'' || l_heatmap_label || ''</span>'');',
'    htp.p(''<span class="heatmap-value">'' || l_heatmap_value || ''</span>'');',
'    htp.p(''</div>'');',
'  END LOOP;',
'',
'  htp.p(''</div>'');',
'END;'))
,p_plug_source_type=>'NATIVE_PLSQL'
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => 101,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'' )'))
,p_plug_display_when_cond2=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109371408272241084309)
,p_plug_name=>'<p style="text-align:center;">Inherent Risk Overall Heatmap Spread <br> <i> - All Departments - </i> </p>'
,p_static_id=>'p-style-text-align-center-inherent-risk-overall-heatmap-spread-br-i-all-departments-i-p-5'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>130
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  l_heatmap_id      VARCHAR2(50);',
'  l_heatmap_tooltip VARCHAR2(50);',
'  l_heatmap_label   VARCHAR2(50);',
'  l_heatmap_link    VARCHAR2(255);',
'  l_heatmap_value   NUMBER;',
'  l_matrix_css      VARCHAR2(255);',
'',
'  CURSOR c_risk_data IS',
'    SELECT',
'      ovr.id,',
'      ovr.impact || '' - '' || ovr.likelihood AS heatmap_id,',
'      apex_string.get_initials(ovr.overall, 6) AS heatmap_label,',
'      apex_util.prepare_url(''f?p=''||:APP_ID||'':31:''||:APP_SESSION||''::::P31_DEPT_ID:'' || ovr.id) AS heatmap_link,',
'      ovr.no_matrix,',
'      COUNT(dept.id) AS heatmap_value,',
'      ovr.overall',
'    FROM',
'      xtd_prtdv_overall ovr',
'      LEFT JOIN xtd_prtdv_dept_kpi dept ON ovr.id = dept.inherent_overall_id',
'    GROUP BY',
'      ovr.id,',
'      ovr.impact || '' - '' || ovr.likelihood,',
'      apex_string.get_initials(ovr.overall, 6),',
'      apex_util.prepare_url(''f?p=''||:APP_ID||'':31:''||:APP_SESSION||''::::P31_DEPT_ID:'' || ovr.id),',
'      ovr.no_matrix,',
'      ovr.overall',
'    ORDER BY',
'      ovr.no_matrix DESC; ',
'',
'BEGIN',
'  htp.p(''<div class="heatmap-matrix">'');',
'',
'  FOR rec IN c_risk_data LOOP',
'    l_heatmap_id      := rec.heatmap_id;',
'    l_heatmap_tooltip := rec.heatmap_id;',
'    l_heatmap_label   := rec.heatmap_label;',
'    l_heatmap_link    := rec.heatmap_link;',
'    l_heatmap_value   := rec.heatmap_value;',
'',
'    -- Determine matrix CSS based on overall value',
'    CASE rec.overall',
'      WHEN ''Low'' THEN l_matrix_css := ''heatmap-low'';',
'      WHEN ''Low to Medium'' THEN l_matrix_css := ''heatmap-medium-low'';',
'      WHEN ''Medium'' THEN l_matrix_css := ''heatmap-medium'';',
'      WHEN ''Medium to High'' THEN l_matrix_css := ''heatmap-medium-high'';',
'      WHEN ''High'' THEN l_matrix_css := ''heatmap-high'';',
'      ELSE l_matrix_css := ''heatmap-low''; -- Default to low if no match',
'    END CASE;',
'',
'    -- Output HTML for each matrix block',
'    htp.p(''<div class="heatmap-block '' || l_matrix_css || ''" title="'' || l_heatmap_tooltip || ''" onclick="location.href='''''' || l_heatmap_link || ''''''">'');',
'    htp.p(''<span class="heatmap-label">'' || l_heatmap_label || ''</span>'');',
'    htp.p(''<span class="heatmap-value">'' || l_heatmap_value || ''</span>'');',
'    htp.p(''</div>'');',
'  END LOOP;',
'',
'  htp.p(''</div>'');',
'END;'))
,p_plug_source_type=>'NATIVE_PLSQL'
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => 101,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'' )'))
,p_plug_display_when_cond2=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109374023980546994189)
,p_plug_name=>'<p style="text-align: center; margin-right: -75.33px;">Inherent Risk Heatmap <br> <i> - &P23_TITLE_3. Department - </i></p>'
,p_static_id=>'p-style-text-align-center-margin-right-75-33px-inherent-risk-heatmap-br-i-p23-title-3-department-i-p'
,p_region_template_options=>'#DEFAULT#:js-showMaximizeButton:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>190
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'htp.p(''<div class="region-grandparent">'');',
'htp.p(''<div class="region-parent">'');',
'htp.p(''<div class="heatmap-label-y">IMPACT</div>'');',
'htp.p(''<div class="region">'');',
'  DECLARE',
'  l_heatmap_id VARCHAR2(50);',
'  l_heatmap_tooltip VARCHAR2(50);',
'  l_heatmap_label VARCHAR2(50);',
'  l_heatmap_link VARCHAR2(255);',
'  l_heatmap_value NUMBER;',
'  l_matrix_css VARCHAR2(255);',
'',
'  CURSOR c_risk_data is',
'    SELECT',
'      ovr.id,',
'      ovr.impact || '' - '' || ovr.likelihood AS heatmap_id,',
'      apex_string.get_initials(ovr.overall, 6) AS heatmap_label,',
'      apex_util.prepare_url(''f?p=''||:APP_ID||'':36:''||:APP_SESSION||''::::P36_DEPT_ID_3:'' || ovr.id) AS heatmap_link,',
'      ovr.no_matrix,',
'      COUNT(dept.id) AS heatmap_value,',
'      ovr.overall',
'    FROM',
'      xtd_prtdv_overall ovr',
'      LEFT JOIN xtd_prtdv_dept_kpi dept ON ovr.id = dept.inherent_overall_id',
'      AND (SELECT ue.department ',
'           FROM xtd_user_emp ue ',
'           WHERE UPPER(ue.username) = apex_custom_auth.get_username',
'           ) = dept.risk_owner',
'    GROUP BY',
'      ovr.id,',
'      ovr.impact || '' - '' || ovr.likelihood,',
'      apex_string.get_initials(ovr.overall, 6),',
'      apex_util.prepare_url(''f?p=''||:APP_ID||'':36:''||:APP_SESSION||''::::P36_DEPT_ID_3:'' || ovr.id),',
'      ovr.no_matrix,',
'      ovr.overall',
'    ORDER BY',
'      ovr.no_matrix; ',
'',
'  TYPE t_heatmap_data IS TABLE OF c_risk_data%ROWTYPE INDEX BY PLS_INTEGER;',
'  l_heatmap_data t_heatmap_data;',
'  l_row_count    PLS_INTEGER := 0;',
'  l_col_count    CONSTANT PLS_INTEGER := 5;',
'',
'BEGIN',
'  OPEN c_risk_data;',
'  FETCH c_risk_data BULK COLLECT INTO l_heatmap_data;',
'  CLOSE c_risk_data;',
'',
'  -- Output HTML for IMPACT label',
'  htp.p(''<div class="heatmap-matrix">'');',
'',
'    FOR i IN REVERSE l_heatmap_data.FIRST .. l_heatmap_data.LAST LOOP',
'    l_heatmap_id := l_heatmap_data(i).heatmap_id;',
'    l_heatmap_tooltip := l_heatmap_data(i).heatmap_id;',
'    l_heatmap_label := l_heatmap_data(i).heatmap_label;',
'    l_heatmap_link := l_heatmap_data(i).heatmap_link;',
'    l_heatmap_value := l_heatmap_data(i).heatmap_value;',
'',
'    CASE l_heatmap_data(i).overall',
'    WHEN ''Low'' THEN l_matrix_css := ''heatmap-low'';',
'    WHEN ''Low to Medium'' THEN',
'    l_matrix_css := ''heatmap-medium-low'';',
'    l_heatmap_label := ''Low to <br> Medium'';',
'    WHEN ''Medium'' THEN l_matrix_css := ''heatmap-medium'';',
'    WHEN ''Medium to High'' THEN',
'    l_matrix_css := ''heatmap-medium-high'';',
'    l_heatmap_label := ''Medium to High'';',
'    WHEN ''High'' THEN l_matrix_css := ''heatmap-high'';',
'    ELSE l_matrix_css := ''heatmap-low'';',
'    END CASE;',
'',
'    DECLARE',
'    l_font_size NUMBER;',
'    l_line_height VARCHAR2(10);',
'    l_additional_class VARCHAR2(50);',
'    BEGIN',
'    IF l_heatmap_data(i).overall IN (''Low to Medium'', ''Medium to High'') THEN',
'    l_font_size := 10;',
'    l_line_height := ''1.2'';',
'    l_additional_class := ''low-to-medium'';',
'    ELSE',
'    l_font_size := 12;',
'    l_line_height := ''1.4'';',
'    l_additional_class := NULL;',
'    END IF;',
'',
'    htp.p(''<div class="heatmap-block '' || l_matrix_css || ''" title="'' || l_heatmap_tooltip || ''"',
'      onclick="location.href='''''' || l_heatmap_link || ''''''">'');',
'      htp.p(''<span class="heatmap-label '' || l_additional_class || ''"',
'        style="font-size: '' || l_font_size || ''px; line-height: '' || l_line_height || '';">'' || l_heatmap_label ||',
'        ''</span>'');',
'      htp.p(''<span class="heatmap-value">'' || l_heatmap_value || ''</span>'');',
'      htp.p(''</div>'');',
'    END;',
'',
'    l_row_count := l_row_count + 1;',
'',
'    IF MOD(l_row_count, l_col_count) = 0 THEN',
'    htp.p(''</div>'');',
'  IF i > l_heatmap_data.FIRST THEN',
'  htp.p(''<div class="heatmap-matrix">'');',
'    END IF;',
'    END IF;',
'',
'    END LOOP;',
'',
'    -- Output HTML for LIKELIHOOD label',
'    htp.p(''<div class="heatmap-label-x">LIKELIHOOD</div>'');',
'    -- htp.p(''</div>'');',
'',
'  END;',
'  htp.p(''</div>''); -- region',
'  htp.p(''</div>'');',
'  htp.p(''</div>'');'))
,p_plug_source_type=>'NATIVE_PLSQL'
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''SUPERVISOR'' )'))
,p_plug_display_when_cond2=>'PLSQL'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109371408385482084310)
,p_plug_name=>'<p style="text-align: center; margin-right: -75.33px">Inherent Risk Heatmap <br> <i> - &P23_TITLE. - </i></p>'
,p_static_id=>'p-style-text-align-center-margin-right-75-33px-inherent-risk-heatmap-br-i-p23-title-i-p'
,p_region_template_options=>'#DEFAULT#:js-showMaximizeButton:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>150
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'htp.p(''<div class="region-grandparent">'');',
'htp.p(''<div class="region-parent">'');',
'htp.p(''<div class="heatmap-label-y">IMPACT</div>'');',
'htp.p(''<div class="region">'');',
'  DECLARE',
'  l_heatmap_id VARCHAR2(255);',
'  l_heatmap_tooltip VARCHAR2(255);',
'  l_heatmap_label VARCHAR2(255);',
'  l_heatmap_link VARCHAR2(4000);',
'  l_heatmap_value NUMBER;',
'  l_matrix_css VARCHAR2(255);',
'',
'  CURSOR c_risk_data is',
'  SELECT',
'  ovr.id,',
'  ovr.impact || '' - '' || ovr.likelihood AS heatmap_id,',
'  apex_string.get_initials(ovr.overall, 6) AS heatmap_label,',
'--   apex_util.prepare_url(''f?p=''||:APP_ID||'':31:''||:APP_SESSION||''::::P31_DEPT_ID:'' || ovr.id) AS heatmap_link,',
'--   apex_util.prepare_url(''f?p=''||:APP_ID||'':31:''||:APP_SESSION||''::::P31_DEPT_ID:'' || ovr.id || ''::P31_DEPT_VALUE:'' || l_var) AS heatmap_link,',
'  apex_util.prepare_url(''f?p=''||:APP_ID||'':31:''||:APP_SESSION||''::::P31_DEPT_ID,P31_DEPT_VALUE:''||ovr.id||'',''||:P23_DEPARTMENT) AS heatmap_link,',
'  ovr.no_matrix,',
'  COUNT(dept.id) AS heatmap_value,',
'  ovr.overall',
'  FROM',
'  xtd_prtdv_overall ovr',
'  LEFT JOIN xtd_prtdv_dept_kpi dept ON ovr.id = dept.inherent_overall_id',
'  AND dept.risk_owner = NVL(:P23_DEPARTMENT, risk_owner)',
'  GROUP BY',
'  ovr.id,',
'  ovr.impact || '' - '' || ovr.likelihood,',
'  apex_string.get_initials(ovr.overall, 6),',
'--   apex_util.prepare_url(''f?p=''||:APP_ID||'':31:''||:APP_SESSION||''::::P31_DEPT_ID:'' || ovr.id),',
'--   apex_util.prepare_url(''f?p=''||:APP_ID||'':31:''||:APP_SESSION||''::::P31_DEPT_ID:'' || ovr.id || ''::P31_DEPT_VALUE:'' || l_var),',
'-- apex_util.prepare_url(''f?p=''||:APP_ID||'':31:''||:APP_SESSION||''::::P31_DEPT_ID,P31_DEPT_VALUE:''||ovr.id,l_var),',
'apex_util.prepare_url(''f?p=''||:APP_ID||'':31:''||:APP_SESSION||''::::P31_DEPT_ID,P31_DEPT_VALUE:''||ovr.id||'',''||:P23_DEPARTMENT),',
'  ovr.no_matrix,',
'  ovr.overall',
'  ORDER BY',
'  ovr.no_matrix;',
'',
'  TYPE t_heatmap_data IS TABLE OF c_risk_data%ROWTYPE INDEX BY PLS_INTEGER;',
'  l_heatmap_data t_heatmap_data;',
'  l_row_count PLS_INTEGER := 0;',
'  l_col_count CONSTANT PLS_INTEGER := 5;',
'',
'  BEGIN',
'',
'  OPEN c_risk_data;',
'  FETCH c_risk_data BULK COLLECT INTO l_heatmap_data;',
'  CLOSE c_risk_data;',
'',
'  -- Output HTML for IMPACT label',
'  htp.p(''<div class="heatmap-matrix">'');',
'',
'    FOR i IN REVERSE l_heatmap_data.FIRST .. l_heatmap_data.LAST LOOP',
'    l_heatmap_id := l_heatmap_data(i).heatmap_id;',
'    l_heatmap_tooltip := l_heatmap_data(i).heatmap_id;',
'    l_heatmap_label := l_heatmap_data(i).heatmap_label;',
'    l_heatmap_link := l_heatmap_data(i).heatmap_link;',
'    -- l_heatmap_link := l_heatmap_data(i).heatmap_link || ''&P31_DEPT_ID='' || l_heatmap_data(i).id || ''&P31_DEPT_VALUE='' || :P23_DEPARTMENT;',
'    l_heatmap_value := l_heatmap_data(i).heatmap_value;',
'',
'    CASE l_heatmap_data(i).overall',
'    WHEN ''Low'' THEN l_matrix_css := ''heatmap-low'';',
'    WHEN ''Low to Medium'' THEN',
'    l_matrix_css := ''heatmap-medium-low'';',
'    l_heatmap_label := ''Low to <br> Medium'';',
'    WHEN ''Medium'' THEN l_matrix_css := ''heatmap-medium'';',
'    WHEN ''Medium to High'' THEN',
'    l_matrix_css := ''heatmap-medium-high'';',
'    l_heatmap_label := ''Medium to High'';',
'    WHEN ''High'' THEN l_matrix_css := ''heatmap-high'';',
'    ELSE l_matrix_css := ''heatmap-low'';',
'    END CASE;',
'',
'    DECLARE',
'    l_font_size NUMBER;',
'    l_line_height VARCHAR2(255);',
'    l_additional_class VARCHAR2(255);',
'    BEGIN',
'    IF l_heatmap_data(i).overall IN (''Low to Medium'', ''Medium to High'') THEN',
'    l_font_size := 10;',
'    l_line_height := ''1.2'';',
'    l_additional_class := ''low-to-medium'';',
'    ELSE',
'    l_font_size := 12;',
'    l_line_height := ''1.4'';',
'    l_additional_class := NULL;',
'    END IF;',
'',
'    htp.p(''<div class="heatmap-block '' || l_matrix_css || ''" title="'' || l_heatmap_tooltip || ''"',
'      onclick="location.href='''''' || l_heatmap_link || ''''''">'');',
'      htp.p(''<span class="heatmap-label '' || l_additional_class || ''"',
'        style="font-size: '' || l_font_size || ''px; line-height: '' || l_line_height || '';">'' || l_heatmap_label ||',
'        ''</span>'');',
'      htp.p(''<span class="heatmap-value">'' || l_heatmap_value || ''</span>'');',
'      htp.p(''</div>'');',
'    END;',
'',
'    l_row_count := l_row_count + 1;',
'',
'    IF MOD(l_row_count, l_col_count) = 0 THEN',
'    htp.p(''</div>'');',
'  IF i > l_heatmap_data.FIRST THEN',
'  htp.p(''<div class="heatmap-matrix">'');',
'    END IF;',
'    END IF;',
'',
'    END LOOP;',
'',
'    -- Output HTML for LIKELIHOOD label',
'    htp.p(''<div class="heatmap-label-x">LIKELIHOOD</div>'');',
'    -- htp.p(''</div>'');',
'',
'  END;',
'  htp.p(''</div>''); -- region',
'  htp.p(''</div>'');',
'  htp.p(''</div>'');'))
,p_plug_source_type=>'NATIVE_PLSQL'
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'')',
'',
'OR APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT'')'))
,p_plug_display_when_cond2=>'PLSQL'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109374024081227994190)
,p_plug_name=>'<p style="text-align:center; margin-right: -75.33px;">Residual Risk Heatmap <br> <i> - &P23_TITLE_3. Department - </i></p>'
,p_static_id=>'p-style-text-align-center-margin-right-75-33px-residual-risk-heatmap-br-i-p23-title-3-department-i-p'
,p_region_template_options=>'#DEFAULT#:js-showMaximizeButton:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>200
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'htp.p(''<div class="region-grandparent">'');',
'htp.p(''<div class="region-parent">'');',
'htp.p(''<div class="heatmap-label-y">IMPACT</div>'');',
'htp.p(''<div class="region">'');',
'DECLARE',
'  l_heatmap_id      VARCHAR2(50);',
'  l_heatmap_tooltip VARCHAR2(50);',
'  l_heatmap_label   VARCHAR2(50);',
'  l_heatmap_link    VARCHAR2(255);',
'  l_heatmap_value   NUMBER;',
'  l_matrix_css      VARCHAR2(255);',
'',
'  CURSOR c_risk_data is',
'    SELECT',
'      ovr.id,',
'      ovr.impact || '' - '' || ovr.likelihood AS heatmap_id,',
'      apex_string.get_initials(ovr.overall, 6) AS heatmap_label,',
'      apex_util.prepare_url(''f?p=''||:APP_ID||'':38:''||:APP_SESSION||''::::P38_DEPT_ID_3:'' || ovr.id) AS heatmap_link,',
'      ovr.no_matrix,',
'      COUNT(dept.id) AS heatmap_value,',
'      ovr.overall',
'    FROM',
'      xtd_prtdv_overall ovr',
'      LEFT JOIN xtd_prtdv_dept_kpi dept ON ovr.id = dept.residual_overall_id',
'      AND (SELECT ue.department',
'           FROM xtd_user_emp ue ',
'           WHERE UPPER(ue.username) = apex_custom_auth.get_username',
'           ) = dept.risk_owner ',
'    GROUP BY',
'      ovr.id,',
'      ovr.impact || '' - '' || ovr.likelihood,',
'      apex_string.get_initials(ovr.overall, 6),',
'      apex_util.prepare_url(''f?p=''||:APP_ID||'':38:''||:APP_SESSION||''::::P38_DEPT_ID_3:'' || ovr.id),',
'      ovr.no_matrix,',
'      ovr.overall',
'    ORDER BY',
'      ovr.no_matrix; ',
'',
'  TYPE t_heatmap_data IS TABLE OF c_risk_data%ROWTYPE INDEX BY PLS_INTEGER;',
'  l_heatmap_data t_heatmap_data;',
'  l_row_count    PLS_INTEGER := 0;',
'  l_col_count    CONSTANT PLS_INTEGER := 5;',
'',
'BEGIN',
'  OPEN c_risk_data;',
'  FETCH c_risk_data BULK COLLECT INTO l_heatmap_data;',
'  CLOSE c_risk_data;',
'',
'  -- Output HTML for IMPACT label',
'  htp.p(''<div class="heatmap-matrix">'');',
'',
'  FOR i IN REVERSE l_heatmap_data.FIRST .. l_heatmap_data.LAST LOOP',
'    l_heatmap_id      := l_heatmap_data(i).heatmap_id;',
'    l_heatmap_tooltip := l_heatmap_data(i).heatmap_id;',
'    l_heatmap_label   := l_heatmap_data(i).heatmap_label;',
'    l_heatmap_link    := l_heatmap_data(i).heatmap_link;',
'    l_heatmap_value   := l_heatmap_data(i).heatmap_value;',
'',
'    CASE l_heatmap_data(i).overall',
'      WHEN ''Low'' THEN l_matrix_css := ''heatmap-low'';',
'      WHEN ''Low to Medium'' THEN ',
'        l_matrix_css := ''heatmap-medium-low''; ',
'        l_heatmap_label := ''Low to <br>Medium'';',
'      WHEN ''Medium'' THEN l_matrix_css := ''heatmap-medium'';',
'      WHEN ''Medium to High'' THEN ',
'        l_matrix_css := ''heatmap-medium-high''; ',
'        l_heatmap_label := ''Medium to High''; ',
'      WHEN ''High'' THEN l_matrix_css := ''heatmap-high'';',
'      ELSE l_matrix_css := ''heatmap-low''; ',
'    END CASE;',
'',
'    DECLARE',
'      l_font_size NUMBER;',
'      l_line_height VARCHAR2(10);',
'      l_additional_class VARCHAR2(50);',
'    BEGIN',
'      IF l_heatmap_data(i).overall IN (''Low to Medium'', ''Medium to High'') THEN',
'        l_font_size := 10; ',
'        l_line_height := ''1.2''; ',
'        l_additional_class := ''low-to-medium''; ',
'      ELSE',
'        l_font_size := 12; ',
'        l_line_height := ''1.4''; ',
'        l_additional_class := NULL; ',
'      END IF;',
'',
'      htp.p(''<div class="heatmap-block '' || l_matrix_css || ''" title="'' || l_heatmap_tooltip || ''" onclick="location.href='''''' || l_heatmap_link || ''''''">'');',
'      htp.p(''<span class="heatmap-label '' || l_additional_class || ''" style="font-size: '' || l_font_size || ''px; line-height: '' || l_line_height || '';">'' || l_heatmap_label || ''</span>'');',
'      htp.p(''<span class="heatmap-value">'' || l_heatmap_value || ''</span>'');',
'      htp.p(''</div>'');',
'    END;',
'',
'    l_row_count := l_row_count + 1;',
'',
'    IF MOD(l_row_count, l_col_count) = 0 THEN',
'      htp.p(''</div>''); ',
'      IF i > l_heatmap_data.FIRST THEN',
'        htp.p(''<div class="heatmap-matrix">''); ',
'      END IF;',
'    END IF;',
'  END LOOP;',
'',
'  -- Output HTML for LIKELIHOOD label',
'  htp.p(''<div class="heatmap-label-x">LIKELIHOOD</div>'');',
'--   htp.p(''</div>'');',
'  ',
'END;',
'htp.p(''</div>'');',
'htp.p(''</div>'');',
'htp.p(''</div>'');'))
,p_plug_source_type=>'NATIVE_PLSQL'
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''SUPERVISOR'' )'))
,p_plug_display_when_cond2=>'PLSQL'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109373571404572769162)
,p_plug_name=>'<p style="text-align: center; margin-right: -75.33px;">Residual Risk Heatmap <br> <i> - &P23_TITLE. - </i> </p>'
,p_static_id=>'p-style-text-align-center-margin-right-75-33px-residual-risk-heatmap-br-i-p23-title-i-p'
,p_region_template_options=>'#DEFAULT#:js-showMaximizeButton:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>160
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'htp.p(''<div class="region-grandparent">'');',
'htp.p(''<div class="region-parent">'');',
'htp.p(''<div class="heatmap-label-y">IMPACT</div>'');',
'htp.p(''<div class="region">'');',
'DECLARE',
'  l_heatmap_id      VARCHAR2(255);',
'  l_heatmap_tooltip VARCHAR2(255);',
'  l_heatmap_label   VARCHAR2(255);',
'  l_heatmap_link    VARCHAR2(4000);',
'  l_heatmap_value   NUMBER;',
'  l_matrix_css      VARCHAR2(255);',
'',
'  CURSOR c_risk_data is',
'    SELECT',
'      ovr.id,',
'      ovr.impact || '' - '' || ovr.likelihood AS heatmap_id,',
'      apex_string.get_initials(ovr.overall, 6) AS heatmap_label,',
'      apex_util.prepare_url(''f?p=''||:APP_ID||'':32:''||:APP_SESSION||''::::P32_DEPT_ID,P32_DEPT_VALUE:''||ovr.id||'',''||:P23_DEPARTMENT) AS heatmap_link,',
'      ovr.no_matrix,',
'      COUNT(dept.id) AS heatmap_value,',
'      ovr.overall',
'    FROM',
'      xtd_prtdv_overall ovr',
'      LEFT JOIN xtd_prtdv_dept_kpi dept ON ovr.id = dept.residual_overall_id',
'      AND dept.risk_owner = NVL(:P23_DEPARTMENT, risk_owner)',
'    GROUP BY',
'      ovr.id,',
'      ovr.impact || '' - '' || ovr.likelihood,',
'      apex_string.get_initials(ovr.overall, 6),',
'      apex_util.prepare_url(''f?p=''||:APP_ID||'':32:''||:APP_SESSION||''::::P32_DEPT_ID,P32_DEPT_VALUE:''||ovr.id||'',''||:P23_DEPARTMENT),',
'      ovr.no_matrix,',
'      ovr.overall',
'    ORDER BY',
'      ovr.no_matrix; ',
'',
'  TYPE t_heatmap_data IS TABLE OF c_risk_data%ROWTYPE INDEX BY PLS_INTEGER;',
'  l_heatmap_data t_heatmap_data;',
'  l_row_count    PLS_INTEGER := 0;',
'  l_col_count    CONSTANT PLS_INTEGER := 5;',
'',
'BEGIN',
'  OPEN c_risk_data;',
'  FETCH c_risk_data BULK COLLECT INTO l_heatmap_data;',
'  CLOSE c_risk_data;',
'',
'  -- Output HTML for IMPACT label',
'  htp.p(''<div class="heatmap-matrix">'');',
'',
'  FOR i IN REVERSE l_heatmap_data.FIRST .. l_heatmap_data.LAST LOOP',
'    l_heatmap_id      := l_heatmap_data(i).heatmap_id;',
'    l_heatmap_tooltip := l_heatmap_data(i).heatmap_id;',
'    l_heatmap_label   := l_heatmap_data(i).heatmap_label;',
'    l_heatmap_link    := l_heatmap_data(i).heatmap_link;',
'    l_heatmap_value   := l_heatmap_data(i).heatmap_value;',
'',
'    CASE l_heatmap_data(i).overall',
'      WHEN ''Low'' THEN l_matrix_css := ''heatmap-low'';',
'      WHEN ''Low to Medium'' THEN ',
'        l_matrix_css := ''heatmap-medium-low''; ',
'        l_heatmap_label := ''Low to <br>Medium'';',
'      WHEN ''Medium'' THEN l_matrix_css := ''heatmap-medium'';',
'      WHEN ''Medium to High'' THEN ',
'        l_matrix_css := ''heatmap-medium-high''; ',
'        l_heatmap_label := ''Medium to High''; ',
'      WHEN ''High'' THEN l_matrix_css := ''heatmap-high'';',
'      ELSE l_matrix_css := ''heatmap-low''; ',
'    END CASE;',
'',
'    DECLARE',
'      l_font_size NUMBER;',
'      l_line_height VARCHAR2(255);',
'      l_additional_class VARCHAR2(255);',
'    BEGIN',
'      IF l_heatmap_data(i).overall IN (''Low to Medium'', ''Medium to High'') THEN',
'        l_font_size := 10; ',
'        l_line_height := ''1.2''; ',
'        l_additional_class := ''low-to-medium''; ',
'      ELSE',
'        l_font_size := 12; ',
'        l_line_height := ''1.4''; ',
'        l_additional_class := NULL; ',
'      END IF;',
'',
'      htp.p(''<div class="heatmap-block '' || l_matrix_css || ''" title="'' || l_heatmap_tooltip || ''" onclick="location.href='''''' || l_heatmap_link || ''''''">'');',
'      htp.p(''<span class="heatmap-label '' || l_additional_class || ''" style="font-size: '' || l_font_size || ''px; line-height: '' || l_line_height || '';">'' || l_heatmap_label || ''</span>'');',
'      htp.p(''<span class="heatmap-value">'' || l_heatmap_value || ''</span>'');',
'      htp.p(''</div>'');',
'    END;',
'',
'    l_row_count := l_row_count + 1;',
'',
'    IF MOD(l_row_count, l_col_count) = 0 THEN',
'      htp.p(''</div>''); ',
'      IF i > l_heatmap_data.FIRST THEN',
'        htp.p(''<div class="heatmap-matrix">''); ',
'      END IF;',
'    END IF;',
'  END LOOP;',
'',
'  -- Output HTML for LIKELIHOOD label',
'  htp.p(''<div class="heatmap-label-x">LIKELIHOOD</div>'');',
'--   htp.p(''</div>'');',
'  ',
'END;',
'htp.p(''</div>'');',
'htp.p(''</div>'');',
'htp.p(''</div>'');'))
,p_plug_source_type=>'NATIVE_PLSQL'
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'')',
'',
'OR APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT'')'))
,p_plug_display_when_cond2=>'PLSQL'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109374023598320994186)
,p_plug_name=>'<p style="text-align:center;">Residual Risk Heatmap <br> <i> - &P23_TITLE. Division - </i></p>'
,p_static_id=>'p-style-text-align-center-residual-risk-heatmap-br-i-p23-title-division-i-p'
,p_region_template_options=>'#DEFAULT#:js-showMaximizeButton:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>180
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  l_heatmap_id      VARCHAR2(50);',
'  l_heatmap_tooltip VARCHAR2(50);',
'  l_heatmap_label   VARCHAR2(50);',
'  l_heatmap_link    VARCHAR2(255);',
'  l_heatmap_value   NUMBER;',
'  l_matrix_css      VARCHAR2(255);',
'',
'  CURSOR c_risk_data is',
'    SELECT',
'      ovr.id,',
'      ovr.impact || '' - '' || ovr.likelihood AS heatmap_id,',
'      apex_string.get_initials(ovr.overall, 6) AS heatmap_label,',
'      apex_util.prepare_url(''f?p=''||:APP_ID||'':32:''||:APP_SESSION||''::::P32_DEPT_ID_2:'' || ovr.id) AS heatmap_link,',
'      ovr.no_matrix,',
'      COUNT(dept.id) AS heatmap_value,',
'      ovr.overall',
'    FROM',
'      xtd_prtdv_overall ovr',
'      LEFT JOIN xtd_prtdv_dept_kpi dept ON ovr.id = dept.residual_overall_id',
'      AND (SELECT ue.division ',
'           FROM xtd_user_emp ue ',
'           WHERE UPPER(ue.username) = apex_custom_auth.get_username',
'           ) = dept.division ',
'    GROUP BY',
'      ovr.id,',
'      ovr.impact || '' - '' || ovr.likelihood,',
'      apex_string.get_initials(ovr.overall, 6),',
'      apex_util.prepare_url(''f?p=''||:APP_ID||'':32:''||:APP_SESSION||''::::P32_DEPT_ID_2:'' || ovr.id),',
'      ovr.no_matrix,',
'      ovr.overall',
'    ORDER BY',
'      ovr.no_matrix; ',
'',
'  TYPE t_heatmap_data IS TABLE OF c_risk_data%ROWTYPE INDEX BY PLS_INTEGER;',
'  l_heatmap_data t_heatmap_data;',
'  l_row_count    PLS_INTEGER := 0;',
'  l_col_count    CONSTANT PLS_INTEGER := 5;',
'',
'BEGIN',
'  OPEN c_risk_data;',
'  FETCH c_risk_data BULK COLLECT INTO l_heatmap_data;',
'  CLOSE c_risk_data;',
'',
'  -- Output HTML for IMPACT label',
'  htp.p(''<div class="heatmap-label-y">IMPACT</div>'');',
'  htp.p(''<div class="heatmap-matrix">'');',
'',
'  FOR i IN REVERSE l_heatmap_data.FIRST .. l_heatmap_data.LAST LOOP',
'    l_heatmap_id      := l_heatmap_data(i).heatmap_id;',
'    l_heatmap_tooltip := l_heatmap_data(i).heatmap_id;',
'    l_heatmap_label   := l_heatmap_data(i).heatmap_label;',
'    l_heatmap_link    := l_heatmap_data(i).heatmap_link;',
'    l_heatmap_value   := l_heatmap_data(i).heatmap_value;',
'',
'    -- Determine matrix CSS based on overall value',
'    CASE l_heatmap_data(i).overall',
'      WHEN ''Low'' THEN l_matrix_css := ''heatmap-low'';',
'      WHEN ''Low to Medium'' THEN ',
'        l_matrix_css := ''heatmap-medium-low''; ',
'        l_heatmap_label := ''Low to Medium''; ',
'      WHEN ''Medium'' THEN l_matrix_css := ''heatmap-medium'';',
'      WHEN ''Medium to High'' THEN ',
'        l_matrix_css := ''heatmap-medium-high''; ',
'        l_heatmap_label := ''Medium to High''; ',
'      WHEN ''High'' THEN l_matrix_css := ''heatmap-high'';',
'      ELSE l_matrix_css := ''heatmap-low''; ',
'    END CASE;',
'',
'    -- Determine font size and line spacing based on label type',
'    DECLARE',
'      l_font_size NUMBER;',
'      l_line_height VARCHAR2(10);',
'      l_additional_class VARCHAR2(50);',
'    BEGIN',
'      IF l_heatmap_data(i).overall IN (''Low to Medium'', ''Medium to High'') THEN',
'        l_font_size := 10; ',
'        l_line_height := ''1.2''; ',
'        l_additional_class := ''low-to-medium''; ',
'      ELSE',
'        l_font_size := 12; ',
'        l_line_height := ''1.4''; ',
'        l_additional_class := NULL; ',
'      END IF;',
'',
'      -- Output HTML for each matrix block',
'      htp.p(''<div class="heatmap-block '' || l_matrix_css || ''" title="'' || l_heatmap_tooltip || ''" onclick="location.href='''''' || l_heatmap_link || ''''''">'');',
'      htp.p(''<span class="heatmap-label '' || l_additional_class || ''" style="font-size: '' || l_font_size || ''px; line-height: '' || l_line_height || '';">'' || l_heatmap_label || ''</span>'');',
'      htp.p(''<span class="heatmap-value">'' || l_heatmap_value || ''</span>'');',
'      htp.p(''</div>'');',
'    END;',
'    ',
'    l_row_count := l_row_count + 1;',
'',
'    -- Start a new row after reaching the column count',
'    IF MOD(l_row_count, l_col_count) = 0 THEN',
'      htp.p(''</div>''); -- Close the current row',
'      IF i > l_heatmap_data.FIRST THEN',
'        htp.p(''<div class="heatmap-matrix">''); -- Start a new row',
'      END IF;',
'    END IF;',
'END LOOP;',
'',
'  htp.p(''</div>'');',
'  ',
'  -- Output HTML for LIKELIHOOD label',
'  htp.p(''<div class="heatmap-label-x">LIKELIHOOD</div>'');',
'END;'))
,p_plug_source_type=>'NATIVE_PLSQL'
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''UNIT_HEAD'' )'))
,p_plug_display_when_cond2=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(114645810018382683140)
,p_name=>'P23_DEPARTMENT'
,p_item_sequence=>140
,p_prompt=>'<b> Department </b>'
,p_placeholder=>'-- Choose department --'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select department',
'from xtd_prtdv_deptlist',
'order by department asc'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'All Departments'
,p_cSize=>30
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT'')'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'N',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(112720411307406815819)
,p_name=>'P23_DEPT_VALUE'
,p_item_sequence=>20
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(112720410813895815814)
,p_name=>'P23_ID'
,p_item_sequence=>10
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109370852654640782599)
,p_name=>'P23_TITLE'
,p_item_sequence=>30
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109373571909729769167)
,p_name=>'P23_TITLE_2'
,p_item_sequence=>40
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109374093154486082190)
,p_name=>'P23_TITLE_3'
,p_item_sequence=>50
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109373575402009769202)
,p_name=>'R23_HEATMAP_VALUE'
,p_item_sequence=>60
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109376178370729835787)
,p_name=>'New'
,p_static_id=>'new'
,p_event_sequence=>40
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P23_TEMP_DEPT'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109376178388499835788)
,p_event_id=>wwv_flow_imp.id(109376178370729835787)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'JAVASCRIPT_EXPRESSION'
,p_affected_elements=>'location.reload();'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109376179425123835798)
,p_name=>'Reload'
,p_static_id=>'reload'
,p_event_sequence=>70
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P23_DEPARTMENT'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109376179529164835799)
,p_event_id=>wwv_flow_imp.id(109376179425123835798)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'location.reload();')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109376501569916042363)
,p_name=>'Reload_1'
,p_static_id=>'reload-2'
,p_event_sequence=>80
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P23_DEPARTMENT_1'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109376501598152042364)
,p_event_id=>wwv_flow_imp.id(109376501569916042363)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'location.reload();')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109375060047816180980)
,p_name=>'Set Dept Value'
,p_static_id=>'set-dept-value'
,p_event_sequence=>30
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P23_DEPT'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109375060107619180981)
,p_event_id=>wwv_flow_imp.id(109375060047816180980)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_name=>'Set Value '
,p_static_id=>'set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P23_DEPT_VALUE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'N',
  'items_to_submit', 'P23_DEPT',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select risk_id, category ',
    'from xtd_prtdv_categories ',
    'where inherent_loss_event = :P9_INHERENT_LOSS_EVENT;')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109375606007976282807)
,p_name=>'Set Value P23_DEPT_VALUE'
,p_static_id=>'set-value-p23-dept-value'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P23_DEPARTMENT'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109375606088154282808)
,p_event_id=>wwv_flow_imp.id(109375606007976282807)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P23_DEPT_VALUE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'N',
  'items_to_submit', 'P23_DEPARTMENT',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select department',
    'from xtd_prtdv_department',
    'where department = :P23_DEPARTMENT;')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
,p_build_option_id=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(112720410574527815812)
,p_event_id=>wwv_flow_imp.id(109375606007976282807)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_processing', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109376501310410042361)
,p_name=>'Set Value P23_DEPT_VALUE_1'
,p_static_id=>'set-value-p23-dept-value-2'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P23_DEPARTMENT_1'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109376501439869042362)
,p_event_id=>wwv_flow_imp.id(109376501310410042361)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P23_DEPT_VALUE_1'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'N',
  'items_to_submit', 'P23_DEPARTMENT_1',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select department',
    'from xtd_prtdv_department',
    'where department = :P23_DEPARTMENT_1;')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
,p_build_option_id=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(112720411103551815817)
,p_event_id=>wwv_flow_imp.id(109376501310410042361)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_processing', 'N')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109373893254172644432)
,p_process_sequence=>30
,p_parent_process_id=>wwv_flow_imp.id(109361434259490813366)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process P23_DEPT'
,p_static_id=>'process-p23-dept'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_process_success_message=>'User created'
,p_internal_uid=>34901467597307072
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109373893581428650531)
,p_process_sequence=>40
,p_parent_process_id=>wwv_flow_imp.id(109361434259490813366)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process P23_DEPT'
,p_static_id=>'process-p23-dept-2'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_process_success_message=>'User created'
,p_internal_uid=>34901794853313171
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109373571879809769166)
,p_process_sequence=>50
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Region Title_2'
,p_static_id=>'set-region-title'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  v_department VARCHAR2(100);',
'BEGIN',
'  IF v_department IS NULL THEN',
'  APEX_UTIL.SET_SESSION_STATE(''P23_TITLE_2'', ''All Departments'');',
'  ELSE',
'  APEX_UTIL.SET_SESSION_STATE(''P23_TITLE_2'', :P23_DEPT);',
'  END IF;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>34580093234431806
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109376502672302042374)
,p_process_sequence=>40
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Region Title (All Dept)_1'
,p_static_id=>'set-region-title-all-dept'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'    select p.department ',
'    into :P23_TITLE',
'    from xtd_prtdv_department p',
'    where department = :P23_DEPARTMENT;',
'',
'    if :P23_TITLE = ''All Departments'' then ',
'        APEX_UTIL.SET_SESSION_STATE(''P23_TITLE'', ''All Departments'');',
'    elsif :P23_TITLE is not null then',
'        APEX_UTIL.SET_SESSION_STATE(''P23_TITLE'', :P23_TITLE);',
'    else',
'        APEX_UTIL.SET_SESSION_STATE(''P23_TITLE'', ''All Departments'');',
'    end if;',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>37510885726705014
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109374093044438082189)
,p_process_sequence=>20
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Region Title (Dept)'
,p_static_id=>'set-region-title-dept'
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
'  APEX_UTIL.SET_SESSION_STATE(''P23_TITLE_3'', v_department);',
'  ELSE',
'  APEX_UTIL.SET_SESSION_STATE(''P23_TITLE_3'', ''Department Not Found'');',
'  END IF;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_process_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''CONTRIBUTOR'')',
'',
'OR APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''SUPERVISOR'')'))
,p_process_when_type=>'EXPRESSION'
,p_process_when2=>'PLSQL'
,p_internal_uid=>35101257862744829
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(114690049308192850971)
,p_process_sequence=>30
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Region Title (Dept)_Admin'
,p_static_id=>'set-region-title-dept-admin'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  v_department VARCHAR2(100);',
'BEGIN',
'  IF :P23_DEPARTMENT IS NOT NULL THEN',
'        SELECT DEPARTMENT || '' Department''',
'        INTO :P23_TITLE',
'        FROM XTD_PRTDV_DEPARTMENT',
'        WHERE DEPARTMENT = :P23_DEPARTMENT;',
'    ELSE',
'        :P23_TITLE := ''All Departments''; ',
'    END IF;',
'',
'--   IF v_department IS NOT NULL THEN',
'--   APEX_UTIL.SET_SESSION_STATE(''P23_TITLE'', v_department);',
'--   ELSE',
'--   APEX_UTIL.SET_SESSION_STATE(''P23_TITLE'', ''All Departments'');',
'--   END IF;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_process_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'')',
'',
'OR APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT'')'))
,p_process_when_type=>'EXPRESSION'
,p_process_when2=>'PLSQL'
,p_internal_uid=>100955635086333866802
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109370852560082782598)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Region Title (Div)'
,p_static_id=>'set-region-title-div'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  v_division VARCHAR2(100);',
'BEGIN',
'  SELECT division INTO v_division',
'  FROM xtd_user_emp',
'  WHERE division = (SELECT division FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username)',
'  AND ROWNUM = 1;',
'',
'  IF v_division IS NOT NULL THEN',
'  APEX_UTIL.SET_SESSION_STATE(''P23_TITLE'', v_division);',
'  ELSE',
'  APEX_UTIL.SET_SESSION_STATE(''P23_TITLE'', ''Division Not Found'');',
'  END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>31860773507445238
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109375606190727282809)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Value P23_DEPT_VALUE'
,p_static_id=>'set-value-p23-dept-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    IF :P23_DEPARTMENT IS NOT NULL THEN',
'        SELECT DEPARTMENT',
'        INTO :P23_DEPT_VALUE',
'        FROM XTD_PRTDV_DEPARTMENT',
'        WHERE DEPARTMENT = :P23_DEPARTMENT;',
'    ELSE',
'        :P23_DEPT_VALUE := NULL; ',
'    END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>36614404151945449
);
wwv_flow_imp.component_end;
end;
/
