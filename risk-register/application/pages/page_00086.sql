prompt --application/pages/page_00086
begin
--   Manifest
--     PAGE: 00086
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
 p_id=>86
,p_name=>'Division Edit'
,p_alias=>'DIVISION-EDIT'
,p_page_mode=>'MODAL'
,p_step_title=>'Division Edit'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(109357746999258419724)
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_dialog_chained=>'N'
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109538882914513034386)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357785782160419748)
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109538859995003034368)
,p_plug_name=>'Division Edit'
,p_static_id=>'division-edit'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ID,',
'       DIVISION',
'  from XTD_PRTDV_DIVISION'))
,p_is_editable=>true
,p_edit_operations=>'i:u'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13743376258193933774)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109538882914513034386)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13743377769148933774)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(109538882914513034386)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_warn_on_unsaved_changes=>null
,p_confirm_message=>'Apakah informasi yang Anda berikan sudah benar?'
,p_button_condition=>'P86_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13743377036629933774)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109538882914513034386)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P86_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13743376623884933774)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(109538882914513034386)
,p_button_name=>'Help'
,p_static_id=>'help'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922054159419828)
,p_button_image_alt=>'Help'
,p_button_position=>'CREATE'
,p_button_redirect_url=>'f?p=&APP_ID.:8:&SESSION.::&DEBUG.::P11_ID:&P11_ID.'
,p_icon_css_classes=>'fa-question-circle-o'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13743377454962933774)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(109538882914513034386)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P86_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109429491665660056809)
,p_name=>'P86_DIVISION'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(109538859995003034368)
,p_item_source_plug_id=>wwv_flow_imp.id(109538859995003034368)
,p_prompt=>'<b> Division </b>'
,p_source=>'DIVISION'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>4000
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13789917533651918792)
,p_name=>'P86_DIVISION_NEW'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(109538859995003034368)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13789917444665918791)
,p_name=>'P86_DIVISION_OLD'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(109538859995003034368)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109538864945317034412)
,p_name=>'P86_ID'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(109538859995003034368)
,p_item_source_plug_id=>wwv_flow_imp.id(109538859995003034368)
,p_source=>'ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13743384058733933777)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(13743376258193933774)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13743384548179933777)
,p_event_id=>wwv_flow_imp.id(13743384058733933777)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13743385832909933778)
,p_name=>'Set Text Color Impact'
,p_static_id=>'set-text-color-impact'
,p_event_sequence=>40
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P86_INHERENT_IMPACT'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13743386324742933778)
,p_event_id=>wwv_flow_imp.id(13743385832909933778)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P86_INHERENT_IMPACT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'function setImpactColor() {',
    '    var impactValue = $v("P86_INHERENT_IMPACT");',
    '    var color = "";',
    '',
    '    switch (impactValue) {',
    '        case ''insignificant'':',
    '            color = ''#4CAF50''; ',
    '            break;',
    '        case ''minor'':',
    '            color = ''#008000''; ',
    '            break;',
    '        case ''moderate'':',
    '            color = ''#FFD700''; ',
    '            break;',
    '        case ''major'':',
    '            color = ''#FFA500''; ',
    '            break;',
    '        case ''catastrophic'':',
    '            color = ''#FF0000'';',
    '            break;',
    '    }',
    '',
    '    ',
    '    $("#P86_INHERENT_IMPACT").css("color", color);',
    '}',
    '',
    '$(document).ready(function(){',
    '    setImpactColor();',
    '    ',
    '    $("#P86_INHERENT_IMPACT").on("change", function(){',
    '        setImpactColor();',
    '    });',
    '});',
    '')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13743384915530933777)
,p_name=>'Set Text Color Likelihood'
,p_static_id=>'set-text-color-likelihood'
,p_event_sequence=>30
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P86_INHERENT_LIKELIHOOD'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13743385447288933778)
,p_event_id=>wwv_flow_imp.id(13743384915530933777)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P86_INHERENT_LIKELIHOOD'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'function setImpactColor() {',
    '    var impactValue = $v("P86_INHERENT_LIKELIHOOD");',
    '    var color = "";',
    '    // var selectlist = $x("P86_INHERENT_LIKELIHOOD");',
    '    // var selectListOptions = selectlist.options;',
    '',
    '    // for (var i = 0, len = selectListOptions.length; i < len; i++) {',
    '    //     switch (selectListOptions[i].value){',
    '    //         case ''Rare'': color = ''#4CAF50'';',
    '    //         break;',
    '    //         case ''Unlikely'': color = ''#008000'';',
    '    //         break;',
    '    //         case ''Possible'': color = ''#FFD700'';',
    '    //         break;',
    '    //         case ''Likely'': color = ''#FFA500'';',
    '    //         break;',
    '    //         case ''Almost Certain'': color = ''#FF0000'';',
    '    //         break;',
    '    //     }',
    '    // }',
    '',
    '    switch (impactValue) {',
    '        case ''rare'':',
    '            color = ''#4CAF50''; // Hijau muda',
    '            break;',
    '        case ''unlikely'':',
    '            color = ''#008000''; // Hijau tua',
    '            break;',
    '        case ''possible'':',
    '            color = ''#FFD700''; // Kuning',
    '            break;',
    '        case ''likely'':',
    '            color = ''#FFA500''; // Orange',
    '            break;',
    '        case ''almost certain'':',
    '            color = ''#FF0000''; // Merah',
    '            break;',
    '    }',
    '',
    '    // Atur warna item',
    '    $("#P86_INHERENT_LIKELIHOOD").css("color", color);',
    '}',
    '',
    '// Panggil fungsi setelah halaman dimuat',
    '$(document).ready(function(){',
    '    setImpactColor();',
    '    ',
    '    // Tambahkan event listener untuk perubahan nilai',
    '    $("#P86_INHERENT_LIKELIHOOD").on("change", function(){',
    '        setImpactColor();',
    '    });',
    '});',
    '')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13743386709311933778)
