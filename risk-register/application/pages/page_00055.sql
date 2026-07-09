prompt --application/pages/page_00055
begin
--   Manifest
--     PAGE: 00055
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
 p_id=>55
,p_name=>'Risk Register (Unit Head)'
,p_alias=>'RISK-REGISTER-UNIT-HEAD'
,p_step_title=>'Risk Register (Unit Head)'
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
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/* ----------------------------------------------------------------------- */',
'',
'#download_button {',
'    display: flex;',
'    align-items: center;',
'    justify-content: center;',
'}',
'',
'#download_button .t-Icon {',
'    position: relative;',
'    animation: none;',
'    transition: transform 0.3s ease;',
'}',
'',
'#download_button:hover .t-Icon {',
'    animation: moveDown 0.8s ease-in-out infinite;',
'}',
'',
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
'',
'/* ----------------------------------------------------------------------- */',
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
'} */'))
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
 p_id=>wwv_flow_imp.id(214144316796545027586)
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
 p_id=>wwv_flow_imp.id(214156879166617269569)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357861984244419791)
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_menu_id=>wwv_flow_imp.id(109357746248383419721)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>wwv_flow_imp.id(109357924295601419830)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(14074146503265855634)
,p_plug_name=>'Buttons Container'
,p_static_id=>'buttons-container'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--noUI'
,p_plug_template=>wwv_flow_imp.id(109357785782160419748)
,p_plug_display_sequence=>100
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_plug_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- BACKUP Server-side Condition (PL/SQL Function Body):',
'',
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    SELECT STATUS',
'    INTO v_status',
'    FROM XTD_PRTDV_DEPT_KPI',
'    WHERE ID = :P51_RISK_ID;',
'',
'    IF ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => ''MANUEL.NICHOLAS@LIMAMAIL.NET'',',
'                    p_role_static_id  => ''CONTRIBUTOR'')',
'    THEN',
'        RETURN TRUE;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(219473095406843838074)
,p_plug_name=>'Heatmaps'
,p_static_id=>'heatmaps'
,p_region_template_options=>'#DEFAULT#:js-showMaximizeButton:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>80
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
'                    p_role_static_id  => ''UNIT_HEAD'')'))
,p_plug_display_when_cond2=>'PLSQL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(315085297461221627567)
,p_plug_name=>'<p style="text-align: center; margin-right: -75.33px">Inherent Risk Heatmap <br> <i> - &P55_TITLE. - </i></p>'
,p_static_id=>'p-style-text-align-center-margin-right-75-33px-inherent-risk-heatmap-br-i-p55-title-i-p'
,p_region_name=>'inherent_heatmap'
,p_parent_plug_id=>wwv_flow_imp.id(219473095406843838074)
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
'  apex_util.prepare_url(''f?p=''||:APP_ID||'':57:''||:APP_SESSION||''::::P57_DEPT_ID,P57_DEPT_VALUE:''||ovr.id||'',''||:P55_DEPARTMENT) AS heatmap_link,',
'  ovr.no_matrix,',
'  COUNT(dept.id) AS heatmap_value,',
'  ovr.overall',
'  FROM',
'  xtd_prtdv_overall ovr',
'  LEFT JOIN xtd_prtdv_dept_kpi dept ON ovr.id = dept.inherent_overall_id',
'  AND dept.risk_owner = NVL(:P55_DEPARTMENT, risk_owner)',
'  AND dept.division IN (SELECT division FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username)',
'  GROUP BY',
'  ovr.id,',
'  ovr.impact || '' - '' || ovr.likelihood,',
'  apex_string.get_initials(ovr.overall, 6), ',
'  apex_util.prepare_url(''f?p=''||:APP_ID||'':57:''||:APP_SESSION||''::::P57_DEPT_ID,P57_DEPT_VALUE:''||ovr.id||'',''||:P55_DEPARTMENT),',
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
'    -- l_heatmap_link := l_heatmap_data(i).heatmap_link || ''&P31_DEPT_ID='' || l_heatmap_data(i).id || ''&P31_DEPT_VALUE='' || :P55_DEPARTMENT;',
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
'                    p_role_static_id  => ''UNIT_HEAD'')'))
,p_plug_display_when_cond2=>'PLSQL'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(315087466717916315920)
,p_plug_name=>'<p style="text-align: center; margin-right: -75.33px;">Residual Risk Heatmap <br> <i> - &P55_TITLE. - </i> </p>'
,p_static_id=>'p-style-text-align-center-margin-right-75-33px-residual-risk-heatmap-br-i-p55-title-i-p'
,p_region_name=>'residual_heatmap'
,p_parent_plug_id=>wwv_flow_imp.id(219473095406843838074)
,p_region_template_options=>'#DEFAULT#:js-showMaximizeButton:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>70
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
'      apex_util.prepare_url(''f?p=''||:APP_ID||'':58:''||:APP_SESSION||''::::P58_DEPT_ID,P58_DEPT_VALUE:''||ovr.id||'',''||:P55_DEPARTMENT) AS heatmap_link,',
'      ovr.no_matrix,',
'      COUNT(dept.id) AS heatmap_value,',
'      ovr.overall',
'    FROM',
'      xtd_prtdv_overall ovr',
'      LEFT JOIN xtd_prtdv_dept_kpi dept ON ovr.id = dept.residual_overall_id',
'      AND dept.risk_owner = NVL(:P55_DEPARTMENT, risk_owner)',
'      AND dept.division IN (SELECT division FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username)',
'    GROUP BY',
'      ovr.id,',
'      ovr.impact || '' - '' || ovr.likelihood,',
'      apex_string.get_initials(ovr.overall, 6),',
'      apex_util.prepare_url(''f?p=''||:APP_ID||'':58:''||:APP_SESSION||''::::P58_DEPT_ID,P58_DEPT_VALUE:''||ovr.id||'',''||:P55_DEPARTMENT),',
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
'                    p_role_static_id  => ''UNIT_HEAD'')'))
,p_plug_display_when_cond2=>'PLSQL'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(214144851507244573569)
,p_plug_name=>'Risk Register Supervisor'
,p_static_id=>'risk-register-supervisor'
,p_plug_display_sequence=>110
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
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''SUPERVISOR'' )',
'AND',
'NOT APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'' )',
'AND',
'NOT APEX_ACL.HAS_USER_ROLE (',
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
,p_prn_page_header=>'Risk Register Supervisor'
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
 p_id=>wwv_flow_imp.id(214144851605131573570)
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
,p_internal_uid=>200410437383272589401
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214144851934557573573)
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
 p_id=>wwv_flow_imp.id(214144852625406573580)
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
 p_id=>wwv_flow_imp.id(214144852522358573579)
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
 p_id=>wwv_flow_imp.id(214144855607790573610)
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
 p_id=>wwv_flow_imp.id(214144852129624573575)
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
 p_id=>wwv_flow_imp.id(214152874775643479700)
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
 p_id=>wwv_flow_imp.id(214152875070702479703)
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
 p_id=>wwv_flow_imp.id(214157493278156432271)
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
 p_id=>wwv_flow_imp.id(214144851689584573571)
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
 p_id=>wwv_flow_imp.id(214152874555602479698)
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
 p_id=>wwv_flow_imp.id(214152874827243479701)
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
 p_id=>wwv_flow_imp.id(214152280197799636295)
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
 p_id=>wwv_flow_imp.id(214147981923245445072)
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
 p_id=>wwv_flow_imp.id(214147981860307445071)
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
 p_id=>wwv_flow_imp.id(214144852072759573574)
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
 p_id=>wwv_flow_imp.id(214152874624348479699)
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
 p_id=>wwv_flow_imp.id(214152874922386479702)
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
 p_id=>wwv_flow_imp.id(214146654939349401372)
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
 p_id=>wwv_flow_imp.id(214144852323247573577)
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
 p_id=>wwv_flow_imp.id(214144851863193573572)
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
 p_id=>wwv_flow_imp.id(214144852259699573576)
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
 p_id=>wwv_flow_imp.id(217503452546068802874)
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
 p_id=>wwv_flow_imp.id(217503452681983802875)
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
 p_id=>wwv_flow_imp.id(214144852855945573582)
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
 p_id=>wwv_flow_imp.id(214144852685023573581)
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
 p_id=>wwv_flow_imp.id(214144878183595762399)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'228403'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'STATUS:RISK_ID:KPI_ACTIVITY:COMPANY:PERIOD:DIRECTORATE:DIVISION:RISK_OWNER:INHERENT_LOSS_EVENT:RISK_CATEGORY:INHERENT_OVERALL:RESIDUAL_OVERALL:EXPECTED_RISK_OVERALL:CREATED_DATE:CREATED_BY:UPDATED_DATE:UPDATED_BY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(214157067461601981266)
