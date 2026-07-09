prompt --application/pages/page_00098
begin
--   Manifest
--     PAGE: 00098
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
 p_id=>98
,p_name=>'Risk Register'
,p_alias=>'RISK-REGISTER6'
,p_step_title=>'Risk Register'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'document.addEventListener("DOMContentLoaded", function() {',
'    var region1 = document.getElementById(''inherent_heatmap'');',
'    var region2 = document.getElementById(''residual_heatmap'');',
'    var collapseIcon = document.getElementById(''collapse-icon'');',
'    var expandIcon = document.getElementById(''expand-icon'');',
'    ',
'    region1.classList.add(''collapsed'');',
'    region2.classList.add(''collapsed'');',
'',
'    collapseIcon.style.display = ''none'';',
'    expandIcon.style.display = ''inline-block'';',
'});'))
,p_javascript_code_onload=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function applyThemeStyles() {',
'    var themeStyle = $v(''P0_DARKMODE'');',
'    if (themeStyle === ''Dark'') {',
'        document.body.classList.add(''dark-mode'');',
'    } else {',
'        document.body.classList.remove(''dark-mode'');',
'    }',
'}',
'',
'$(document).ready(function() {',
'    applyThemeStyles();',
'    apex.jQuery(''body'').on(''themeChange'', function() {',
'        applyThemeStyles();',
'    });',
'});',
''))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#apex-edit-view{',
'    border-color: #000000;',
'}',
'',
'body {',
'    width: 100%; ',
'    overflow-x: hidden; ',
'}',
'',
'#heatmap-controls {',
'    position: relative;',
'    display: inline-block;',
'    top: 10px;',
'    left: 50%; ',
'    transform: translateX(-50%); ',
'    /* z-index: 1000; */',
'    /* width: 100%; */',
'    overflow-x: hidden;',
'}',
'',
'.collapsed {',
'    display: none;',
'}',
'#collapse-expand-btn {',
'    width: 150px;',
'    height: 25px; ',
'    display: inline-block;',
'    /* padding: 10px 20px;  */',
'    background-color: #056ac8; ',
'    color: #fff;',
'    text-align: center;',
'    cursor: pointer;',
'    margin-bottom: 20px;',
'    border-radius: 3px;',
'    border: none;',
'    font-size: 12px;',
'    font-weight: bold;',
'    transition: background-color .2s ease,border-color .2s ease,box-shadow .2s ease,color .2s ease;',
'    white-space: nowrap;',
'}',
'',
'#collapse-expand-btn:hover {',
'    background-color: #0784f9;',
'    border: none;',
'}',
'',
'/* #collapse-expand-btn {',
'    border-radius: 3px;',
'    border: none;',
'    background-color: #056ac8;',
'    color: white;',
'    cursor: pointer;',
'    font-size: 12px;',
'    font-family: inherit;',
'    font-weight: bold;',
'} */',
'',
'#expand-icon {',
'    margin-top: 1px;',
'}',
'',
'.region-grandparent{',
'    position: relative;',
'    display: flex;',
'    flex-wrap: wrap;',
'    text-align: center;',
'    align-items: center;',
'    min-width: fit-content;',
'    justify-content: center;',
'}',
'',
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
'',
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
'    width: 100%; ',
'    display: flex; ',
'    flex-direction: column; ',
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
'  transition: all 0.3s; ',
'}',
'',
'.heatmap-block:hover {',
'  transform: scale(1.1); ',
'}',
'',
'.heatmap-block:hover .heatmap-value {',
'  display: block;',
'  font-size: 16px; ',
'  margin-top: -12px; ',
'}',
'',
'.heatmap-block:hover .heatmap-label {',
'  margin-bottom: 14px; ',
'}',
'',
'.heatmap-block:hover .heatmap-label.low-to-medium,',
'.heatmap-block:hover .heatmap-label.medium-to-high {',
'    margin-bottom: 25px;',
'}',
'',
'.heatmap-block:hover .heatmap-value.low-to-medium,',
'.heatmap-block:hover .heatmap-value.medium-to-high {',
'    display: block;',
'    font-size: 14;',
'    margin-top: -10px;',
'}',
'',
'.heatmap-value {',
'  display: block;',
'  position: absolute;',
'  top: 50%;',
'  left: 50%;',
'  transform: translate(-50%, 50%); ',
'  font-weight: bold;',
'  font-size: 14px;',
'  text-align: center;',
'  transition: all 0.3s; ',
'  margin-top: -2px;',
'  color: #000000;',
'}',
'',
'.heatmap-matrix {',
'  display: flex;',
'  align-items: center;',
'  text-align: center;',
'  justify-content: center;',
'  /* flex-wrap: wrap; */',
'  min-width: fit-content;',
'  max-width: 100%; ',
'  margin: 0 auto; ',
'}',
'',
'.heatmap-high {',
'  background-color: #FF0000; /* Red */',
'}',
'',
'.heatmap-medium-high {',
'  background-color: #FFA500; /* Orange */',
'}',
'',
'.heatmap-medium {',
'  background-color: #FFFF00; /* Yellow */',
'}',
'',
'.heatmap-medium-low {',
'  background-color: #00af50; /* Green */',
'}',
'',
'.heatmap-low {',
'  background-color: #00FF00; /* Light Green */',
'}',
'',
'.heatmap-label {',
'  display: block;',
'  text-align: center;',
'  font-size: 12px;',
'  color: black;',
'  font-weight: 450;',
'  transition: all 0.3s; ',
'}',
'',
'.heatmap-label-x {',
'  text-align: center;',
'  font-size: 14px;',
'  color: black;',
'  font-weight: bold;',
'  /* margin-bottom: 20px; */',
'  margin-top: -2px; ',
'}',
'',
'.heatmap-label-y {',
'  display: flex;',
'  text-align: center;',
'  align-items: center;',
'  justify-content: center;',
'  font-size: 14px;',
'  color: black;',
'  font-weight: bold;',
'  transform: rotate(-90deg);',
'  margin-right: -15px; ',
'  /* margin-left: 10px; */',
'  margin-top: -20px;',
'  /* margin-bottom: -100px; */',
'  flex-wrap: nowrap;',
'}',
'',
'/* .heatmap-value {',
'  font-weight: bold;',
'  font-size: 12px;',
'  margin-top: 5px;',
'} */',
'',
'#risk_id_column{',
'    min-width: 90px;',
'}',
'',
'',
'#period_column{',
'    min-width: 90px;',
'}',
'',
'#risk_owner_column{',
'    min-width: 100px;',
'}',
'',
'#kpi_column{',
'    min-width: 200px;',
'}',
'',
'#activity_column{',
'    min-width: 200px;',
'}',
'',
'#loss_event_column{',
'    min-width: 200px;',
'}'))
,p_step_template=>wwv_flow_imp.id(119609025999713557955)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.<p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109419013574113723805)
,p_plug_name=>'&APP_USER'
,p_static_id=>'app-user'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'NOT_EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_application_auth ',
' where application_id            = :APP_ID ',
'   and is_current_authentication = ''Y'' ',
'   and scheme_type_code          = ''NATIVE_APEX_ACCOUNTS'''))
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(114747792184412534293)
,p_plug_name=>'Heatmaps'
,p_static_id=>'heatmaps'
,p_region_template_options=>'#DEFAULT#:js-showMaximizeButton:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>60
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!-- <div id="heatmap-controls">',
'    <button id="collapse-expand-btn" onclick="return toggleHeatmaps()">',
'        <span id="collapse-icon" class="fa fa-compress" style="display: none;"></span>',
'        <span id="expand-icon" class="fa fa-expand" style="display: inline-block;"></span>',
'        Expand Heatmaps',
'    </button>',
'</div>',
'',
'<script>',
'function toggleHeatmaps() {',
'    var region1 = document.getElementById(''inherent_heatmap'');',
'    var region2 = document.getElementById(''residual_heatmap'');',
'    var collapseIcon = document.getElementById(''collapse-icon'');',
'    var expandIcon = document.getElementById(''expand-icon'');',
'    var btn = document.getElementById(''collapse-expand-btn'');',
'    ',
'    if (region1.classList.contains(''collapsed'') && region2.classList.contains(''collapsed'')) {',
'        region1.classList.remove(''collapsed'');',
'        region2.classList.remove(''collapsed'');',
'        collapseIcon.style.display = ''inline-block'';',
'        expandIcon.style.display = ''none'';',
'        btn.textContent = "Collapse Heatmaps";',
'    } else {',
'        region1.classList.add(''collapsed'');',
'        region2.classList.add(''collapsed'');',
'        collapseIcon.style.display = ''none'';',
'        expandIcon.style.display = ''inline-block'';',
'        btn.textContent = "Expand Heatmaps";',
'    }',
'    return false;',
'}',
'</script> -->',
'',
'<div id="heatmap-controls">',
'    <button id="collapse-expand-btn" onclick="return toggleHeatmaps()">',
'        <span id="collapse-icon" class="fa fa-compress"></span>',
'        <span id="expand-icon" class="fa fa-expand" style="display: none;"></span>',
'        <span id="btn-text">Expand Heatmaps</span>',
'    </button>',
'</div>',
'',
'<script>',
'function toggleHeatmaps() {',
'    var region1 = document.getElementById(''inherent_heatmap'');',
'    var region2 = document.getElementById(''residual_heatmap'');',
'    var collapseIcon = document.getElementById(''collapse-icon'');',
'    var expandIcon = document.getElementById(''expand-icon'');',
'    var btnText = document.getElementById(''btn-text'');',
'',
'    if (region1 && region2) {',
'        if (region1.classList.contains(''collapsed'') && region2.classList.contains(''collapsed'')) {',
'            region1.classList.remove(''collapsed'');',
'            region2.classList.remove(''collapsed'');',
'            collapseIcon.style.display = ''inline-block'';',
'            expandIcon.style.display = ''none'';',
'            btnText.textContent = "Collapse Heatmaps";',
'        } else {',
'            region1.classList.add(''collapsed'');',
'            region2.classList.add(''collapsed'');',
'            collapseIcon.style.display = ''none'';',
'            expandIcon.style.display = ''inline-block'';',
'            btnText.textContent = "Expand Heatmaps";',
'        }',
'    } else {',
'        console.error("One or both heatmap regions not found.");',
'    }',
'    return false;',
'}',
'</script>',
''))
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
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(210359994238790323786)
,p_plug_name=>'<p style="text-align: center; margin-right: -75.33px">Inherent Risk Heatmap <br> <i> - &P98_TITLE. - </i></p>'
,p_static_id=>'p-style-text-align-center-margin-right-75-33px-inherent-risk-heatmap-br-i-p98-title-i-p'
,p_region_name=>'inherent_heatmap'
,p_parent_plug_id=>wwv_flow_imp.id(114747792184412534293)
,p_region_template_options=>'#DEFAULT#:js-showMaximizeButton:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>50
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
'--   apex_util.prepare_url(''f?p=''||:APP_ID||'':47:''||:APP_SESSION||''::::P47_DEPT_ID:'' || ovr.id) AS heatmap_link,',
'--   apex_util.prepare_url(''f?p=''||:APP_ID||'':47:''||:APP_SESSION||''::::P47_DEPT_ID:'' || ovr.id || ''::P47_DEPT_VALUE:'' || l_var) AS heatmap_link,',
'  apex_util.prepare_url(''f?p=''||:APP_ID||'':47:''||:APP_SESSION||''::::P47_DEPT_ID,P47_DEPT_VALUE,P47_COMPANY,P47_DIRECTORATE:''||ovr.id||'',''||:P98_DEPARTMENT||'',''||:P98_COMPANY||'',''||:P98_DIRECTORATE) AS heatmap_link,',
'  ovr.no_matrix,',
'  COUNT(dept.id) AS heatmap_value,',
'  ovr.overall',
'  FROM',
'  xtd_prtdv_overall ovr',
'  LEFT JOIN xtd_prtdv_dept_kpi dept ON ovr.id = dept.inherent_overall_id',
'  AND dept.risk_owner = NVL(:P98_DEPARTMENT, risk_owner)',
'  AND dept.DIRECTORATE = NVL(:P98_DIRECTORATE, DIRECTORATE)',
'  AND dept.company = NVL(:P98_COMPANY, company)',
'  GROUP BY',
'  ovr.id,',
'  ovr.impact || '' - '' || ovr.likelihood,',
'  apex_string.get_initials(ovr.overall, 6),',
'--   apex_util.prepare_url(''f?p=''||:APP_ID||'':47:''||:APP_SESSION||''::::P47_DEPT_ID:'' || ovr.id),',
'--   apex_util.prepare_url(''f?p=''||:APP_ID||'':47:''||:APP_SESSION||''::::P47_DEPT_ID:'' || ovr.id || ''::P47_DEPT_VALUE:'' || l_var),',
'-- apex_util.prepare_url(''f?p=''||:APP_ID||'':47:''||:APP_SESSION||''::::P47_DEPT_ID,P47_DEPT_VALUE:''||ovr.id,l_var),',
'apex_util.prepare_url(''f?p=''||:APP_ID||'':47:''||:APP_SESSION||''::::P47_DEPT_ID,P47_DEPT_VALUE,P47_COMPANY,P47_DIRECTORATE:''||ovr.id||'',''||:P98_DEPARTMENT||'',''||:P98_COMPANY||'',''||:P98_DIRECTORATE),',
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
'    -- l_heatmap_link := l_heatmap_data(i).heatmap_link || ''&P31_DEPT_ID='' || l_heatmap_data(i).id || ''&P31_DEPT_VALUE='' || :P98_DEPARTMENT;',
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
 p_id=>wwv_flow_imp.id(210362163495485012139)