,p_name=>'Set Value Risk Accepted'
,p_static_id=>'set-value-risk-accepted'
,p_event_sequence=>50
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P86_RESIDUAL_IMPACT,P86_RESIDUAL_LIKELIHOOD'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13743387205578933778)
,p_event_id=>wwv_flow_imp.id(13743386709311933778)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P86_RISK_ACCEPTED'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P86_RESIDUAL_IMPACT,P86_RESIDUAL_LIKELIHOOD',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select p.RISK_ACCEPTED from XTD_PRTDV_OVERALL p',
    'where p.IMPACT = :P86_RESIDUAL_IMPACT',
    'and p.LIKELIHOOD = :P86_RESIDUAL_LIKELIHOOD')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743383574496933777)
,p_process_sequence=>90
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>17839711769300308
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743378786648933775)
,p_process_sequence=>20
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Company Old Value'
,p_static_id=>'company-old-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    SELECT COMPANY',
'    INTO :P86_COMPANY_OLD',
'    FROM XTD_PRTDV_DEPTLIST',
'    WHERE ID = :P86_ID;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>17834923921300306
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743383195189933777)
,p_process_sequence=>50
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Create New Risk Owner'
,p_static_id=>'create-new-risk-owner'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    INSERT INTO XTD_PRTDV_DEPTLIST (COMPANY, DIRECTORATE, DIVISION, DEPARTMENT, COMPANY_ID, DIRECTORATE_ID, DIVISION_ID)',
'    VALUES (:P86_COMPANY, :P86_DIRECTORATE, :P86_DIVISION, :P86_DEPARTMENT, :P86_COMPANY_ID, :P86_DIRECTORATE_ID, :P86_DIVISION_ID);',
'',
'    INSERT INTO XTD_PRTDV_COMPANY (COMPANY_NAME)',
'    VALUES (:P86_COMPANY);',
'',
'    INSERT INTO XTD_PRTDV_DIRECTORATE (DIRECTORATE)',
'    VALUES (:P86_DIRECTORATE);',
'',
'    INSERT INTO XTD_PRTDV_DIVISION (DIVISION)',
'    VALUES (:P86_DIVISION);',
'',
'    INSERT INTO XTD_PRTDV_DEPARTMENT (DEPARTMENT)',
'    VALUES (:P86_DEPARTMENT);',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13743377769148933774)
,p_internal_uid=>17839332462300308
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743381616579933776)
,p_process_sequence=>10
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Delete Company Value'
,p_static_id=>'delete-company-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    DELETE FROM XTD_PRTDV_DEPTLIST XPDL',
'    WHERE XPDL.COMPANY = :P86_COMPANY;',
'',
'    DELETE FROM XTD_PRTDV_COMPANY XPC',
'    WHERE XPC.COMPANY_NAME = :P86_COMPANY;',
'',
'    DELETE FROM XTD_PRTDV_DIRECTORATE XPDR',
'    WHERE XPDR.COMPANY = :P86_COMPANY;',
'',
'    DELETE FROM XTD_PRTDV_DIVISION XPDV',
'    WHERE XPDV.COMPANY = :P86_COMPANY;',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13743377036629933774)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>17837753852300307
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743382831523933777)
,p_process_sequence=>40
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Delete Department Value'
,p_static_id=>'delete-department-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    DELETE FROM XTD_PRTDV_DEPTLIST XPDL',
'    WHERE XPDL.DEPARTMENT = :P86_DEPARTMENT;',
'',
'    DELETE FROM XTD_PRTDV_DEPARTMENT XPDP',
'    WHERE XPDP.DEPARTMENT = :P86_DEPARTMENT;',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13743377036629933774)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>17838968796300308
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743381986655933776)
,p_process_sequence=>20
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Delete Directorate Value'
,p_static_id=>'delete-directorate-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    DELETE FROM XTD_PRTDV_DEPTLIST XPDL',
'    WHERE XPDL.DIRECTORATE = :P86_DIRECTORATE;',
'',
'    DELETE FROM XTD_PRTDV_DIRECTORATE XPDR',
'    WHERE XPDR.DIRECTORATE = :P86_DIRECTORATE;',
'',
'    DELETE FROM XTD_PRTDV_DIVISION XPDV',
'    WHERE XPDV.DIRECTORATE = :P86_DIRECTORATE;',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13743377036629933774)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>17838123928300307
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743382449169933776)
,p_process_sequence=>30
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Delete Division Value'
,p_static_id=>'delete-division-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    DELETE FROM XTD_PRTDV_DEPTLIST XPDL',
'    WHERE XPDL.DIVISION = :P86_DIVISION;',
'',
'    DELETE FROM XTD_PRTDV_DIVISION XPDV',
'    WHERE XPDV.DIVISION = :P86_DIVISION;',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13743377036629933774)
,p_internal_uid=>17838586442300307
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743381172693933776)
,p_process_sequence=>50
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Department Old Value'
,p_static_id=>'department-old-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    SELECT DEPARTMENT',
'    INTO :P86_DEPARTMENT_OLD',
'    FROM XTD_PRTDV_DEPTLIST',
'    WHERE ID = :P86_ID;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>17837309966300307
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743379186286933775)
,p_process_sequence=>30
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Directorate Old Value'
,p_static_id=>'directorate-old-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    SELECT DIRECTORATE',
'    INTO :P86_DIRECTORATE_OLD',
'    FROM XTD_PRTDV_DEPTLIST',
'    WHERE ID = :P86_ID;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>17835323559300306
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743380022917933776)
,p_process_sequence=>40
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Division Old Value'
,p_static_id=>'division-old-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    SELECT DIVISION',
'    INTO :P86_DIVISION_OLD',
'    FROM XTD_PRTDV_DIVISION',
'    WHERE ID = :P86_ID;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>17836160190300307
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743375515861933773)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(109538859995003034368)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Dept Kpi'
,p_static_id=>'initialize-form-dept-kpi'
,p_internal_uid=>17831653134300304
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743378381901933775)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Update Company New Value'
,p_static_id=>'update-company-new-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    :P86_COMPANY_NEW := :P86_COMPANY;',
'',
'    UPDATE XTD_PRTDV_DEPTLIST XPDL',
'    SET XPDL.COMPANY = :P86_COMPANY_NEW',
'    WHERE XPDL.COMPANY = :P86_COMPANY_OLD;',
'    ',
'    UPDATE XTD_PRTDV_COMPANY XPC',
'    SET XPC.COMPANY_NAME = :P86_COMPANY_NEW',
'    WHERE XPC.COMPANY_NAME = :P86_COMPANY_OLD;',
'',
'    UPDATE XTD_PRTDV_DIRECTORATE XPDR',
'    SET XPDR.COMPANY = :P86_COMPANY_NEW',
'    WHERE XPDR.COMPANY = :P86_COMPANY_OLD;',
'',
'    UPDATE XTD_PRTDV_DIVISION XPDV',
'    SET XPDV.COMPANY = :P86_COMPANY_NEW',
'    WHERE XPDV.COMPANY = :P86_COMPANY_OLD;',
'',
'    COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13743377454962933774)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>17834519174300306
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743380816444933776)
,p_process_sequence=>70
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Update Department New Value'
,p_static_id=>'update-department-new-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    :P86_DEPARTMENT_NEW := :P86_DEPARTMENT;',
'',
'    UPDATE XTD_PRTDV_DEPTLIST',
'    SET DEPARTMENT = :P86_DEPARTMENT_NEW',
'    WHERE DEPARTMENT = :P86_DEPARTMENT_OLD;',
'    ',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13743377454962933774)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>17836953717300307
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743379567307933775)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Update Directorate New Value'
,p_static_id=>'update-directorate-new-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    :P86_DIRECTORATE_NEW := :P86_DIRECTORATE;',
'',
'    UPDATE XTD_PRTDV_DEPTLIST XPDL',
'    SET XPDL.DIRECTORATE = :P86_DIRECTORATE_NEW',
'    WHERE XPDL.DIRECTORATE = :P86_DIRECTORATE_OLD;',
'',
'    UPDATE XTD_PRTDV_DIRECTORATE XPDR',
'    SET XPDR.DIRECTORATE = :P86_DIRECTORATE_NEW',
'    WHERE XPDR.DIRECTORATE = :P86_DIRECTORATE_OLD;',
'',
'    UPDATE XTD_PRTDV_DIVISION XPDV',
'    SET XPDV.DIRECTORATE = :P86_DIRECTORATE_NEW',
'    WHERE XPDV.DIRECTORATE = :P86_DIRECTORATE_OLD;',
'    ',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13743377454962933774)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>17835704580300306
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743380460211933776)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Update Division New Value'
,p_static_id=>'update-division-new-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    :P86_DIVISION_NEW := :P86_DIVISION;',
'',
'    UPDATE XTD_PRTDV_DEPTLIST',
'    SET DIVISION = :P86_DIVISION_NEW',
'    WHERE DIVISION = :P86_DIVISION_OLD;',
'    ',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13743377454962933774)
,p_internal_uid=>17836597484300307
);
wwv_flow_imp.component_end;
end;
/