,p_plug_name=>'Risk Register Unit Head'
,p_static_id=>'risk-register-unit-head'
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
'       case',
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
'       CASE ',
'        WHEN STATUS = ''OPEN'' THEN ''#A9A9A9'' ',
'        WHEN STATUS = ''ON PROGRESS'' THEN ''#4CBB17''',
'        WHEN STATUS = ''SUBMITTED FOR REVIEW'' THEN ''#FFFF00''',
'        WHEN STATUS = ''ON REVIEW'' THEN ''#FFFF00''',
'        WHEN STATUS = ''SUBMITTED FOR APPROVAL'' THEN ''#4CBB17''',
'        WHEN STATUS = ''APPROVED'' THEN ''#7CFC00''',
'        WHEN STATUS = ''NEED REVISION'' THEN ''#FFAA1D''',
'        WHEN STATUS = ''ON REVISION'' THEN ''#FFCC99''',
'        WHEN STATUS = ''SUBMITTED FOR REVIEW (REVISION)'' THEN ''#FFFF00''',
'       END AS STATUS_bg_color,',
'       CASE ',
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
'       CASE ',
'        WHEN STATUS = ''OPEN'' THEN '''' ',
'        WHEN STATUS = ''ON PROGRESS'' THEN ''''',
'        WHEN STATUS = ''SUBMITTED FOR REVIEW'' THEN ''''',
'        WHEN STATUS = ''ON REVIEW'' THEN ''''',
'        WHEN STATUS = ''SUBMITTED FOR APPROVAL'' THEN ''''',
'        WHEN STATUS = ''APPROVED'' THEN ''''',
'        WHEN STATUS = ''NEED REVISION'' THEN ''''',
'        WHEN STATUS = ''ON REVISION'' THEN ''''',
'        WHEN STATUS = ''SUBMITTED FOR REVIEW (REVISION)'' THEN ''#FFFF00''',
'       END AS DETAILS',
'FROM XTD_PRTDV_DEPT_KPI ',
'-- LEFT JOIN xtd_prtdv_company c ON d.company = c.id',
'-- LEFT JOIN xtd_prtdv_directorate p ON d.directorate = p.id',
'-- LEFT JOIN xtd_prtdv_division a ON d.division = a.id',
'-- LEFT JOIN xtd_prtdv_department b ON d.risk_owner = b.id',
'WHERE ',
'    division = (SELECT division FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username)',
'AND ',
'    (:P55_DEPARTMENT IS NULL OR RISK_OWNER IN :P55_DEPARTMENT)',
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
,p_prn_page_header=>'Risk Register Unit Head'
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
 p_id=>wwv_flow_imp.id(214157067480408981267)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_allow_report_saving=>'N'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_show_reset=>'N'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>200422653258549997098
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214157067995838981272)
,p_db_column_name=>'COMPANY'
,p_display_order=>70
,p_column_identifier=>'E'
,p_column_label=>'Company'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214157068959221981281)
,p_db_column_name=>'CREATED_BY'
,p_display_order=>170
,p_column_identifier=>'N'
,p_column_label=>'Created By'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214157068795815981280)
,p_db_column_name=>'CREATED_DATE'
,p_display_order=>160
,p_column_identifier=>'M'
,p_column_label=>'Created Date'
,p_column_type=>'DATE'
,p_format_mask=>'DD/MM/YYYY'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(114690052062926850999)
,p_db_column_name=>'DETAILS'
,p_display_order=>20
,p_column_identifier=>'X'
,p_column_label=>'Details'
,p_column_link=>'f?p=&APP_ID.:56:&SESSION.::&DEBUG.::P56_RISK_ID:#ID#'
,p_column_linktext=>'<span aria-hidden="true" class="fa fa-file-search" alt="Details"></span>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214157068078026981273)
,p_db_column_name=>'DIRECTORATE'
,p_display_order=>80
,p_column_identifier=>'F'
,p_column_label=>'Directorate'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214157068261196981274)
,p_db_column_name=>'DIVISION'
,p_display_order=>90
,p_column_identifier=>'G'
,p_column_label=>'Division'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214157069441441981286)
,p_db_column_name=>'EXPECTED_RISK_BG_COLOR'
,p_display_order=>220
,p_column_identifier=>'S'
,p_column_label=>'Expected Risk Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214157069774809981289)
,p_db_column_name=>'EXPECTED_RISK_COLOR'
,p_display_order=>250
,p_column_identifier=>'V'
,p_column_label=>'Expected Risk Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214157493212476432270)
,p_db_column_name=>'EXPECTED_RISK_OVERALL'
,p_display_order=>150
,p_column_identifier=>'W'
,p_column_label=>'Expected Risk Overall'
,p_column_html_expression=>'<div style="background-color: #EXPECTED_RISK_BG_COLOR#; text-align: center; color: #EXPECTED_RISK_COLOR#;">#EXPECTED_RISK_OVERALL#</div>'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214157067652818981268)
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
 p_id=>wwv_flow_imp.id(214157069232226981284)