,p_plug_name=>'<p style="text-align: center; margin-right: -75.33px;">Residual Risk Heatmap <br> <i> - &P98_TITLE. - </i> </p>'
,p_static_id=>'p-style-text-align-center-margin-right-75-33px-residual-risk-heatmap-br-i-p98-title-i-p'
,p_region_name=>'residual_heatmap'
,p_parent_plug_id=>wwv_flow_imp.id(114747792184412534293)
,p_region_template_options=>'#DEFAULT#:js-showMaximizeButton:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>60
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
'      apex_util.prepare_url(''f?p=''||:APP_ID||'':48:''||:APP_SESSION||''::::P48_DEPT_ID,P48_DEPT_VALUE,P48_COMPANY,P48_DIRECTORATE:''||ovr.id||'',''||:P98_DEPARTMENT||'',''||:P98_COMPANY||'',''||:P98_DIRECTORATE) AS heatmap_link,',
'      ovr.no_matrix,',
'      COUNT(dept.id) AS heatmap_value,',
'      ovr.overall',
'    FROM',
'      xtd_prtdv_overall ovr',
'      LEFT JOIN xtd_prtdv_dept_kpi dept ON ovr.id = dept.residual_overall_id',
'      AND dept.risk_owner = NVL(:P98_DEPARTMENT, risk_owner)',
'      AND (:P98_DIRECTORATE IS NULL OR DIRECTORATE IN :P98_DIRECTORATE)',
'      AND dept.company = NVL(:P98_COMPANY, company)',
'    GROUP BY',
'      ovr.id,',
'      ovr.impact || '' - '' || ovr.likelihood,',
'      apex_string.get_initials(ovr.overall, 6),',
'      apex_util.prepare_url(''f?p=''||:APP_ID||'':48:''||:APP_SESSION||''::::P48_DEPT_ID,P48_DEPT_VALUE,P48_COMPANY,P48_DIRECTORATE:''||ovr.id||'',''||:P98_DEPARTMENT||'',''||:P98_COMPANY||'',''||:P98_DIRECTORATE),',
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
 p_id=>wwv_flow_imp.id(109431570138307965780)
