prompt --application/pages/page_00100
begin
--   Manifest
--     PAGE: 00100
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
 p_id=>100
,p_name=>'Upload Risk Library'
,p_alias=>'UPLOAD-RISK-LIBRARY'
,p_page_mode=>'MODAL'
,p_step_title=>'Upload Risk Library'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#upload_risk_library_title {',
'    position: relative;',
'    color: #1a1a1a;',
'    font-weight: 700;',
'    font-size: 2em;',
'    letter-spacing: -0.02em;',
'    margin: 0 0 16px 0;',
'    padding: 20px 24px;',
'    background: linear-gradient(135deg, ',
'        rgba(255, 255, 255, 0.95) 0%,',
'        rgba(248, 250, 252, 0.9) 100%);',
'    backdrop-filter: blur(25px) saturate(180%);',
'    border-radius: 20px;',
'    border: 1px solid rgba(255, 255, 255, 0.8);',
'    box-shadow: ',
'        0 8px 32px rgba(0, 0, 0, 0.08),',
'        0 2px 8px rgba(0, 0, 0, 0.04),',
'        inset 0 1px 0 rgba(255, 255, 255, 0.9),',
'        inset 0 0 0 1px rgba(255, 255, 255, 0.7);',
'    text-align: center;',
'    overflow: hidden;',
'    transition: all 0.4s cubic-bezier(0.25, 0.46, 0.45, 0.94);',
'    transform: translateY(0);',
'}',
'',
'#upload_risk_library_title::before {',
'    content: '''';',
'    position: absolute;',
'    top: 0;',
'    left: 0;',
'    right: 0;',
'    bottom: 0;',
'    background: ',
'        radial-gradient(circle at 20% 30%, rgba(145, 94, 255, 0.1) 0%, transparent 50%),',
'        radial-gradient(circle at 80% 70%, rgba(0, 219, 222, 0.1) 0%, transparent 50%),',
'        radial-gradient(circle at 50% 50%, rgba(255, 255, 255, 0.2) 0%, transparent 60%);',
'    pointer-events: none;',
'    border-radius: 20px;',
'    z-index: 1;',
'    opacity: 0.7;',
'    animation: liquidTitleFloat 6s ease-in-out infinite;',
'}',
'',
'@keyframes liquidTitleFloat {',
'    0%, 100% { transform: translate(0, 0) scale(1); }',
'    33% { transform: translate(-3px, 2px) scale(1.02); }',
'    66% { transform: translate(2px, -1px) scale(0.98); }',
'}',
'',
'#upload_risk_library_title::after {',
'    content: '''';',
'    position: absolute;',
'    top: -2px;',
'    left: -2px;',
'    right: -2px;',
'    bottom: -2px;',
'    background: linear-gradient(45deg, ',
'        rgba(145, 94, 255, 0) 0%,',
'        rgba(145, 94, 255, 0.3) 25%,',
'        rgba(0, 219, 222, 0.3) 75%,',
'        rgba(0, 219, 222, 0) 100%);',
'    border-radius: 22px;',
'    z-index: -1;',
'    opacity: 0;',
'    transition: opacity 0.6s ease;',
'    animation: liquidBorderFlow 4s ease-in-out infinite;',
'}',
'',
'@keyframes liquidBorderFlow {',
'    0%, 100% { background-position: 0% 50%; }',
'    50% { background-position: 100% 50%; }',
'}',
'',
'#upload_risk_library_title:hover {',
'    transform: translateY(-2px);',
'    box-shadow: ',
'        0 12px 36px rgba(0, 0, 0, 0.1),',
'        0 3px 10px rgba(0, 0, 0, 0.05),',
'        inset 0 1px 0 rgba(255, 255, 255, 0.95),',
'        inset 0 0 0 1px rgba(255, 255, 255, 0.8);',
'    background: linear-gradient(135deg, ',
'        rgba(255, 255, 255, 0.97) 0%,',
'        rgba(250, 252, 255, 0.92) 100%);',
'}',
'',
'#upload_risk_library_title:hover::after {',
'    opacity: 0.6;',
'}',
'',
'#upload_risk_library_title span {',
'    position: relative;',
'    z-index: 2;',
'    background: linear-gradient(135deg, #1a1a1a 0%, #2d3748 100%);',
'    -webkit-background-clip: text;',
'    -webkit-text-fill-color: transparent;',
'    background-clip: text;',
'    text-shadow: 0 2px 4px rgba(255, 255, 255, 0.5);',
'    display: inline-block;',
'    transition: all 0.4s ease;',
'}',
'',
'#upload_risk_library_title:hover span {',
'    background: linear-gradient(135deg, #1a1a1a 0%, #374151 100%);',
'    -webkit-background-clip: text;',
'    -webkit-text-fill-color: transparent;',
'    background-clip: text;',
'    transform: scale(1.02);',
'}',
'',
'#upload_risk_library_title {',
'    border-left: 4px solid rgba(145, 94, 255, 0.4);',
'}',
'',
'#upload_risk_library_title::before {',
'    background: ',
'        radial-gradient(circle at 10% 20%, rgba(145, 94, 255, 0.12) 0%, transparent 50%),',
'        radial-gradient(circle at 90% 80%, rgba(0, 219, 222, 0.06) 0%, transparent 50%);',
'}',
'',
'@media (max-width: 768px) {',
'    #upload_risk_library_title{',
'        font-size: 1.6em;',
'        padding: 16px 20px;',
'        margin: 0 0 12px 0;',
'    }',
'    ',
'    .ui-dialog.ui-corner-all.ui-widget.ui-widget-content.ui-front.ui-dialog--apex.t-Dialog-page--standard {',
'        width: 95% !important;',
'        left: 2.5% !important;',
'        border-radius: 20px !important;',
'    }',
'}',
'',
'@media (prefers-reduced-motion: reduce) {',
'    #upload_risk_library_title,',
'    .ui-dialog.ui-corner-all.ui-widget.ui-widget-content.ui-front.ui-dialog--apex.t-Dialog-page--standard {',
'        animation: none;',
'        transition: none;',
'    }',
'    ',
'    #upload_risk_library_title::before,',
'    #upload_risk_library_title::after {',
'        animation: none;',
'    }',
'}',
'',
'/* -------------------------------------------------------------------------------------------- */',
'',
'.a-FileDrop.a-FileDrop--dropzone {',
'    background: rgba(255, 255, 255, 0.8) !important;',
'    backdrop-filter: blur(20px) !important;',
'    border: 2px dashed rgba(145, 94, 255, 0.3) !important;',
'    border-radius: 20px !important;',
'    transition: all 0.4s cubic-bezier(0.25, 0.46, 0.45, 0.94);',
'    position: relative;',
'    overflow: hidden;',
'}',
'',
'.a-FileDrop.a-FileDrop--dropzone::before {',
'    content: '''';',
'    position: absolute;',
'    top: 0;',
'    left: 0;',
'    right: 0;',
'    bottom: 0;',
'    background: ',
'        radial-gradient(circle at 30% 30%, rgba(145, 94, 255, 0.1) 0%, transparent 50%),',
'        radial-gradient(circle at 70% 70%, rgba(0, 219, 222, 0.1) 0%, transparent 50%);',
'    opacity: 0;',
'    transition: opacity 0.3s ease;',
'    border-radius: 18px;',
'}',
'',
'.a-FileDrop.a-FileDrop--dropzone:hover::before {',
'    opacity: 1;',
'}',
'',
'.a-FileDrop.a-FileDrop--dropzone:hover {',
'    background: rgba(255, 255, 255, 0.95) !important;',
'    border-color: rgba(145, 94, 255, 0.6) !important;',
'    transform: translateY(-2px);',
'    box-shadow: 0 12px 40px rgba(145, 94, 255, 0.15);',
'}',
'',
'.a-FileDrop-heading {',
'    color: #1a1a1a !important;',
'    font-weight: 600 !important;',
'    font-size: 1.2em !important;',
'}',
'',
'.a-FileDrop-description {',
'    color: #666 !important;',
'    font-size: 0.95em !important;',
'}',
'',
'.a-FileDrop-action-choose.a-Button.a-Button--hot {',
'    background: linear-gradient(135deg, #915EFF, #00dbde) !important;',
'    border: none !important;',
'    border-radius: 16px !important;',
'    color: white !important;',
'    font-weight: 600 !important;',
'    padding: 12px 24px !important;',
'    transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1) !important;',
'    position: relative;',
'    overflow: hidden;',
'}',
'',
'.a-FileDrop-action-choose.a-Button.a-Button--hot::before {',
'    content: '''';',
'    position: absolute;',
'    top: 0;',
'    left: -100%;',
'    width: 100%;',
'    height: 100%;',
'    background: linear-gradient(90deg, ',
'        transparent, ',
'        rgba(255, 255, 255, 0.3), ',
'        transparent);',
'    transition: left 0.6s ease;',
'}',
'',
'.a-FileDrop-action-choose.a-Button.a-Button--hot:hover::before {',
'    left: 100%;',
'}',
'',
'.a-FileDrop-action-choose.a-Button.a-Button--hot:hover {',
'    transform: translateY(-2px) scale(1.05);',
'    box-shadow: ',
'        0 8px 25px rgba(145, 94, 255, 0.4),',
'        0 4px 15px rgba(0, 219, 222, 0.3);',
'    background: linear-gradient(135deg, #9d6eff, #00e6eb) !important;',
'}',
'',
'.a-FileDrop-progressbar {',
'    background: linear-gradient(90deg, #915EFF, #00dbde) !important;',
'    border-radius: 10px !important;',
'    height: 4px !important;',
'    position: relative;',
'    overflow: hidden;',
'}',
'',
'.a-FileDrop-progressbar::after {',
'    content: '''';',
'    position: absolute;',
'    top: 0;',
'    left: -100%;',
'    width: 100%;',
'    height: 100%;',
'    background: linear-gradient(90deg, ',
'        transparent, ',
'        rgba(255, 255, 255, 0.6), ',
'        transparent);',
'    animation: progressShimmer 2s ease-in-out infinite;',
'}',
'',
'@keyframes progressShimmer {',
'    0% {',
'        left: -100%;',
'    }',
'    100% {',
'        left: 100%;',
'    }',
'}',
'',
'/* -------------------------------------------------------------------------------------------- */',
'',
'#buttons_container .t-ButtonRegion {',
'    background: transparent;',
'    border: none;',
'    padding: 0;',
'    gap: 12px;',
'}',
'',
'#buttons_container .t-Button {',
'    border-radius: 16px;',
'    border: 1px solid rgba(0, 0, 0, 0.08);',
'    background: rgba(255, 255, 255, 0.8);',
'    backdrop-filter: blur(10px);',
'    color: #1a1a1a;',
'    transition: all 0.3s ease;',
'    font-weight: 500;',
'    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.03);',
'    padding: 12px 20px;',
'}',
'',
'#buttons_container .t-Button:hover {',
'    background: rgba(255, 255, 255, 0.95);',
'    border-color: rgba(145, 94, 255, 0.3);',
'    transform: translateY(-1px);',
'    box-shadow: 0 4px 16px rgba(0, 0, 0, 0.06);',
'}',
'',
'#buttons_container .t-Button--hot {',
'    background: linear-gradient(135deg, #915EFF, #00dbde);',
'    border: none;',
'    color: white;',
'    box-shadow: 0 4px 16px rgba(145, 94, 255, 0.25);',
'    font-weight: 600;',
'}',
'',
'#buttons_container .t-Button--hot:hover {',
'    background: linear-gradient(135deg, #9d6eff, #00e6eb);',
'    box-shadow: 0 6px 20px rgba(145, 94, 255, 0.35);',
'    transform: translateY(-2px);',
'}',
'',
'/* -------------------------------------------------------------------------------------------- */',
'',
'.t-Button {',
'    background: #e9e9e9 !important;',
'    border-radius: 16px !important;',
'    font-weight: 600 !important;',
'    padding: 14px 28px !important;',
'    transition: all 0.3s ease !important;',
'}',
'',
'.t-Button:hover {',
'    transform: translateY(-2px);',
'}',
'',
'/* -------------------------------------------------------------------------------------------- */',
'',
'.t-Button.t-Button--hot {',
'    background: linear-gradient(135deg, #915EFF, #00dbde) !important;',
'    border: none !important;',
'    border-radius: 16px !important;',
'    color: white !important;',
'    font-weight: 600 !important;',
'    padding: 14px 28px !important;',
'    transition: all 0.3s ease !important;',
'}',
'',
'.t-Button.t-Button--hot:hover {',
'    transform: translateY(-2px);',
'    background: linear-gradient(135deg, #9d6eff, #00e6eb) !important;',
'}',
'',
'/* -------------------------------------------------------------------------------------------- */',
'',
'#upload_button:hover .t-Icon {',
'    animation: checkAnimation 0.5s ease-in-out;',
'}',
'',
'@keyframes checkAnimation {',
'    0% { transform: scale(1); }',
'    30% { transform: scale(1.1) rotate(10deg); }',
'    60% { transform: scale(1) rotate(-5deg); }',
'    100% { transform: scale(1) rotate(0); }',
'}',
'',
'/* ----------------------------------------------------------------------- */',
'',
'#reset_button {',
'    display: flex;',
'    align-items: center;',
'    justify-content: center;',
'}',
'',
'#reset_button .t-Icon {',
'    animation: none;',
'    transition: transform 0.3s ease;',
'}',
'',
'#reset_button:hover .t-Icon {',
'    animation: rotate 0.8s linear infinite;',
'}',
'',
'@keyframes rotate {',
'    0% {',
'        transform: rotate(0deg);',
'    }',
'    100% {',
'        transform: rotate(-360deg);',
'    }',
'}',
'',
'/* ----------------------------------------------------------------------- */'))
,p_step_template=>wwv_flow_imp.id(109357767591938419737)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13812899778723147584)
,p_plug_name=>'Buttons Container'
,p_static_id=>'buttons-container'
,p_region_name=>'buttons_container'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--noBorder'
,p_plug_template=>wwv_flow_imp.id(109357785782160419748)
,p_plug_display_sequence=>70
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13812900042154147586)
,p_plug_name=>'Upload Risk Library'
,p_static_id=>'upload-risk-library'
,p_region_name=>'upload_risk_library'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>80
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13812900233093147588)
,p_plug_name=>'Upload Risk Library Title'
,p_static_id=>'upload-risk-library-title'
,p_region_name=>'upload_risk_library_title'
,p_region_template_options=>'#DEFAULT#:t-Region--hideHeader:t-Region--scrollBody:margin-top-lg'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>60
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>'Upload Risk Library'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13812901446232147600)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(13812899778723147584)
,p_button_name=>'DOWNNLOAD_TEMPLATE'
,p_static_id=>'downnload-template'
,p_button_static_id=>'download_template_button_dept_dnn'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--padBottom'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Downnload Template'
,p_button_position=>'PREVIOUS'
,p_button_redirect_url=>'#APP_FILES#Risk Library Template.xlsx'
,p_button_condition=>':P100_FILE IS NULL'
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'EXPRESSION'
,p_icon_css_classes=>'fa-layout-nav-left-header-header'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13812900499451147591)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(13812899778723147584)
,p_button_name=>'RESET'
,p_static_id=>'reset'
,p_button_static_id=>'reset_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--iconLeft:t-Button--padRight'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_image_alt=>'Reset'
,p_button_position=>'CREATE'
,p_button_execute_validations=>'N'
,p_icon_css_classes=>'fa-undo'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13812899903002147585)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(13812899778723147584)
,p_button_name=>'UPLOAD'
,p_static_id=>'upload'
,p_button_static_id=>'upload_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Upload!'
,p_button_position=>'CREATE'
,p_confirm_message=>'Apakah Anda yakin ingin <b>mengunggah</b> file ini untuk diproses selanjutnya?'
,p_icon_css_classes=>'fa-check-circle-o'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(13812900840957147594)
,p_branch_name=>'Go Back to Page Page 16'
,p_branch_action=>'f?p=&APP_ID.:16:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_branch_condition=>'P100_STATUS'
,p_branch_condition_text=>'SUCCESS'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13812900086660147587)
,p_name=>'P100_FILE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(13812900042154147586)
,p_prompt=>'Upload a File'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_FILE'
,p_grid_label_column_span=>0
,p_field_template=>wwv_flow_imp.id(109357919985797419827)
,p_item_icon_css_classes=>'fa-file-excel-o'
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--stretchInputs'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'allow_copy_paste', 'N',
  'allow_multiple_files', 'N',
  'display_as', 'DROPZONE_BLOCK',
  'dropzone_description', 'Supported formats XLSX',
  'dropzone_title', 'Drag or Drop to Upload Files',
  'max_file_size', '5100',
  'purge_file_at', 'SESSION',
  'storage_type', 'APEX_APPLICATION_TEMP_FILES')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13812900272647147589)
,p_name=>'P100_LOADED_ROW_COUNT'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(13812900042154147586)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13812899675018147583)
,p_name=>'P100_PERIOD'
,p_item_sequence=>50
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13812900367705147590)
,p_name=>'P100_STATUS'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(13812900042154147586)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13812900631431147592)
,p_name=>'Clear Cache (Page Load)'
,p_static_id=>'clear-cache-page-load'
,p_event_sequence=>10
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13812900757103147593)
,p_event_id=>wwv_flow_imp.id(13812900631431147592)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_static_id=>'native-clear'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P100_FILE'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13812901040991147596)
,p_name=>'Set Null'
,p_static_id=>'set-null'
,p_event_sequence=>20
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(13812900499451147591)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13812901193168147598)
,p_event_id=>wwv_flow_imp.id(13812901040991147596)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P100_FILE,P100_STATUS,P100_LOADED_ROW_COUNT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P100_FILE,P100_STATUS,P100_LOADED_ROW_COUNT',
  'plsql_function_body', wwv_flow_string.join(wwv_flow_t_varchar2(
    'DECLARE',
    'BEGIN',
    '    IF :P100_FILE IS NOT NULL THEN        ',
    '        :P100_FILE := NULL; ',
    '    END IF;',
    '',
    '    IF :P100_STATUS IS NOT NULL THEN        ',
    '        :P100_STATUS := NULL; ',
    '    END IF;',
    '',
    '    IF :P100_LOADED_ROW_COUNT IS NOT NULL THEN        ',
    '        :P100_LOADED_ROW_COUNT := NULL; ',
    '    END IF;',
    '    ',
    '    RETURN NULL;',
    '',
    '    EXCEPTION',
    '    WHEN NO_DATA_FOUND THEN ',
    '    NULL;',
    'END;',
    '')),
  'suppress_change_event', 'N',
  'type', 'FUNCTION_BODY')).to_clob
,p_wait_for_result=>'N'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13812901118768147597)
,p_event_id=>wwv_flow_imp.id(13812901040991147596)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_name=>'Reload Page'
,p_static_id=>'reload-page'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'window.location.reload;')).to_clob
,p_build_option_id=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13812900877967147595)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Cache '
,p_static_id=>'clear-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_process_error_message=>'Tidak dapat clear cache.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>':REQUEST = ''CLEAR'''
,p_process_when_type=>'EXPRESSION'
,p_process_when2=>'PLSQL'
,p_internal_uid=>87357015239514126
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13812901343970147599)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Upload Risk Library'
,p_static_id=>'upload-risk-library'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_new_id              NUMBER;',
'    l_error_count         NUMBER := 0;',
'    l_original_filename   VARCHAR2(255);',
'    l_row_num             NUMBER := 0;',
'    l_success_count       NUMBER := 0;',
'    l_total_rows          NUMBER := 0;',
'    v_default_period      VARCHAR2(255);',
'    ',
'    TYPE t_combination_type IS TABLE OF VARCHAR2(1000) INDEX BY VARCHAR2(1000);',
'    l_combination_list t_combination_type;',
'    ',
'    l_risk_id_exists      NUMBER;',
'    l_category_exists     NUMBER;',
'    l_inherent_loss_exists NUMBER;',
'    l_combination_exists   NUMBER;',
'',
'BEGIN',
'    SELECT NVL(',
'        (SELECT MAX(PERIOD) ',
'         FROM XTD_PRTDV_CATEGORIES ',
'         WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'        EXTRACT(YEAR FROM SYSDATE) - 1',
'    )',
'    INTO v_default_period',
'    FROM DUAL;',
'    ',
'    SELECT filename',
'    INTO l_original_filename ',
'    FROM apex_application_temp_files',
'    WHERE name = :P100_FILE;',
'',
'    -- Parsing file',
'    FOR r IN (',
'        SELECT ',
'            p.col001 AS risk_id,           -- Kolom 1: RISK_ID',
'            p.col002 AS category,           -- Kolom 2: CATEGORY',
'            p.col003 AS inherent_loss_event, -- Kolom 3: INHERENT_LOSS_EVENT',
'            p.col004 AS period,             -- Kolom 4: PERIOD (dari file)',
'            p.col005 AS fraud_flag,         -- Kolom 5: FRAUD_FLAG',
'            ROW_NUMBER() OVER (ORDER BY 1) AS row_num',
'        FROM apex_application_temp_files f',
'        CROSS JOIN TABLE(APEX_DATA_PARSER.PARSE(',
'            p_content        => f.blob_content,',
'            p_file_name      => f.name,',
'            p_skip_rows      => 1',
'        )) p',
'        WHERE f.name = :P100_FILE',
'    ) LOOP',
'        ',
'        l_row_num := r.row_num;',
'        l_total_rows := l_total_rows + 1;',
'        ',
'        -- 1. Validasi RISK_ID',
'        IF r.risk_id IS NULL OR TRIM(r.risk_id) IS NULL THEN',
'            APEX_ERROR.ADD_ERROR(',
'                p_message => ''Error pada baris '' || l_row_num || '': RISK_ID tidak boleh kosong'',',
'                p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'            );',
'            l_error_count := l_error_count + 1;',
'            CONTINUE;',
'        END IF;',
'        ',
'        -- 2. Validasi CATEGORY',
'        IF r.category IS NULL OR TRIM(r.category) IS NULL THEN',
'            APEX_ERROR.ADD_ERROR(',
'                p_message => ''Error pada baris '' || l_row_num || '': CATEGORY tidak boleh kosong'',',
'                p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'            );',
'            l_error_count := l_error_count + 1;',
'            CONTINUE;',
'        END IF;',
'        ',
'        -- 3. Validasi INHERENT_LOSS_EVENT',
'        IF r.inherent_loss_event IS NULL OR TRIM(r.inherent_loss_event) IS NULL THEN',
'            APEX_ERROR.ADD_ERROR(',
'                p_message => ''Error pada baris '' || l_row_num || '': INHERENT_LOSS_EVENT tidak boleh kosong'',',
'                p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'            );',
'            l_error_count := l_error_count + 1;',
'            CONTINUE;',
'        END IF;',
'        ',
'        -- 4. Validasi FRAUD_FLAG',
'        IF r.fraud_flag IS NOT NULL AND TRIM(r.fraud_flag) IS NOT NULL THEN',
'            IF UPPER(TRIM(r.fraud_flag)) NOT IN (''Y'', ''N'') THEN',
'                APEX_ERROR.ADD_ERROR(',
'                    p_message => ''Error pada baris '' || l_row_num || '': FRAUD_FLAG harus berisi Y atau N (saat ini: '' || r.fraud_flag || '')'',',
'                    p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'                );',
'                l_error_count := l_error_count + 1;',
'                CONTINUE;',
'            END IF;',
'        END IF;',
'        ',
'        -- 5. Validasi PERIOD (jika diisi, harus berupa 4 digit angka/tahun)',
'        DECLARE',
'            l_period_value VARCHAR2(255);',
'            l_is_valid_year BOOLEAN := TRUE;',
'            v_final_period VARCHAR2(255);',
'        BEGIN',
'            -- Tentukan period final untuk validasi',
'            IF r.period IS NOT NULL AND TRIM(r.period) IS NOT NULL THEN',
'                l_period_value := TRIM(r.period);',
'                v_final_period := l_period_value;',
'                ',
'                -- Cek apakah panjangnya 4 digit',
'                IF LENGTH(l_period_value) != 4 THEN',
'                    l_is_valid_year := FALSE;',
'                ELSE',
'                    -- Cek apakah semua karakter adalah angka',
'                    FOR i IN 1..LENGTH(l_period_value) LOOP',
'                        IF NOT (SUBSTR(l_period_value, i, 1) BETWEEN ''0'' AND ''9'') THEN',
'                            l_is_valid_year := FALSE;',
'                            EXIT;',
'                        END IF;',
'                    END LOOP;',
'                END IF;',
'                ',
'                IF NOT l_is_valid_year THEN',
'                    APEX_ERROR.ADD_ERROR(',
'                        p_message => ''Error pada baris '' || l_row_num || '': PERIOD harus berupa format tahun (4 digit angka). Nilai saat ini: "'' || r.period || ''"'',',
'                        p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'                    );',
'                    l_error_count := l_error_count + 1;',
'                    CONTINUE;',
'                END IF;',
'            ELSE',
'                v_final_period := v_default_period;',
'            END IF;',
'            ',
'            -- 6. Validasi duplikasi kombinasi RISK_ID + CATEGORY + INHERENT_LOSS_EVENT + PERIOD dalam file yang sama',
'            DECLARE',
'                l_combination_key VARCHAR2(1000);',
'            BEGIN',
'                l_combination_key := UPPER(TRIM(r.risk_id)) || ''|'' || ',
'                                     UPPER(TRIM(r.category)) || ''|'' || ',
'                                     UPPER(TRIM(r.inherent_loss_event)) || ''|'' || ',
'                                     v_final_period;',
'                ',
'                IF l_combination_list.EXISTS(l_combination_key) THEN',
'                    APEX_ERROR.ADD_ERROR(',
'                        p_message => ''Error pada baris '' || l_row_num || '': Kombinasi RISK_ID="'' || r.risk_id || ''", CATEGORY="'' || r.category || ''", INHERENT_LOSS_EVENT="'' || r.inherent_loss_event || ''", PERIOD="'' || v_final_period || ''" duplikat da'
||'lam file yang sama (baris '' || l_combination_list(l_combination_key) || '')'',',
'                        p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'                    );',
'                    l_error_count := l_error_count + 1;',
'                    CONTINUE;',
'                ELSE',
'                    l_combination_list(l_combination_key) := l_row_num;',
'                END IF;',
'            END;',
'            ',
'            -- 7. Validasi duplikasi kombinasi dengan data yang sudah ada di database',
'            SELECT COUNT(*)',
'            INTO l_combination_exists',
'            FROM XTD_PRTDV_CATEGORIES',
'            WHERE UPPER(TRIM(RISK_ID)) = UPPER(TRIM(r.risk_id))',
'              AND UPPER(TRIM(CATEGORY)) = UPPER(TRIM(r.category))',
'              AND UPPER(TRIM(INHERENT_LOSS_EVENT)) = UPPER(TRIM(r.inherent_loss_event))',
'              AND PERIOD = v_final_period;',
'            ',
'            IF l_combination_exists > 0 THEN',
'                APEX_ERROR.ADD_ERROR(',
'                    p_message => ''Error pada baris '' || l_row_num || '': Kombinasi RISK_ID="'' || r.risk_id || ''", CATEGORY="'' || r.category || ''", INHERENT_LOSS_EVENT="'' || r.inherent_loss_event || ''", PERIOD="'' || v_final_period || ''" sudah ada di da'
||'tabase'',',
'                    p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'                );',
'                l_error_count := l_error_count + 1;',
'                CONTINUE;',
'            END IF;',
'            ',
'            -- 8. Insert data ke tabel XTD_PRTDV_CATEGORIES',
'            BEGIN',
'                SELECT NVL(MAX(ID), 0) + 1 INTO v_new_id FROM XTD_PRTDV_CATEGORIES;',
'                ',
'                INSERT INTO XTD_PRTDV_CATEGORIES (',
'                    ID,',
'                    RISK_ID,',
'                    CATEGORY,',
'                    INHERENT_LOSS_EVENT,',
'                    PERIOD,',
'                    FRAUD_FLAG',
'                ) VALUES (',
'                    v_new_id,',
'                    UPPER(TRIM(r.risk_id)),',
'                    UPPER(TRIM(r.category)),',
'                    UPPER(TRIM(r.inherent_loss_event)),',
'                    v_final_period,',
'                    UPPER(TRIM(NVL(r.fraud_flag, '''')))',
'                );',
'                ',
'                l_success_count := l_success_count + 1;',
'                ',
'            EXCEPTION',
'                WHEN OTHERS THEN',
'                    APEX_ERROR.ADD_ERROR(',
'                        p_message => ''Error pada baris '' || l_row_num || '': Gagal insert data - '' || SQLERRM,',
'                        p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'                    );',
'                    l_error_count := l_error_count + 1;',
'                    CONTINUE;',
'            END;',
'            ',
'        END;',
'        ',
'    END LOOP;',
'    ',
'    IF l_total_rows = 0 THEN',
'        APEX_ERROR.ADD_ERROR(',
'            p_message => ''Tidak ada data yang ditemukan dalam file. Pastikan file memiliki format yang benar.'',',
'            p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'        );',
'        :P100_STATUS := ''FAILED'';',
'        :P100_LOADED_ROW_COUNT := 0;',
'        ',
'    ELSIF l_error_count = 0 THEN',
'        :P100_STATUS := ''SUCCESS'';',
'        :P100_LOADED_ROW_COUNT := l_success_count;',
'        ',
'        apex_application.g_print_success_message := ''Upload Risk Library berhasil. '' || l_success_count || '' baris data berhasil diproses dengan PERIOD default: '' || v_default_period;',
'        ',
'    ELSE',
'        :P100_STATUS := ''FAILED'';',
'        :P100_LOADED_ROW_COUNT := l_success_count;',
'        ',
'        IF l_success_count > 0 THEN',
'            apex_application.g_print_success_message := l_success_count || '' baris data berhasil diproses (PERIOD: '' || v_default_period || ''), namun terdapat '' || l_error_count || '' error. Silakan periksa pesan error di atas.'';',
'        ELSE',
'            APEX_ERROR.ADD_ERROR(',
'                p_message => ''Proses upload gagal. '' || l_error_count || '' error ditemukan. Tidak ada data yang berhasil diproses.'',',
'                p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'            );',
'        END IF;',
'    END IF;',
'    ',
'    -- Membersihkan file temporary',
'    DELETE FROM apex_application_temp_files WHERE name = :P100_FILE;',
'    COMMIT;',
'',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        APEX_ERROR.ADD_ERROR(',
'            p_message => ''Error pada proses upload: '' || SQLERRM,',
'            p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'        );',
'        :P100_STATUS := ''FAILED'';',
'        :P100_LOADED_ROW_COUNT := 0;',
'        ROLLBACK;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13812899903002147585)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>87357481242514130
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13812902440837147610)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Upload Risk Library (rev.)'
,p_static_id=>'upload-risk-library-rev'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_new_id              NUMBER;',
'    l_error_count         NUMBER := 0;',
'    l_original_filename   VARCHAR2(255);',
'    l_row_num             NUMBER := 0;',
'    l_success_count       NUMBER := 0;',
'    l_total_rows          NUMBER := 0;',
'    v_default_period      VARCHAR2(255);',
'    v_period_info         VARCHAR2(4000) := '''';',
'    ',
'    TYPE t_combination_type IS TABLE OF VARCHAR2(1000) INDEX BY VARCHAR2(1000);',
'    l_combination_list t_combination_type;',
'    ',
'    l_risk_id_exists      NUMBER;',
'    l_category_exists     NUMBER;',
'    l_inherent_loss_exists NUMBER;',
'    l_combination_exists   NUMBER;',
'',
'BEGIN',
'    SELECT NVL(',
'        (SELECT MAX(PERIOD) ',
'         FROM XTD_PRTDV_CATEGORIES ',
'         WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'        EXTRACT(YEAR FROM SYSDATE) - 1',
'    )',
'    INTO v_default_period',
'    FROM DUAL;',
'    ',
'    SELECT filename',
'    INTO l_original_filename ',
'    FROM apex_application_temp_files',
'    WHERE name = :P100_FILE;',
'',
'    -- Parsing file',
'    FOR r IN (',
'        SELECT ',
'            p.col001 AS risk_id,           -- Kolom 1: RISK_ID',
'            p.col002 AS category,           -- Kolom 2: CATEGORY',
'            p.col003 AS inherent_loss_event, -- Kolom 3: INHERENT_LOSS_EVENT',
'            p.col004 AS period,             -- Kolom 4: PERIOD',
'            p.col005 AS fraud_flag,         -- Kolom 5: FRAUD_FLAG',
'            ROW_NUMBER() OVER (ORDER BY 1) AS row_num',
'        FROM apex_application_temp_files f',
'        CROSS JOIN TABLE(APEX_DATA_PARSER.PARSE(',
'            p_content        => f.blob_content,',
'            p_file_name      => f.name,',
'            p_skip_rows      => 1',
'        )) p',
'        WHERE f.name = :P100_FILE',
'    ) LOOP',
'        ',
'        l_row_num := r.row_num;',
'        l_total_rows := l_total_rows + 1;',
'        ',
'        -- 1. Validasi RISK_ID',
'        IF r.risk_id IS NULL OR TRIM(r.risk_id) IS NULL THEN',
'            APEX_ERROR.ADD_ERROR(',
'                p_message => ''Error pada baris '' || l_row_num || '': RISK_ID tidak boleh kosong'',',
'                p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'            );',
'            l_error_count := l_error_count + 1;',
'            CONTINUE;',
'        END IF;',
'        ',
'        -- 2. Validasi CATEGORY',
'        IF r.category IS NULL OR TRIM(r.category) IS NULL THEN',
'            APEX_ERROR.ADD_ERROR(',
'                p_message => ''Error pada baris '' || l_row_num || '': CATEGORY tidak boleh kosong'',',
'                p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'            );',
'            l_error_count := l_error_count + 1;',
'            CONTINUE;',
'        END IF;',
'        ',
'        -- 3. Validasi INHERENT_LOSS_EVENT',
'        IF r.inherent_loss_event IS NULL OR TRIM(r.inherent_loss_event) IS NULL THEN',
'            APEX_ERROR.ADD_ERROR(',
'                p_message => ''Error pada baris '' || l_row_num || '': INHERENT_LOSS_EVENT tidak boleh kosong'',',
'                p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'            );',
'            l_error_count := l_error_count + 1;',
'            CONTINUE;',
'        END IF;',
'        ',
'        -- 4. Validasi FRAUD_FLAG',
'        IF r.fraud_flag IS NOT NULL AND TRIM(r.fraud_flag) IS NOT NULL THEN',
'            IF UPPER(TRIM(r.fraud_flag)) NOT IN (''Y'', ''N'') THEN',
'                APEX_ERROR.ADD_ERROR(',
'                    p_message => ''Error pada baris '' || l_row_num || '': FRAUD_FLAG harus berisi Y atau N (saat ini: '' || r.fraud_flag || '')'',',
'                    p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'                );',
'                l_error_count := l_error_count + 1;',
'                CONTINUE;',
'            END IF;',
'        END IF;',
'        ',
'        -- 5. Validasi PERIOD (jika diisi, harus berupa 4 digit angka/tahun)',
'        DECLARE',
'            l_period_value VARCHAR2(255);',
'            l_is_valid_year BOOLEAN := TRUE;',
'            v_final_period VARCHAR2(255);',
'        BEGIN',
'            -- Tentukan period final untuk validasi',
'            IF r.period IS NOT NULL AND TRIM(r.period) IS NOT NULL THEN',
'                l_period_value := TRIM(r.period);',
'                v_final_period := l_period_value;',
'                ',
'                -- Cek apakah panjangnya 4 digit',
'                IF LENGTH(l_period_value) != 4 THEN',
'                    l_is_valid_year := FALSE;',
'                ELSE',
'                    -- Cek apakah semua karakter adalah angka',
'                    FOR i IN 1..LENGTH(l_period_value) LOOP',
'                        IF NOT (SUBSTR(l_period_value, i, 1) BETWEEN ''0'' AND ''9'') THEN',
'                            l_is_valid_year := FALSE;',
'                            EXIT;',
'                        END IF;',
'                    END LOOP;',
'                END IF;',
'                ',
'                IF NOT l_is_valid_year THEN',
'                    APEX_ERROR.ADD_ERROR(',
'                        p_message => ''Error pada baris '' || l_row_num || '': PERIOD harus berupa format tahun (4 digit angka). Nilai saat ini: "'' || r.period || ''"'',',
'                        p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'                    );',
'                    l_error_count := l_error_count + 1;',
'                    CONTINUE;',
'                END IF;',
'            ELSE',
'                v_final_period := v_default_period;',
'            END IF;',
'            ',
'            -- 6. Validasi duplikasi kombinasi RISK_ID + CATEGORY + INHERENT_LOSS_EVENT + PERIOD dalam file yang sama',
'            DECLARE',
'                l_combination_key VARCHAR2(1000);',
'            BEGIN',
'                -- Validasi duplikasi',
'                l_combination_key := UPPER(TRIM(r.risk_id)) || ''|'' || ',
'                                     UPPER(TRIM(r.category)) || ''|'' || ',
'                                     UPPER(TRIM(r.inherent_loss_event)) || ''|'' || ',
'                                     v_final_period;',
'                ',
'                IF l_combination_list.EXISTS(l_combination_key) THEN',
'                    APEX_ERROR.ADD_ERROR(',
'                        p_message => ''Error pada baris '' || l_row_num || '': Kombinasi RISK_ID="'' || r.risk_id || ''", CATEGORY="'' || r.category || ''", INHERENT_LOSS_EVENT="'' || r.inherent_loss_event || ''", PERIOD="'' || v_final_period || ''" duplikat da'
||'lam file yang sama (baris '' || l_combination_list(l_combination_key) || '')'',',
'                        p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'                    );',
'                    l_error_count := l_error_count + 1;',
'                    CONTINUE;',
'                ELSE',
'                    l_combination_list(l_combination_key) := l_row_num;',
'                END IF;',
'            END;',
'            ',
'            -- 7. Validasi duplikasi kombinasi dengan data yang sudah ada di database',
'            SELECT COUNT(*)',
'            INTO l_combination_exists',
'            FROM XTD_PRTDV_CATEGORIES',
'            WHERE UPPER(TRIM(RISK_ID)) = UPPER(TRIM(r.risk_id))',
'              AND UPPER(TRIM(CATEGORY)) = UPPER(TRIM(r.category))',
'              AND UPPER(TRIM(INHERENT_LOSS_EVENT)) = UPPER(TRIM(r.inherent_loss_event))',
'              AND PERIOD = v_final_period;',
'            ',
'            IF l_combination_exists > 0 THEN',
'                APEX_ERROR.ADD_ERROR(',
'                    p_message => ''Error pada baris '' || l_row_num || '': Kombinasi RISK_ID="'' || r.risk_id || ''", CATEGORY="'' || r.category || ''", INHERENT_LOSS_EVENT="'' || r.inherent_loss_event || ''", PERIOD="'' || v_final_period || ''" sudah ada di da'
||'tabase'',',
'                    p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'                );',
'                l_error_count := l_error_count + 1;',
'                CONTINUE;',
'            END IF;',
'            ',
'            -- 8. Insert data ke tabel XTD_PRTDV_CATEGORIES',
'            BEGIN',
'                SELECT NVL(MAX(ID), 0) + 1 INTO v_new_id FROM XTD_PRTDV_CATEGORIES;',
'                ',
'                INSERT INTO XTD_PRTDV_CATEGORIES (',
'                    ID,',
'                    RISK_ID,',
'                    CATEGORY,',
'                    INHERENT_LOSS_EVENT,',
'                    PERIOD,',
'                    FRAUD_FLAG',
'                ) VALUES (',
'                    v_new_id,',
'                    TRIM(r.risk_id),',
'                    TRIM(r.category),',
'                    TRIM(r.inherent_loss_event),',
'                    v_final_period,',
'                    UPPER(TRIM(NVL(r.fraud_flag, '''')))',
'                );',
'                ',
'                l_success_count := l_success_count + 1;',
'                ',
'                -- Kumpulkan informasi period yang digunakan (untuk success message)',
'                IF v_period_info IS NULL THEN',
'                    v_period_info := v_final_period;',
'                ELSIF INSTR(v_period_info, v_final_period) = 0 THEN',
'                    v_period_info := v_period_info || '', '' || v_final_period;',
'                END IF;',
'                ',
'            EXCEPTION',
'                WHEN OTHERS THEN',
'                    APEX_ERROR.ADD_ERROR(',
'                        p_message => ''Error pada baris '' || l_row_num || '': Gagal insert data - '' || SQLERRM,',
'                        p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'                    );',
'                    l_error_count := l_error_count + 1;',
'                    CONTINUE;',
'            END;',
'            ',
'        END;',
'        ',
'    END LOOP;',
'    ',
'    IF l_total_rows = 0 THEN',
'        APEX_ERROR.ADD_ERROR(',
'            p_message => ''Tidak ada data yang ditemukan dalam file. Pastikan file memiliki format yang benar.'',',
'            p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'        );',
'        :P100_STATUS := ''FAILED'';',
'        :P100_LOADED_ROW_COUNT := 0;',
'        ',
'    ELSIF l_error_count = 0 THEN',
'        :P100_STATUS := ''SUCCESS'';',
'        :P100_LOADED_ROW_COUNT := l_success_count;',
'        ',
'        -- Success message',
'        IF v_period_info IS NOT NULL AND v_period_info != v_default_period THEN',
'            apex_application.g_print_success_message := ''Upload Risk Library berhasil. '' || l_success_count || '' baris data berhasil diproses. Period yang digunakan: '' || v_period_info;',
'        ELSE',
'            apex_application.g_print_success_message := ''Upload Risk Library berhasil. '' || l_success_count || '' baris data berhasil diproses dengan PERIOD default: '' || v_default_period;',
'        END IF;',
'        ',
'    ELSE',
'        :P100_STATUS := ''FAILED'';',
'        :P100_LOADED_ROW_COUNT := l_success_count;',
'        ',
'        IF l_success_count > 0 THEN',
'            -- Success message dengan partial success',
'            IF v_period_info IS NOT NULL AND v_period_info != v_default_period THEN',
'                apex_application.g_print_success_message := l_success_count || '' baris data berhasil diproses (Period: '' || v_period_info || ''), namun terdapat '' || l_error_count || '' error. Silakan periksa pesan error di atas.'';',
'            ELSE',
'                apex_application.g_print_success_message := l_success_count || '' baris data berhasil diproses (PERIOD default: '' || v_default_period || ''), namun terdapat '' || l_error_count || '' error. Silakan periksa pesan error di atas.'';',
'            END IF;',
'        ELSE',
'            APEX_ERROR.ADD_ERROR(',
'                p_message => ''Proses upload gagal. '' || l_error_count || '' error ditemukan. Tidak ada data yang berhasil diproses.'',',
'                p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'            );',
'        END IF;',
'    END IF;',
'    ',
'    -- Membersihkan file temporary',
'    DELETE FROM apex_application_temp_files WHERE name = :P100_FILE;',
'    COMMIT;',
'',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        APEX_ERROR.ADD_ERROR(',
'            p_message => ''Error pada proses upload: '' || SQLERRM,',
'            p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'        );',
'        :P100_STATUS := ''FAILED'';',
'        :P100_LOADED_ROW_COUNT := 0;',
'        ROLLBACK;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13812899903002147585)
,p_internal_uid=>87358578109514141
);
wwv_flow_imp.component_end;
end;
/