,p_db_column_name=>'INHERENT_BG_COLOR'
,p_display_order=>200
,p_column_identifier=>'Q'
,p_column_label=>'Inherent Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214157069488835981287)
,p_db_column_name=>'INHERENT_COLOR'
,p_display_order=>230
,p_column_identifier=>'T'
,p_column_label=>'Inherent Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214157068448250981276)
,p_db_column_name=>'INHERENT_LOSS_EVENT'
,p_display_order=>110
,p_column_identifier=>'I'
,p_column_label=>'Risk/Loss Event/Issue'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214157068611142981278)
,p_db_column_name=>'INHERENT_OVERALL'
,p_display_order=>130
,p_column_identifier=>'K'
,p_column_label=>'Inherent Overall'
,p_column_html_expression=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!-- <div class="#CSS_COLOR#">#INHERENT_OVERALL#</div> -->',
'',
'<div style="background-color:#INHERENT_BG_COLOR#; text-align: center; color: #INHERENT_COLOR#;">#INHERENT_OVERALL#</div>',
''))
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214157067832538981270)
,p_db_column_name=>'KPI_ACTIVITY'
,p_display_order=>50
,p_column_identifier=>'C'
,p_column_label=>'Activity'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214157067921635981271)
,p_db_column_name=>'PERIOD'
,p_display_order=>60
,p_column_identifier=>'D'
,p_column_label=>'Periode'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214157069326238981285)
,p_db_column_name=>'RESIDUAL_BG_COLOR'
,p_display_order=>210
,p_column_identifier=>'R'
,p_column_label=>'Residual Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214157069591950981288)
,p_db_column_name=>'RESIDUAL_COLOR'
,p_display_order=>240
,p_column_identifier=>'U'
,p_column_label=>'Residual Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214157068706544981279)
,p_db_column_name=>'RESIDUAL_OVERALL'
,p_display_order=>140
,p_column_identifier=>'L'
,p_column_label=>'Residual Overall'
,p_column_html_expression=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!-- <div class="#CSS_COLOR#">#RESIDUAL_OVERALL#</div> -->',
'',
'<div style="background-color: #RESIDUAL_BG_COLOR#; text-align: center; color: #RESIDUAL_COLOR#;">#RESIDUAL_OVERALL#</div>'))
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214157068542743981277)
,p_db_column_name=>'RISK_CATEGORY'
,p_display_order=>120
,p_column_identifier=>'J'
,p_column_label=>'Risk Category'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214157067735384981269)
,p_db_column_name=>'RISK_ID'
,p_display_order=>40
,p_column_identifier=>'B'
,p_column_label=>'Risk ID'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214157068307056981275)
,p_db_column_name=>'RISK_OWNER'
,p_display_order=>100
,p_column_identifier=>'H'
,p_column_label=>'Risk Owner'
,p_column_html_expression=>'<div style="font-weight: bold;">#RISK_OWNER#</div>'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(114690052230918851001)
,p_db_column_name=>'STATUS'
,p_display_order=>30
,p_column_identifier=>'Z'
,p_column_label=>'Status'
,p_column_html_expression=>'<div style="background-color:#STATUS_BG_COLOR#; color: #STATUS_TEXT_COLOR#; text-align: center; min-width: fit-content; font-weight: bold;">#STATUS#</div>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(114690052168753851000)
,p_db_column_name=>'STATUS_BG_COLOR'
,p_display_order=>270
,p_column_identifier=>'Y'
,p_column_label=>'Status Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735334017731033996)
,p_db_column_name=>'STATUS_TEXT_COLOR'
,p_display_order=>280
,p_column_identifier=>'AA'
,p_column_label=>'Status Text Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214157069130959981283)
,p_db_column_name=>'UPDATED_BY'
,p_display_order=>190
,p_column_identifier=>'P'
,p_column_label=>'Updated By'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214157069007332981282)
,p_db_column_name=>'UPDATED_DATE'
,p_display_order=>180
,p_column_identifier=>'O'
,p_column_label=>'Updated Date'
,p_column_type=>'DATE'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(214157126219361717853)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'350883'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_display_rows=>10
,p_report_columns=>'DETAILS:STATUS:RISK_ID:KPI_ACTIVITY:PERIOD:COMPANY:DIRECTORATE:DIVISION:RISK_OWNER:INHERENT_LOSS_EVENT:RISK_CATEGORY:INHERENT_OVERALL:RESIDUAL_OVERALL:EXPECTED_RISK_OVERALL:CREATED_DATE:CREATED_BY:UPDATED_DATE:UPDATED_BY'
,p_sort_column_1=>'UPDATED_DATE'
,p_sort_direction_1=>'DESC'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(118517470734777971294)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(214144851507244573569)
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
 p_id=>wwv_flow_imp.id(13813061596212105026)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(14074146503265855634)