,p_plug_name=>'Risk Profile Admin'
,p_static_id=>'risk-profile-admin'
,p_plug_display_sequence=>110
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    ID,',
'    RISK_ID,',
'    COMPANY,',
'    PERIOD,',
'    DIRECTORATE,',
'    DIVISION,',
'    RISK_OWNER,',
'    KPI,',
'    KPI_ACTIVITY,',
'    INHERENT_RISK,',
'    INHERENT_CAUSE,',
'    INHERENT_CONSEQUENCES,',
'    INHERENT_OPPORTUNITY,',
'    RISK_CATEGORY,',
'    INHERENT_LOSS_EVENT,',
'    INHERENT_IMPACT,',
'    INHERENT_LIKELIHOOD,',
'    INHERENT_OVERALL,',
'    INHERENT_IMPACT_REASON,',
'    INHERENT_LIKELIHOOD_REASON,',
'    INHERENT_EXISTING_CONTROL,',
'    RESIDUAL_IMPACT,',
'    RESIDUAL_LIKELIHOOD,',
'    RESIDUAL_OVERALL,',
'    RISK_ACCEPTED,',
'    RESIDUAL_IMPACT_REASON,',
'    RESIDUAL_LIKELIHOOD_REASON,',
'    RESIDUAL_TREATMENT_PLAN,',
'    RESIDUAL_DUE_DATE,',
'    RESIDUAL_TREATMENT_PIC,',
'    EXPECTED_RISK_IMPACT,',
'    EXPECTED_RISK_LIKELIHOOD,',
'    EXPECTED_RISK_OVERALL,',
'    DEPARTMENT_ID,',
'    INHERENT_OVERALL_ID,',
'    RESIDUAL_OVERALL_ID,',
'    EXPECTED_RISK_OVERALL_ID,',
'    INHERENT_IMPACT_ID,',
'    INHERENT_LIKELIHOOD_ID,',
'    CREATED_DATE,',
'    CREATED_BY,',
'    UPDATED_DATE,',
'    UPDATED_BY, ',
'    STATUS,',
'    SOURCE,',
'    CASE ',
'        WHEN INHERENT_OVERALL = ''Low'' THEN ''#7CFC00'' ',
'        WHEN INHERENT_OVERALL = ''Low to Medium'' THEN ''#00AF50''',
'        WHEN INHERENT_OVERALL = ''Medium'' THEN ''#FFFF00''',
'        WHEN INHERENT_OVERALL = ''Medium to High'' THEN ''#FFAA1D''',
'        WHEN INHERENT_OVERALL = ''High'' THEN ''#FF0000''',
'    END AS INHERENT_bg_color,',
'    CASE ',
'        WHEN RESIDUAL_OVERALL = ''Low'' THEN ''#7CFC00'' ',
'        WHEN RESIDUAL_OVERALL = ''Low to Medium'' THEN ''#00AF50''',
'        WHEN RESIDUAL_OVERALL = ''Medium'' THEN ''#FFFF00''',
'        WHEN RESIDUAL_OVERALL = ''Medium to High'' THEN ''#FFAA1D''',
'        WHEN RESIDUAL_OVERALL = ''High'' THEN ''#FF0000''',
'    END AS RESIDUAL_bg_color,',
'    CASE ',
'        WHEN EXPECTED_RISK_OVERALL = ''Low'' THEN ''#7CFC00'' ',
'        WHEN EXPECTED_RISK_OVERALL = ''Low to Medium'' THEN ''#00AF50''',
'        WHEN EXPECTED_RISK_OVERALL = ''Medium'' THEN ''#FFFF00''',
'        WHEN EXPECTED_RISK_OVERALL = ''Medium to High'' THEN ''#FFAA1D''',
'        WHEN EXPECTED_RISK_OVERALL = ''High'' THEN ''#FF0000''',
'    END AS EXPECTED_RISK_bg_color,',
'    case',
'        when INHERENT_OVERALL = ''Low'' then ''#000000'' ',
'        when INHERENT_OVERALL = ''Low to Medium'' then ''#000000''',
'        when INHERENT_OVERALL = ''Medium'' then ''#000000''',
'        when INHERENT_OVERALL = ''Medium to High'' then ''#000000''',
'        when INHERENT_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as INHERENT_color,',
'       case',
'        when RESIDUAL_OVERALL = ''Low'' then ''#000000'' ',
'        when RESIDUAL_OVERALL = ''Low to Medium'' then ''#000000''',
'        when RESIDUAL_OVERALL = ''Medium'' then ''#000000''',
'        when RESIDUAL_OVERALL = ''Medium to High'' then ''#000000''',
'        when RESIDUAL_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as RESIDUAL_color,',
'       case',
'        when EXPECTED_RISK_OVERALL = ''Low'' then ''#000000'' ',
'        when EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#000000''',
'        when EXPECTED_RISK_OVERALL = ''Medium'' then ''#000000''',
'        when EXPECTED_RISK_OVERALL = ''Medium to High'' then ''#000000''',
'        when EXPECTED_RISK_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as EXPECTED_RISK_color,',
'    CASE ',
'        WHEN STATUS = ''OPEN'' THEN ''#A9A9A9'' ',
'        WHEN STATUS = ''ON PROGRESS'' THEN ''#4CBB17''',
'        WHEN STATUS = ''SUBMITTED FOR REVIEW'' THEN ''#FFFF00''',
'        WHEN STATUS = ''ON REVIEW'' THEN ''#FFFF00''',
'        WHEN STATUS = ''SUBMITTED FOR APPROVAL'' THEN ''#4CBB17''',
'        WHEN STATUS = ''APPROVED'' THEN ''#7CFC00''',
'        WHEN STATUS = ''NEED REVISION'' THEN ''#FFAA1D''',
'        WHEN STATUS = ''ON REVISION'' THEN ''#ffcc99''',
'        WHEN STATUS = ''SUBMITTED FOR REVIEW (REVISION)'' THEN ''#FFFF00''',
'    END AS STATUS_bg_color,',
'    CASE ',
'        WHEN STATUS = ''OPEN'' THEN ''#000000'' ',
'        WHEN STATUS = ''ON PROGRESS'' THEN ''#000000''',
'        WHEN STATUS = ''SUBMITTED FOR REVIEW'' THEN ''#000000''',
'        WHEN STATUS = ''ON REVIEW'' THEN ''#000000''',
'        WHEN STATUS = ''SUBMITTED FOR APPROVAL'' THEN ''#000000''',
'        WHEN STATUS = ''APPROVED'' THEN ''#000000''',
'        WHEN STATUS = ''NEED REVISION'' THEN ''#000000''',
'        WHEN STATUS = ''ON REVISION'' THEN ''#000000''',
'        WHEN STATUS = ''SUBMITTED FOR REVIEW (REVISION)'' THEN ''#000000''',
'    END AS STATUS_text_color,',
'    CASE ',
'        WHEN STATUS = ''OPEN'' THEN '''' ',
'        WHEN STATUS = ''ON PROGRESS'' THEN ''''',
'        WHEN STATUS = ''SUBMITTED FOR REVIEW'' THEN ''''',
'        WHEN STATUS = ''ON REVIEW'' THEN ''''',
'        WHEN STATUS = ''SUBMITTED FOR APPROVAL'' THEN ''''',
'        WHEN STATUS = ''APPROVED'' THEN ''''',
'        WHEN STATUS = ''NEED REVISION'' THEN ''''',
'        WHEN STATUS = ''ON REVISION'' THEN ''''',
'        WHEN STATUS = ''SUBMITTED FOR REVIEW (REVISION)'' THEN ''''',
'    END AS DETAILS',
'FROM ',
'    XTD_PRTDV_DEPT_KPI',
'WHERE ',
'    (:P98_DEPARTMENT IS NULL OR RISK_OWNER IN :P98_DEPARTMENT)',
'    -- AND (:P98_DEPARTMENT IS NULL OR DIVISION IN (SELECT DISTINCT DIVISION FROM XTD_PRTDV_DEPTLIST WHERE DEPARTMENT = :P98_DEPARTMENT))',
'    -- AND (:P98_DEPARTMENT IS NULL OR DIRECTORATE IN (SELECT DISTINCT DIRECTORATE FROM XTD_PRTDV_DEPTLIST WHERE DEPARTMENT = :P98_DEPARTMENT))',
'AND (:P98_DIRECTORATE IS NULL OR DIRECTORATE IN :P98_DIRECTORATE)',
'AND (:P98_COMPANY IS NULL OR COMPANY IN :P98_COMPANY)',
'ORDER BY ',
'    UPDATED_DATE DESC,',
'    CASE ',
'        WHEN UPDATED_DATE IS NULL THEN CREATED_DATE ',
'        ELSE UPDATED_DATE ',
'    END DESC;'))
,p_plug_source_type=>'NATIVE_IR'
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'' )',
'',
'OR APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT'' )'))
,p_plug_display_when_cond2=>'PLSQL'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Risk Profile Admin'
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
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(109431570267243965780)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:43:&SESSION.::&DEBUG.::P43_ID:#ID#'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>95706026404516332311
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431571399761965783)
,p_db_column_name=>'COMPANY'
,p_display_order=>50
,p_column_identifier=>'C'
,p_column_label=>'Company'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431573459785965785)
,p_db_column_name=>'CREATED_BY'
,p_display_order=>180
,p_column_identifier=>'H'
,p_column_label=>'Created By'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431572998928965785)
,p_db_column_name=>'CREATED_DATE'
,p_display_order=>170
,p_column_identifier=>'G'
,p_column_label=>'Created Date'
,p_column_type=>'DATE'
,p_format_mask=>'DD/MM/YYYY'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109428592066426465887)
,p_db_column_name=>'DEPARTMENT_ID'
,p_display_order=>210
,p_column_identifier=>'AP'
,p_column_label=>'Department ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(114747792586793534297)
,p_db_column_name=>'DETAILS'
,p_display_order=>10
,p_column_identifier=>'BB'
,p_column_label=>'Details'
,p_column_link=>'f?p=&APP_ID.:97:&SESSION.::&DEBUG.::P97_RISK_ID:#ID#'
,p_column_linktext=>'<span aria-hidden="true" class="fa fa-file-search" alt="Details"></span>'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_column_alignment=>'CENTER'
,p_static_id=>'details'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109421351778041097592)
,p_db_column_name=>'DIRECTORATE'
,p_display_order=>60
,p_column_identifier=>'AN'
,p_column_label=>'Directorate'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431572203122965784)
,p_db_column_name=>'DIVISION'
,p_display_order=>80
,p_column_identifier=>'E'
,p_column_label=>'Division'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109429149713225767617)
,p_db_column_name=>'EXPECTED_RISK_BG_COLOR'
,p_display_order=>240
,p_column_identifier=>'AV'
,p_column_label=>'Expected Risk Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109429149998425767620)
,p_db_column_name=>'EXPECTED_RISK_COLOR'
,p_display_order=>270
,p_column_identifier=>'AY'
,p_column_label=>'Expected Risk Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13790941903047415697)
,p_db_column_name=>'EXPECTED_RISK_IMPACT'
,p_display_order=>460
,p_column_identifier=>'BV'
,p_column_label=>'Expected Risk Impact'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13790942004729415698)
,p_db_column_name=>'EXPECTED_RISK_LIKELIHOOD'
,p_display_order=>470
,p_column_identifier=>'BW'
,p_column_label=>'Expected Risk Likelihood'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109429149409367767614)
,p_db_column_name=>'EXPECTED_RISK_OVERALL'
,p_display_order=>160
,p_column_identifier=>'AS'
,p_column_label=>'Expected Risk Overall'
,p_column_html_expression=>'<div style="background-color: #EXPECTED_RISK_BG_COLOR#; text-align: center; color: #EXPECTED_RISK_COLOR#;">#EXPECTED_RISK_OVERALL#</div>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13790942331340415701)
,p_db_column_name=>'EXPECTED_RISK_OVERALL_ID'
,p_display_order=>500
,p_column_identifier=>'BZ'
,p_column_label=>'Expected Risk Overall Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431570592950965781)
,p_db_column_name=>'ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109429149483165767615)
,p_db_column_name=>'INHERENT_BG_COLOR'
,p_display_order=>220
,p_column_identifier=>'AT'
,p_column_label=>'Inherent Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13790892147995656231)
,p_db_column_name=>'INHERENT_CAUSE'
,p_display_order=>300
,p_column_identifier=>'BF'
,p_column_label=>'Inherent Cause'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109429149821275767618)
,p_db_column_name=>'INHERENT_COLOR'
,p_display_order=>250
,p_column_identifier=>'AW'
,p_column_label=>'Inherent Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13790892271491656232)
,p_db_column_name=>'INHERENT_CONSEQUENCES'
,p_display_order=>310
,p_column_identifier=>'BG'
,p_column_label=>'Inherent Consequences'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13790892901228656238)
,p_db_column_name=>'INHERENT_EXISTING_CONTROL'
,p_display_order=>370
,p_column_identifier=>'BM'
,p_column_label=>'Inherent Existing Control'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13790892470984656234)
,p_db_column_name=>'INHERENT_IMPACT'
,p_display_order=>330
,p_column_identifier=>'BI'
,p_column_label=>'Inherent Impact'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13790942388279415702)
,p_db_column_name=>'INHERENT_IMPACT_ID'
,p_display_order=>510
,p_column_identifier=>'CA'
,p_column_label=>'Inherent Impact Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13790892634058656236)
,p_db_column_name=>'INHERENT_IMPACT_REASON'
,p_display_order=>350
,p_column_identifier=>'BK'
,p_column_label=>'Inherent Impact Reason'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13790892559972656235)
,p_db_column_name=>'INHERENT_LIKELIHOOD'
,p_display_order=>340
,p_column_identifier=>'BJ'
,p_column_label=>'Inherent Likelihood'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13790942463580415703)
,p_db_column_name=>'INHERENT_LIKELIHOOD_ID'
,p_display_order=>520
,p_column_identifier=>'CB'
,p_column_label=>'Inherent Likelihood Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13790892822293656237)
,p_db_column_name=>'INHERENT_LIKELIHOOD_REASON'
,p_display_order=>360
,p_column_identifier=>'BL'
,p_column_label=>'Inherent Likelihood Reason'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109426976551518332509)
,p_db_column_name=>'INHERENT_LOSS_EVENT'
,p_display_order=>130
,p_column_identifier=>'AO'
,p_column_label=>'Risk/Loss Event/Issue'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_static_id=>'loss_event_column'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13790892375052656233)
,p_db_column_name=>'INHERENT_OPPORTUNITY'
,p_display_order=>320
,p_column_identifier=>'BH'
,p_column_label=>'Inherent Opportunity'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109429149156670767612)
,p_db_column_name=>'INHERENT_OVERALL'
,p_display_order=>140
,p_column_identifier=>'AQ'
,p_column_label=>'Inherent Overall'
,p_column_html_expression=>'<div style="background-color:#INHERENT_BG_COLOR#; text-align: center; color: #INHERENT_COLOR#;">#INHERENT_OVERALL#</div>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13790942098177415699)
,p_db_column_name=>'INHERENT_OVERALL_ID'
,p_display_order=>480
,p_column_identifier=>'BX'
,p_column_label=>'Inherent Overall Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13790892101003656230)
,p_db_column_name=>'INHERENT_RISK'
,p_display_order=>290
,p_column_identifier=>'BE'
,p_column_label=>'Inherent Risk'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(114747794822492534320)
,p_db_column_name=>'KPI'
,p_display_order=>100
,p_column_identifier=>'BD'
,p_column_label=>'KPI'
,p_column_type=>'STRING'
,p_static_id=>'kpi_column'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(114747792595124534298)
,p_db_column_name=>'KPI_ACTIVITY'
,p_display_order=>110
,p_column_identifier=>'BC'
,p_column_label=>'Activity'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_static_id=>'activity_column'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431571795959965783)
,p_db_column_name=>'PERIOD'
,p_display_order=>40
,p_column_identifier=>'D'
,p_column_label=>'Periode'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_static_id=>'period_column'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109429149605308767616)
,p_db_column_name=>'RESIDUAL_BG_COLOR'
,p_display_order=>230
,p_column_identifier=>'AU'
,p_column_label=>'Residual Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109429149911584767619)
,p_db_column_name=>'RESIDUAL_COLOR'
,p_display_order=>260
,p_column_identifier=>'AX'
,p_column_label=>'Residual Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13790941713507415695)
,p_db_column_name=>'RESIDUAL_DUE_DATE'
,p_display_order=>440
,p_column_identifier=>'BT'
,p_column_label=>'Residual Due Date'
,p_column_type=>'DATE'
,p_column_alignment=>'CENTER'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13790892989286656239)
,p_db_column_name=>'RESIDUAL_IMPACT'
,p_display_order=>380
,p_column_identifier=>'BN'
,p_column_label=>'Residual Impact'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13790893300414656242)
,p_db_column_name=>'RESIDUAL_IMPACT_REASON'
,p_display_order=>410
,p_column_identifier=>'BQ'
,p_column_label=>'Residual Impact Reason'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13790893039069656240)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD'
,p_display_order=>390
,p_column_identifier=>'BO'
,p_column_label=>'Residual Likelihood'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13790941501489415693)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD_REASON'
,p_display_order=>420
,p_column_identifier=>'BR'
,p_column_label=>'Residual Likelihood Reason'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109429149325136767613)
,p_db_column_name=>'RESIDUAL_OVERALL'
,p_display_order=>150
,p_column_identifier=>'AR'
,p_column_label=>'Residual Overall'
,p_column_html_expression=>'<div style="background-color: #RESIDUAL_BG_COLOR#; text-align: center; color: #RESIDUAL_COLOR#;">#RESIDUAL_OVERALL#</div>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13790942214217415700)
,p_db_column_name=>'RESIDUAL_OVERALL_ID'
,p_display_order=>490
,p_column_identifier=>'BY'
,p_column_label=>'Residual Overall Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13790941757575415696)
,p_db_column_name=>'RESIDUAL_TREATMENT_PIC'
,p_display_order=>450
,p_column_identifier=>'BU'
,p_column_label=>'Residual Treatment Pic'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13790941543906415694)
,p_db_column_name=>'RESIDUAL_TREATMENT_PLAN'
,p_display_order=>430
,p_column_identifier=>'BS'
,p_column_label=>'Residual Treatment Plan'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13790893198461656241)
,p_db_column_name=>'RISK_ACCEPTED'
,p_display_order=>400
,p_column_identifier=>'BP'
,p_column_label=>'Risk Accepted'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109415135320726526531)
,p_db_column_name=>'RISK_CATEGORY'
,p_display_order=>120
,p_column_identifier=>'AL'
,p_column_label=>'Risk Category'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109433513545357660851)
,p_db_column_name=>'RISK_ID'
,p_display_order=>30
,p_column_identifier=>'AK'
,p_column_label=>'Risk ID'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_static_id=>'risk_id_column'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431572627479965784)
,p_db_column_name=>'RISK_OWNER'
,p_display_order=>90
,p_column_identifier=>'F'
,p_column_label=>'Risk Owner'
,p_column_html_expression=>'<div style="font-weight: bold;">#RISK_OWNER#</div>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_static_id=>'risk_owner_column'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13790942579061415704)
,p_db_column_name=>'SOURCE'
,p_display_order=>530
,p_column_identifier=>'CC'
,p_column_label=>'Source'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109398611809092252223)
,p_db_column_name=>'STATUS'
,p_display_order=>20
,p_column_identifier=>'AZ'
,p_column_label=>'Status'
,p_column_html_expression=>'<div style="background-color:#STATUS_BG_COLOR#; color:#STATUS_TEXT_COLOR#; text-align: center; min-width: fit-content; font-weight: bold;">#STATUS#</div>'
,p_column_type=>'STRING'
,p_display_text_as=>'WITHOUT_MODIFICATION'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(110893740487915181604)
,p_db_column_name=>'STATUS_BG_COLOR'
,p_display_order=>280
,p_column_identifier=>'BA'
,p_column_label=>'Status Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13792313781609300794)
,p_db_column_name=>'STATUS_TEXT_COLOR'
,p_display_order=>540
,p_column_identifier=>'CD'
,p_column_label=>'Status Text Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431574197805965786)
,p_db_column_name=>'UPDATED_BY'
,p_display_order=>200
,p_column_identifier=>'J'
,p_column_label=>'Updated By'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431573807105965785)
,p_db_column_name=>'UPDATED_DATE'
,p_display_order=>190
,p_column_identifier=>'I'
,p_column_label=>'Updated Date'
,p_column_type=>'DATE'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(109431622186875966984)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'137468'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_display_rows=>10
,p_report_columns=>'DETAILS:STATUS:RISK_ID:PERIOD:COMPANY:DIRECTORATE:DIVISION:RISK_OWNER:KPI:KPI_ACTIVITY:INHERENT_LOSS_EVENT:RISK_CATEGORY:INHERENT_OVERALL:RESIDUAL_OVERALL:EXPECTED_RISK_OVERALL'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109419548284813269788)
,p_plug_name=>'Risk Profile Non-Admin'
,p_static_id=>'risk-profile-non-admin'
,p_plug_display_sequence=>120
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ID,',
'       RISK_ID,',
'       KPI_ACTIVITY,',
'       COMPANY,',
'       PERIOD,',
'       DIRECTORATE,',
'       DIVISION,',
'       RISK_OWNER,',
'       INHERENT_LOSS_EVENT,',
'       RISK_CATEGORY,',
'       INHERENT_OVERALL,',
'       RESIDUAL_OVERALL,',
'       EXPECTED_RISK_OVERALL,',
'       CREATED_DATE,',
'       CREATED_BY,',
'       UPDATED_DATE,',
'       UPDATED_BY,',
'       STATUS,',
'       CASE ',
'        WHEN INHERENT_OVERALL = ''Low'' THEN ''#7CFC00'' ',
'        WHEN INHERENT_OVERALL = ''Low to Medium'' THEN ''#00AF50''',
'        WHEN INHERENT_OVERALL = ''Medium'' THEN ''#FFFF00''',
'        WHEN INHERENT_OVERALL = ''Medium to High'' THEN ''#FFAA1D''',
'        WHEN INHERENT_OVERALL = ''High'' THEN ''#FF0000''',
'       END AS INHERENT_bg_color,',
'       CASE ',
'        WHEN RESIDUAL_OVERALL = ''Low'' THEN ''#7CFC00'' ',
'        WHEN RESIDUAL_OVERALL = ''Low to Medium'' THEN ''#00AF50''',
'        WHEN RESIDUAL_OVERALL = ''Medium'' THEN ''#FFFF00''',
'        WHEN RESIDUAL_OVERALL = ''Medium to High'' THEN ''#FFAA1D''',
'        WHEN RESIDUAL_OVERALL = ''High'' THEN ''#FF0000''',
'       END AS RESIDUAL_bg_color,',
'       CASE ',
'        WHEN EXPECTED_RISK_OVERALL = ''Low'' THEN ''#7CFC00'' ',
'        WHEN EXPECTED_RISK_OVERALL = ''Low to Medium'' THEN ''#00AF50''',
'        WHEN EXPECTED_RISK_OVERALL = ''Medium'' THEN ''#FFFF00''',
'        WHEN EXPECTED_RISK_OVERALL = ''Medium to High'' THEN ''#FFAA1D''',
'        WHEN EXPECTED_RISK_OVERALL = ''High'' THEN ''#FF0000''',
'       END AS EXPECTED_RISK_bg_color,',
'       CASE ',
'        WHEN INHERENT_OVERALL = ''High'' THEN ''#FFFFFF''',
'        ELSE NULL',
'       END AS INHERENT_color,',
'       CASE ',
'        WHEN RESIDUAL_OVERALL = ''High'' THEN ''#FFFFFF''',
'        ELSE NULL',
'       END AS RESIDUAL_color,',
'       CASE ',
'        WHEN EXPECTED_RISK_OVERALL = ''High'' THEN ''#FFFFFF''',
'        ELSE NULL',
'       END AS EXPECTED_RISK_color,',
'       CASE ',
'        WHEN STATUS = ''OPEN'' THEN ''#A9A9A9'' ',
'        WHEN STATUS = ''ON PROGRESS'' THEN ''#4CBB17''',
'        WHEN STATUS = ''SUBMITTED FOR REVIEW'' THEN ''#FFFF00''',
'        WHEN STATUS = ''ON REVIEW'' THEN ''#FFFF00''',
'        WHEN STATUS = ''SUBMITTED FOR APPROVAL'' THEN ''#4CBB17''',
'        WHEN STATUS = ''APPROVED'' THEN ''#7CFC00''',
'        WHEN STATUS = ''NEED REVISION'' THEN ''#FFAA1D''',
'        WHEN STATUS = ''ON REVISION'' THEN ''#FFAA1D''',
'       END AS STATUS_bg_color',
'FROM XTD_PRTDV_DEPT_KPI ',
'-- LEFT JOIN xtd_prtdv_company c ON d.company = c.id',
'-- LEFT JOIN xtd_prtdv_directorate p ON d.directorate = p.id',
'-- LEFT JOIN xtd_prtdv_division a ON d.division = a.id',
'-- LEFT JOIN xtd_prtdv_department b ON d.risk_owner = b.id',
'WHERE ',
'    risk_owner = (SELECT department FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username)',
'ORDER BY ',
'    UPDATED_DATE DESC,',
'CASE ',
'    WHEN UPDATED_DATE IS NULL THEN CREATED_DATE ',
'    ELSE UPDATED_DATE ',
'END DESC;'))
,p_plug_source_type=>'NATIVE_IR'
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'NOT APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'' )',
'',
'AND NOT APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT'' )'))
,p_plug_display_when_cond2=>'PLSQL'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Risk Profile Non-Admin'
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
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(109419548382700269789)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>95694004519972636320
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109419548712126269792)
,p_db_column_name=>'COMPANY'
,p_display_order=>60
,p_column_identifier=>'C'
,p_column_label=>'Company'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109419549402975269799)
,p_db_column_name=>'CREATED_BY'
,p_display_order=>150
,p_column_identifier=>'J'
,p_column_label=>'Created By'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109419549299927269798)
,p_db_column_name=>'CREATED_DATE'
,p_display_order=>140
,p_column_identifier=>'I'
,p_column_label=>'Created Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'DD/MM/YYYY'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109419552385359269829)
,p_db_column_name=>'DIRECTORATE'
,p_display_order=>70
,p_column_identifier=>'M'
,p_column_label=>'Directorate'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109419548907193269794)
,p_db_column_name=>'DIVISION'
,p_display_order=>80
,p_column_identifier=>'E'
,p_column_label=>'Division'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109427571553212175919)
,p_db_column_name=>'EXPECTED_RISK_BG_COLOR'
,p_display_order=>200
,p_column_identifier=>'V'
,p_column_label=>'Expected Risk Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109427571848271175922)
,p_db_column_name=>'EXPECTED_RISK_COLOR'
,p_display_order=>230
,p_column_identifier=>'Y'
,p_column_label=>'Expected Risk Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109432190055725128490)
,p_db_column_name=>'EXPECTED_RISK_OVERALL'
,p_display_order=>240
,p_column_identifier=>'Z'
,p_column_label=>'Expected Risk Overall'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109419548467153269790)
,p_db_column_name=>'ID'
,p_display_order=>10
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109427571333171175917)
,p_db_column_name=>'INHERENT_BG_COLOR'
,p_display_order=>180
,p_column_identifier=>'T'
,p_column_label=>'Inherent Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109427571604812175920)
,p_db_column_name=>'INHERENT_COLOR'
,p_display_order=>210
,p_column_identifier=>'W'
,p_column_label=>'Inherent Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109426976975368332514)
,p_db_column_name=>'INHERENT_LOSS_EVENT'
,p_display_order=>100
,p_column_identifier=>'S'
,p_column_label=>'Risk/Loss Event/Issue'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109422678700814141291)
,p_db_column_name=>'INHERENT_OVERALL'
,p_display_order=>120
,p_column_identifier=>'R'
,p_column_label=>'Inherent Overall'
,p_column_html_expression=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!-- <div class="#CSS_COLOR#">#INHERENT_OVERALL#</div> -->',
'',
'<div style="background-color:#INHERENT_BG_COLOR#; text-align: center; color: #INHERENT_COLOR#;">#INHERENT_OVERALL#</div>',
''))
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109422678637876141290)
,p_db_column_name=>'KPI_ACTIVITY'
,p_display_order=>40
,p_column_identifier=>'Q'
,p_column_label=>'Activity'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109419548850328269793)
,p_db_column_name=>'PERIOD'
,p_display_order=>50
,p_column_identifier=>'D'
,p_column_label=>'Periode'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109427571401917175918)
,p_db_column_name=>'RESIDUAL_BG_COLOR'
,p_display_order=>190
,p_column_identifier=>'U'
,p_column_label=>'Residual Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109427571699955175921)
,p_db_column_name=>'RESIDUAL_COLOR'
,p_display_order=>220
,p_column_identifier=>'X'
,p_column_label=>'Residual Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109421351716918097591)
,p_db_column_name=>'RESIDUAL_OVERALL'
,p_display_order=>130
,p_column_identifier=>'P'
,p_column_label=>'Residual Overall'
,p_column_html_expression=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!-- <div class="#CSS_COLOR#">#RESIDUAL_OVERALL#</div> -->',
'',
'<div style="background-color: #RESIDUAL_BG_COLOR#; text-align: center; color: #RESIDUAL_COLOR#;">#RESIDUAL_OVERALL#</div>'))
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109419549100816269796)
,p_db_column_name=>'RISK_CATEGORY'
,p_display_order=>110
,p_column_identifier=>'G'
,p_column_label=>'Risk Category'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109419548640762269791)
,p_db_column_name=>'RISK_ID'
,p_display_order=>30
,p_column_identifier=>'B'
,p_column_label=>'Risk ID'
,p_column_link=>'f?p=&APP_ID.:19:&SESSION.::&DEBUG.::P19_RISK_ID:#ID#'
,p_column_linktext=>'#RISK_ID#'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109419549037268269795)
,p_db_column_name=>'RISK_OWNER'
,p_display_order=>90
,p_column_identifier=>'F'
,p_column_label=>'Risk Owner'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(112778149323637499093)
,p_db_column_name=>'STATUS'
,p_display_order=>20
,p_column_identifier=>'AA'
,p_column_label=>'Status'
,p_column_html_expression=>'<div style="background-color:#STATUS_BG_COLOR#; text-align: center; min-width: fit-content; font-weight: bold;">#STATUS#</div>'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(112778149459552499094)
,p_db_column_name=>'STATUS_BG_COLOR'
,p_display_order=>250
,p_column_identifier=>'AB'
,p_column_label=>'Status Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109419549633514269801)
,p_db_column_name=>'UPDATED_BY'
,p_display_order=>170
,p_column_identifier=>'L'
,p_column_label=>'Updated By'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109419549462592269800)
,p_db_column_name=>'UPDATED_DATE'
,p_display_order=>160
,p_column_identifier=>'K'
,p_column_label=>'Updated Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(109419574961164458618)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'228403'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'STATUS:RISK_ID:KPI_ACTIVITY:COMPANY:PERIOD:DIRECTORATE:DIVISION:RISK_OWNER:INHERENT_LOSS_EVENT:RISK_CATEGORY:INHERENT_OVERALL:RESIDUAL_OVERALL:EXPECTED_RISK_OVERALL:CREATED_DATE:CREATED_BY:UPDATED_DATE:UPDATED_BY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109431764239170677485)
,p_plug_name=>'Risk Profile Unit Head'
,p_static_id=>'risk-profile-unit-head'
,p_plug_display_sequence=>130
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ID,',
'       RISK_ID,',
'       KPI_ACTIVITY,',
'       COMPANY,',
'       PERIOD,',
'       DIRECTORATE,',
'       DIVISION,',
'       RISK_OWNER,',
'       INHERENT_LOSS_EVENT,',
'       RISK_CATEGORY,',
'       INHERENT_OVERALL,',
'       RESIDUAL_OVERALL,',
'       EXPECTED_RISK_OVERALL,',
'       CREATED_DATE,',
'       CREATED_BY,',
'       UPDATED_DATE,',
'       UPDATED_BY,',
'       case ',
'        when INHERENT_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when INHERENT_OVERALL = ''Low to Medium'' then ''#00AF50''',
'        when INHERENT_OVERALL = ''Medium'' then ''#FFFF00''',
'        when INHERENT_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when INHERENT_OVERALL = ''High'' then ''#FF0000''',
'       end as INHERENT_bg_color,',
'       case ',
'        when RESIDUAL_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when RESIDUAL_OVERALL = ''Low to Medium'' then ''#00AF50''',
'        when RESIDUAL_OVERALL = ''Medium'' then ''#FFFF00''',
'        when RESIDUAL_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when RESIDUAL_OVERALL = ''High'' then ''#FF0000''',
'       end as RESIDUAL_bg_color,',
'       case ',
'        when EXPECTED_RISK_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#00AF50''',
'        when EXPECTED_RISK_OVERALL = ''Medium'' then ''#FFFF00''',
'        when EXPECTED_RISK_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when EXPECTED_RISK_OVERALL = ''High'' then ''#FF0000''',
'       end as EXPECTED_RISK_bg_color,',
'       case ',
'        when INHERENT_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as INHERENT_color,',
'       case ',
'        when RESIDUAL_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as RESIDUAL_color,',
'       case ',
'        when EXPECTED_RISK_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as EXPECTED_RISK_color',
'FROM XTD_PRTDV_DEPT_KPI ',
'-- LEFT JOIN xtd_prtdv_company c ON d.company = c.id',
'-- LEFT JOIN xtd_prtdv_directorate p ON d.directorate = p.id',
'-- LEFT JOIN xtd_prtdv_division a ON d.division = a.id',
'-- LEFT JOIN xtd_prtdv_department b ON d.risk_owner = b.id',
'WHERE ',
'    division = (SELECT division FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username)',
'AND ',
'    :P98_DEPARTMENT_1 IS NULL OR RISK_OWNER = (SELECT DEPARTMENT FROM XTD_PRTDV_DEPARTMENT WHERE DEPARTMENT = :P98_DEPARTMENT_1)',
'ORDER BY ',
'    UPDATED_DATE DESC,',
'    CASE ',
'        WHEN UPDATED_DATE IS NULL THEN CREATED_DATE ',
'        ELSE UPDATED_DATE ',
'    END DESC;'))
,p_plug_source_type=>'NATIVE_IR'
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''UNIT_HEAD'' )'))
,p_plug_display_when_cond2=>'PLSQL'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Risk Profile Unit Head'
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
 p_id=>wwv_flow_imp.id(109431764257977677486)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>95706220395250044017
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431764773407677491)
,p_db_column_name=>'COMPANY'
,p_display_order=>50
,p_column_identifier=>'E'
,p_column_label=>'Company'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431765736790677500)
,p_db_column_name=>'CREATED_BY'
,p_display_order=>140
,p_column_identifier=>'N'
,p_column_label=>'Created By'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431765573384677499)
,p_db_column_name=>'CREATED_DATE'
,p_display_order=>130
,p_column_identifier=>'M'
,p_column_label=>'Created Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'DD/MM/YYYY'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431764855595677492)
,p_db_column_name=>'DIRECTORATE'
,p_display_order=>60
,p_column_identifier=>'F'
,p_column_label=>'Directorate'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431765038765677493)
,p_db_column_name=>'DIVISION'
,p_display_order=>70
,p_column_identifier=>'G'
,p_column_label=>'Division'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431766219010677505)
,p_db_column_name=>'EXPECTED_RISK_BG_COLOR'
,p_display_order=>190
,p_column_identifier=>'S'
,p_column_label=>'Expected Risk Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431766552378677508)
,p_db_column_name=>'EXPECTED_RISK_COLOR'
,p_display_order=>220
,p_column_identifier=>'V'
,p_column_label=>'Expected Risk Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109432189990045128489)
,p_db_column_name=>'EXPECTED_RISK_OVERALL'
,p_display_order=>230
,p_column_identifier=>'W'
,p_column_label=>'Expected Risk Overall'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431764430387677487)
,p_db_column_name=>'ID'
,p_display_order=>10
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431766009795677503)
,p_db_column_name=>'INHERENT_BG_COLOR'
,p_display_order=>170
,p_column_identifier=>'Q'
,p_column_label=>'Inherent Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431766266404677506)
,p_db_column_name=>'INHERENT_COLOR'
,p_display_order=>200
,p_column_identifier=>'T'
,p_column_label=>'Inherent Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431765225819677495)
,p_db_column_name=>'INHERENT_LOSS_EVENT'
,p_display_order=>90
,p_column_identifier=>'I'
,p_column_label=>'Risk/Loss Event/Issue'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431765388711677497)
,p_db_column_name=>'INHERENT_OVERALL'
,p_display_order=>110
,p_column_identifier=>'K'
,p_column_label=>'Inherent Overall'
,p_column_html_expression=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!-- <div class="#CSS_COLOR#">#INHERENT_OVERALL#</div> -->',
'',
'<div style="background-color:#INHERENT_BG_COLOR#; text-align: center; color: #INHERENT_COLOR#;">#INHERENT_OVERALL#</div>',
''))
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431764610107677489)
,p_db_column_name=>'KPI_ACTIVITY'
,p_display_order=>30
,p_column_identifier=>'C'
,p_column_label=>'Activity'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431764699204677490)
,p_db_column_name=>'PERIOD'
,p_display_order=>40
,p_column_identifier=>'D'
,p_column_label=>'Periode'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431766103807677504)
,p_db_column_name=>'RESIDUAL_BG_COLOR'
,p_display_order=>180
,p_column_identifier=>'R'
,p_column_label=>'Residual Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431766369519677507)
,p_db_column_name=>'RESIDUAL_COLOR'
,p_display_order=>210
,p_column_identifier=>'U'
,p_column_label=>'Residual Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431765484113677498)
,p_db_column_name=>'RESIDUAL_OVERALL'
,p_display_order=>120
,p_column_identifier=>'L'
,p_column_label=>'Residual Overall'
,p_column_html_expression=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!-- <div class="#CSS_COLOR#">#RESIDUAL_OVERALL#</div> -->',
'',
'<div style="background-color: #RESIDUAL_BG_COLOR#; text-align: center; color: #RESIDUAL_COLOR#;">#RESIDUAL_OVERALL#</div>'))
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431765320312677496)
,p_db_column_name=>'RISK_CATEGORY'
,p_display_order=>100
,p_column_identifier=>'J'
,p_column_label=>'Risk Category'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431764512953677488)
,p_db_column_name=>'RISK_ID'
,p_display_order=>20
,p_column_identifier=>'B'
,p_column_label=>'Risk ID'
,p_column_link=>'f?p=&APP_ID.:19:&SESSION.::&DEBUG.::P19_RISK_ID:#ID#'
,p_column_linktext=>'#RISK_ID#'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431765084625677494)
,p_db_column_name=>'RISK_OWNER'
,p_display_order=>80
,p_column_identifier=>'H'
,p_column_label=>'Risk Owner'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431765908528677502)
,p_db_column_name=>'UPDATED_BY'
,p_display_order=>160
,p_column_identifier=>'P'
,p_column_label=>'Updated By'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109431765784901677501)
,p_db_column_name=>'UPDATED_DATE'
,p_display_order=>150
,p_column_identifier=>'O'
,p_column_label=>'Updated Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(109431822996930414072)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'350883'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'RISK_ID:KPI_ACTIVITY:PERIOD:COMPANY:DIRECTORATE:DIVISION:RISK_OWNER:INHERENT_LOSS_EVENT:RISK_CATEGORY:INHERENT_OVERALL:RESIDUAL_OVERALL:CREATED_DATE:CREATED_BY:UPDATED_DATE:UPDATED_BY'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13783295590016316805)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109419548284813269788)
,p_button_name=>'CREATE_1'
,p_static_id=>'create'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:18:&SESSION.::&DEBUG.:18::'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'' )',
'',
'OR APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''CONTRIBUTOR'' )'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'EXPRESSION'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13783313270960316831)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109431570138307965780)
,p_button_name=>'CREATE'
,p_static_id=>'create-2'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:25:&SESSION.::&DEBUG.:25::'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13783312960981316831)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109431570138307965780)
,p_button_name=>'Heatmap'
,p_static_id=>'heatmap'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--simple'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Heatmap'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:39:&SESSION.::&DEBUG.:::'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13831036226594921376)
,p_name=>'P98_COMPANY'
,p_item_sequence=>70
,p_prompt=>'<b> Company </b>'
,p_placeholder=>'-- Choose Company --'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select distinct company',
'from xtd_prtdv_deptlist',
'-- order by company asc'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'All Companies'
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
 p_id=>wwv_flow_imp.id(112778188834340499176)
,p_name=>'P98_DEPARTMENT'
,p_item_sequence=>90
,p_prompt=>'<b> Department </b>'
,p_placeholder=>'-- Choose Department --'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select distinct department',
'from xtd_prtdv_deptlist',
'where company IN NVL(:P98_COMPANY, COMPANY)',
'order by department asc'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'All Departments'
,p_lov_cascade_parent_items=>'P98_COMPANY'
,p_ajax_optimize_refresh=>'N'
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
 p_id=>wwv_flow_imp.id(112778189290507499180)
,p_name=>'P98_DEPARTMENT_1'
,p_item_sequence=>100
,p_prompt=>'<b> Department </b>'
,p_placeholder=>'-- Choose Department --'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select distinct department',
'from xtd_prtdv_deptlist',
'order by department asc'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'All Departments'
,p_cSize=>30
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''UNIT_HEAD'')'))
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
 p_id=>wwv_flow_imp.id(112778188245415499170)
,p_name=>'P98_DEPARTMENT_ITEM'
,p_item_sequence=>30
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(112778189464810499182)
,p_name=>'P98_DEPARTMENT_ITEM_1'
,p_item_sequence=>50
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13831909476207560783)
,p_name=>'P98_DIRECTORATE'
,p_item_sequence=>80
,p_prompt=>'<b> Directorate </b>'
,p_placeholder=>'-- Choose Directorate --'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select distinct directorate',
'from xtd_prtdv_deptlist',
'where company IN NVL(:P98_COMPANY, COMPANY)',
'-- order by company asc'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'All Companies'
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
 p_id=>wwv_flow_imp.id(114747828921251534349)