,p_button_name=>'DOWNLOAD'
,p_static_id=>'download'
,p_button_static_id=>'download_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Download .xlsx'
,p_button_position=>'NEXT'
,p_icon_css_classes=>'fa-download'
,p_button_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- BACKUP Server-side Condition (PL/SQL Function Body):',
'',
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    SELECT STATUS',
'    INTO v_status',
'    FROM XTD_PRTDV_DEPT_KPI',
'    WHERE ID = :P51_RISK_ID;',
'',
'    IF ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => ''MANUEL.NICHOLAS@LIMAMAIL.NET'',',
'                    p_role_static_id  => ''CONTRIBUTOR'')',
'    THEN',
'        RETURN TRUE;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(13813063478979122809)
,p_branch_name=>'Download Risk Register'
,p_branch_action=>'f?p=&APP_ID.:99:&SESSION.:IR[risk_register_all]_XLSX_N:&DEBUG.::P99_RISK_OWNER,P99_PERIOD:&P55_DEPARTMENT.,&P55_PERIOD.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(13813061596212105026)
,p_branch_sequence=>20
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(217503485012118802956)
,p_name=>'P55_DEPARTMENT'
,p_item_sequence=>90
,p_prompt=>'<b> Department </b>'
,p_placeholder=>'-- Choose department --'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select distinct department',
'from xtd_prtdv_deptlist',
'WHERE ',
'    division = (SELECT division FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username)',
'order by department asc '))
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
 p_id=>wwv_flow_imp.id(217503485186421802958)