,p_name=>'P98_TITLE'
,p_item_sequence=>20
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13783326736621316848)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109431570138307965780)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13783327218796316849)
,p_event_id=>wwv_flow_imp.id(13783326736621316848)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109431570138307965780)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13783327658453316849)
,p_name=>'Filter Dept Data'
,p_static_id=>'filter-dept-data'
,p_event_sequence=>20
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13783328097342316849)
,p_event_id=>wwv_flow_imp.id(13783327658453316849)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_static_id=>'native-execute-plsql-code'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'language', 'PLSQL',
  'plsql_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'SELECT DEPARTMENT_ID',
    'INTO :l_user_department',
    'FROM XTD_USER_EMP',
    'WHERE ID = :APP_USER;')),
  'show_processing', 'N')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13783328532798316849)
,p_name=>'Refresh'
,p_static_id=>'refresh'
,p_event_sequence=>30
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109419548284813269788)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13783329001772316849)
,p_event_id=>wwv_flow_imp.id(13783328532798316849)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109419548284813269788)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13783329444623316850)
,p_name=>'Refresh'
,p_static_id=>'refresh-2'
,p_event_sequence=>40
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109431570138307965780)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13783329919717316850)
,p_event_id=>wwv_flow_imp.id(13783329444623316850)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109431570138307965780)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13783330307847316850)
,p_name=>'Set Value P98_DEPARTMENT_ITEM'
,p_static_id=>'set-value-p98-department-item'
,p_event_sequence=>50
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P98_DEPARTMENT'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13783330797501316850)
,p_event_id=>wwv_flow_imp.id(13783330307847316850)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-execute-plsql-code'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'language', 'PLSQL',
  'plsql_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'IF :P98_DEPARTMENT IS NOT NULL THEN',
    '    SELECT DEPARTMENT',
    '    INTO :P98_DEPARTMENT_ITEM',
    '    FROM XTD_PRTDV_DEPARTMENT',
    '    WHERE DEPARTMENT = :P98_DEPARTMENT;',
    'END IF;',
    '')),
  'show_processing', 'N')).to_clob
,p_wait_for_result=>'Y'
,p_build_option_id=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13783331353831316850)
,p_event_id=>wwv_flow_imp.id(13783330307847316850)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_processing', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13783333516854316851)
,p_name=>'Set Value P98_DEPARTMENT_ITEM_2'
,p_static_id=>'set-value-p98-department-item-2'
,p_event_sequence=>60
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P98_DIRECTORATE'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13783333984198316852)
,p_event_id=>wwv_flow_imp.id(13783333516854316851)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_processing', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13783331761400316851)
,p_name=>'Set Value P98_DEPARTMENT_ITEM_1'
,p_static_id=>'set-value-p98-department-item-3'
,p_event_sequence=>70
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P98_DEPARTMENT_1'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13783332199527316851)
,p_event_id=>wwv_flow_imp.id(13783331761400316851)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_processing', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13783332578305316851)
,p_name=>'Submit Page'
,p_static_id=>'submit-page'
,p_event_sequence=>80
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P98_COMPANY'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13783333127113316851)
,p_event_id=>wwv_flow_imp.id(13783332578305316851)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_processing', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13783326341777316848)
,p_process_sequence=>30
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Region Title (Dept)_Admin'
,p_static_id=>'set-region-title-dept-admin'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  v_department VARCHAR2(100);',
'BEGIN',
'  IF :P98_DEPARTMENT IS NOT NULL THEN',
'        SELECT DISTINCT DEPARTMENT || '' Department''',
'        INTO :P98_TITLE',
'        FROM XTD_PRTDV_DEPTLIST',
'        WHERE DEPARTMENT = :P98_DEPARTMENT',
'        -- AND DIVISION = (SELECT DIVISION FROM XTD_PRTDV_DEPTLIST WHERE DEPARTMENT = :P98_DEPARTMENT)',
'        -- AND DIRECTORATE = (SELECT DIRECTORATE FROM XTD_PRTDV_DIRECTORATE WHERE DEPARTMENT = :P98_DEPARTMENT)',
'        -- AND COMPANY = (SELECT COMPANY FROM XTD_PRTDV_COMPANY WHERE DEPARTMENT = :P98_DEPARTMENT)',
'        ;',
'    ELSE',
'        :P98_TITLE := ''All Departments''; ',
'    END IF;',
'',
'--   IF v_department IS NOT NULL THEN',
'--   APEX_UTIL.SET_SESSION_STATE(''P98_TITLE'', v_department);',
'--   ELSE',
'--   APEX_UTIL.SET_SESSION_STATE(''P98_TITLE'', ''All Departments'');',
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
,p_internal_uid=>57782479049683379
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13783325479456316847)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Value'
,p_static_id=>'set-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    IF :P98_DEPARTMENT IS NOT NULL THEN',
'        SELECT DEPARTMENT',
'        INTO :P98_DEPARTMENT_ITEM',
'        FROM XTD_PRTDV_DEPTLIST',
'        WHERE DEPARTMENT = :P98_DEPARTMENT;',
'    ELSE',
'        :P98_DEPARTMENT_ITEM := NULL; ',
'    END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>57781616728683378
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13783325935487316847)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Value_1'
,p_static_id=>'set-value-2'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    IF :P98_DEPARTMENT_1 IS NOT NULL THEN',
'        SELECT DEPARTMENT',
'        INTO :P98_DEPARTMENT_ITEM_1',
'        FROM XTD_PRTDV_DEPARTMENT',
'        WHERE DEPARTMENT = :P98_DEPARTMENT_1;',
'    ELSE',
'        :P98_DEPARTMENT_ITEM_1 := NULL; ',
'    END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>57782072759683378
);
wwv_flow_imp.component_end;
end;
/