,p_name=>'P55_DEPARTMENT_ITEM'
,p_item_sequence=>50
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13812899134363147577)
,p_name=>'P55_PERIOD'
,p_item_sequence=>70
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13812899061554147576)
,p_name=>'P55_RISK_OWNER'
,p_item_sequence=>60
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(219473124642862838125)
,p_name=>'P55_TITLE'
,p_item_sequence=>20
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(13813062224223107741)
,p_validation_name=>'Department can not be null'
,p_static_id=>'department-can-not-be-null'
,p_validation_sequence=>10
,p_validation=>'P55_DEPARTMENT'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Department tidak boleh kosong untuk dapat men-download list Risk Register.'
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(13813061596212105026)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(118517495470903971326)
,p_name=>'Filter Dept Data'
,p_static_id=>'filter-dept-data'
,p_event_sequence=>20
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(118517496018492971326)
,p_event_id=>wwv_flow_imp.id(118517495470903971326)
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
 p_id=>wwv_flow_imp.id(118517496344519971326)
,p_name=>'Refresh'
,p_static_id=>'refresh'
,p_event_sequence=>30
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(214144851507244573569)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(118517496829873971327)
,p_event_id=>wwv_flow_imp.id(118517496344519971326)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(214144851507244573569)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(118517492299086971324)
,p_name=>'Set Value P55_DEPARTMENT_ITEM'
,p_static_id=>'set-value-p55-department-item'
,p_event_sequence=>50
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P55_DEPARTMENT'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(118517492745435971324)
,p_event_id=>wwv_flow_imp.id(118517492299086971324)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-execute-plsql-code'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'language', 'PLSQL',
  'plsql_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'IF :P55_DEPARTMENT IS NOT NULL THEN',
    '    SELECT DEPARTMENT',
    '    INTO :P55_DEPARTMENT_ITEM',
    '    FROM XTD_PRTDV_DEPARTMENT',
    '    WHERE DEPARTMENT = :P55_DEPARTMENT;',
    'END IF;',
    '')),
  'show_processing', 'N')).to_clob
,p_wait_for_result=>'Y'
,p_build_option_id=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(118517493243146971325)
,p_event_id=>wwv_flow_imp.id(118517492299086971324)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_processing', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(118517493714267971325)
,p_name=>'Set Value P55_DEPARTMENT_ITEM_1'
,p_static_id=>'set-value-p55-department-item-2'
,p_event_sequence=>60
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P55_DEPARTMENT'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(118517494130635971325)
,p_event_id=>wwv_flow_imp.id(118517493714267971325)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_processing', 'N')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(118517491910207971323)
,p_process_sequence=>30
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Region Title (Div)'
,p_static_id=>'set-region-title-div'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  v_department VARCHAR2(100);',
'BEGIN',
'  IF :P55_DEPARTMENT IS NOT NULL THEN',
'        SELECT DISTINCT DEPARTMENT || '' Department''',
'        INTO :P55_TITLE',
'        FROM XTD_PRTDV_DEPARTMENT',
'        WHERE DEPARTMENT = :P55_DEPARTMENT;',
'    ELSE',
'        SELECT DISTINCT division || '' Division'' INTO :P55_TITLE FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username; ',
'    END IF;',
'',
'--   IF v_department IS NOT NULL THEN',
'--   APEX_UTIL.SET_SESSION_STATE(''P55_TITLE'', v_department);',
'--   ELSE',
'--   APEX_UTIL.SET_SESSION_STATE(''P55_TITLE'', ''All Departments'');',
'--   END IF;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_process_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''UNIT_HEAD'')'))
,p_process_when_type=>'EXPRESSION'
,p_process_when2=>'PLSQL'
,p_internal_uid=>104783077688348987154
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(118517491105606971323)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Value'
,p_static_id=>'set-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    IF :P55_DEPARTMENT IS NOT NULL THEN',
'        SELECT DISTINCT DEPARTMENT',
'        INTO :P55_DEPARTMENT_ITEM',
'        FROM XTD_PRTDV_DEPTLIST',
'        WHERE DEPARTMENT = :P55_DEPARTMENT;',
'    ELSE',
'        :P55_DEPARTMENT_ITEM := NULL; ',
'    END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>104783076883747987154
);
wwv_flow_imp.component_end;
end;
/
