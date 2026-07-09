prompt --application/pages/page_00085
begin
--   Manifest
--     PAGE: 00085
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
 p_id=>85
,p_name=>'Directorate Edit'
,p_alias=>'DIRECTORATE-EDIT'
,p_page_mode=>'MODAL'
,p_step_title=>'Directorate Edit'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(109357746999258419724)
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_dialog_chained=>'N'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109521059196678734087)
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
 p_id=>wwv_flow_imp.id(109521036277168734069)
,p_plug_name=>'Directorate Edit'
,p_static_id=>'directorate-edit'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ID,',
'       DIRECTORATE',
'  from XTD_PRTDV_DIRECTORATE',
'order by ID'))
,p_is_editable=>true
,p_edit_operations=>'i:u'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13743355914113930644)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109521059196678734087)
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
 p_id=>wwv_flow_imp.id(13743357474602930644)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(109521059196678734087)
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
,p_button_condition=>'P85_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13743356708197930644)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109521059196678734087)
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
,p_button_condition=>'P85_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13743356297812930644)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(109521059196678734087)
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
 p_id=>wwv_flow_imp.id(13743357094444930644)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(109521059196678734087)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P85_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109411667189930756507)
,p_name=>'P85_DIRECTORATE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(109521036277168734069)
,p_item_source_plug_id=>wwv_flow_imp.id(109521036277168734069)
,p_prompt=>'<b> Directorate </b>'
,p_source=>'DIRECTORATE'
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
 p_id=>wwv_flow_imp.id(13772092912416618488)
,p_name=>'P85_DIRECTORATE_NEW'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(109521036277168734069)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13772092756456618487)
,p_name=>'P85_DIRECTORATE_OLD'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(109521036277168734069)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109521040596359734111)
,p_name=>'P85_ID'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(109521036277168734069)
,p_item_source_plug_id=>wwv_flow_imp.id(109521036277168734069)
,p_source=>'ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13743363666193930647)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(13743355914113930644)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13743364191171930647)
,p_event_id=>wwv_flow_imp.id(13743363666193930647)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743363315182930647)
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
,p_internal_uid=>17819452455297178
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743358555363930645)
,p_process_sequence=>20
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Company Old Value'
,p_static_id=>'company-old-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    SELECT COMPANY',
'    INTO :P85_COMPANY_OLD',
'    FROM XTD_PRTDV_DEPTLIST',
'    WHERE ID = :P85_ID;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>17814692636297176
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743362897079930647)
,p_process_sequence=>50
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Create New Risk Owner'
,p_static_id=>'create-new-risk-owner'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    INSERT INTO XTD_PRTDV_DEPTLIST (COMPANY, DIRECTORATE, DIVISION, DEPARTMENT, COMPANY_ID, DIRECTORATE_ID, DIVISION_ID)',
'    VALUES (:P85_COMPANY, :P85_DIRECTORATE, :P85_DIVISION, :P85_DEPARTMENT, :P85_COMPANY_ID, :P85_DIRECTORATE_ID, :P85_DIVISION_ID);',
'',
'    INSERT INTO XTD_PRTDV_COMPANY (COMPANY_NAME)',
'    VALUES (:P85_COMPANY);',
'',
'    INSERT INTO XTD_PRTDV_DIRECTORATE (DIRECTORATE)',
'    VALUES (:P85_DIRECTORATE);',
'',
'    INSERT INTO XTD_PRTDV_DIVISION (DIVISION)',
'    VALUES (:P85_DIVISION);',
'',
'    INSERT INTO XTD_PRTDV_DEPARTMENT (DEPARTMENT)',
'    VALUES (:P85_DEPARTMENT);',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13743357474602930644)
,p_internal_uid=>17819034352297178
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743361265361930646)
,p_process_sequence=>10
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Delete Company Value'
,p_static_id=>'delete-company-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    DELETE FROM XTD_PRTDV_DEPTLIST XPDL',
'    WHERE XPDL.COMPANY = :P85_COMPANY;',
'',
'    DELETE FROM XTD_PRTDV_COMPANY XPC',
'    WHERE XPC.COMPANY_NAME = :P85_COMPANY;',
'',
'    DELETE FROM XTD_PRTDV_DIRECTORATE XPDR',
'    WHERE XPDR.COMPANY = :P85_COMPANY;',
'',
'    DELETE FROM XTD_PRTDV_DIVISION XPDV',
'    WHERE XPDV.COMPANY = :P85_COMPANY;',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13743356708197930644)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>17817402634297177
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743362532344930646)
,p_process_sequence=>40
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Delete Department Value'
,p_static_id=>'delete-department-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    DELETE FROM XTD_PRTDV_DEPTLIST XPDL',
'    WHERE XPDL.DEPARTMENT = :P85_DEPARTMENT;',
'',
'    DELETE FROM XTD_PRTDV_DEPARTMENT XPDP',
'    WHERE XPDP.DEPARTMENT = :P85_DEPARTMENT;',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13743356708197930644)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>17818669617297177
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743361753441930646)
,p_process_sequence=>20
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Delete Directorate Value'
,p_static_id=>'delete-directorate-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    DELETE FROM XTD_PRTDV_DEPTLIST XPDL',
'    WHERE XPDL.DIRECTORATE = :P85_DIRECTORATE;',
'',
'    DELETE FROM XTD_PRTDV_DIVISION XPDV',
'    WHERE XPDV.DIRECTORATE = :P85_DIRECTORATE;',
'    ',
'    DELETE FROM XTD_PRTDV_DIRECTORATE XPDR',
'    WHERE XPDR.DIRECTORATE = :P85_DIRECTORATE;',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13743356708197930644)
,p_internal_uid=>17817890714297177
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743362129270930646)
,p_process_sequence=>30
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Delete Division Value'
,p_static_id=>'delete-division-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    DELETE FROM XTD_PRTDV_DEPTLIST XPDL',
'    WHERE XPDL.DIVISION = :P85_DIVISION;',
'',
'    DELETE FROM XTD_PRTDV_DIVISION XPDV',
'    WHERE XPDV.DIVISION = :P85_DIVISION;',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13743356708197930644)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>17818266543297177
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743360868612930646)
,p_process_sequence=>50
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Department Old Value'
,p_static_id=>'department-old-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    SELECT DEPARTMENT',
'    INTO :P85_DEPARTMENT_OLD',
'    FROM XTD_PRTDV_DEPTLIST',
'    WHERE ID = :P85_ID;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>17817005885297177
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743358930826930645)
,p_process_sequence=>30
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Directorate Old Value'
,p_static_id=>'directorate-old-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    SELECT DIRECTORATE',
'    INTO :P85_DIRECTORATE_OLD',
'    FROM XTD_PRTDV_DIRECTORATE',
'    WHERE ID = :P85_ID;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>17815068099297176
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743359666870930645)
,p_process_sequence=>40
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Division Old Value'
,p_static_id=>'division-old-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    SELECT DIVISION',
'    INTO :P85_DIVISION_OLD',
'    FROM XTD_PRTDV_DEPTLIST',
'    WHERE ID = :P85_ID;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>17815804143297176
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743355164257930643)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(109521036277168734069)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Dept Kpi'
,p_static_id=>'initialize-form-dept-kpi'
,p_internal_uid=>17811301530297174
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743317029317850676)
,p_process_sequence=>80
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(109521036277168734069)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process Form'
,p_static_id=>'process-form'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>17773166590217207
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743358150215930645)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Update Company New Value'
,p_static_id=>'update-company-new-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    :P85_COMPANY_NEW := :P85_COMPANY;',
'',
'    UPDATE XTD_PRTDV_DEPTLIST XPDL',
'    SET XPDL.COMPANY = :P85_COMPANY_NEW',
'    WHERE XPDL.COMPANY = :P85_COMPANY_OLD;',
'    ',
'    UPDATE XTD_PRTDV_COMPANY XPC',
'    SET XPC.COMPANY_NAME = :P85_COMPANY_NEW',
'    WHERE XPC.COMPANY_NAME = :P85_COMPANY_OLD;',
'',
'    UPDATE XTD_PRTDV_DIRECTORATE XPDR',
'    SET XPDR.COMPANY = :P85_COMPANY_NEW',
'    WHERE XPDR.COMPANY = :P85_COMPANY_OLD;',
'',
'    UPDATE XTD_PRTDV_DIVISION XPDV',
'    SET XPDV.COMPANY = :P85_COMPANY_NEW',
'    WHERE XPDV.COMPANY = :P85_COMPANY_OLD;',
'',
'    COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13743357094444930644)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>17814287488297176
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743360537661930646)
,p_process_sequence=>70
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Update Department New Value'
,p_static_id=>'update-department-new-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    :P85_DEPARTMENT_NEW := :P85_DEPARTMENT;',
'',
'    UPDATE XTD_PRTDV_DEPTLIST',
'    SET DEPARTMENT = :P85_DEPARTMENT_NEW',
'    WHERE DEPARTMENT = :P85_DEPARTMENT_OLD;',
'    ',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13743357094444930644)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>17816674934297177
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743359263252930645)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Update Directorate New Value'
,p_static_id=>'update-directorate-new-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    :P85_DIRECTORATE_NEW := :P85_DIRECTORATE;',
'',
'    UPDATE XTD_PRTDV_DEPTLIST XPDL',
'    SET XPDL.DIRECTORATE = :P85_DIRECTORATE_NEW',
'    WHERE XPDL.DIRECTORATE = :P85_DIRECTORATE_OLD',
'    AND XPDL.DIRECTORATE_ID = :P85_ID;',
'',
'    UPDATE XTD_PRTDV_DIRECTORATE XPDR',
'    SET XPDR.DIRECTORATE = :P85_DIRECTORATE_NEW',
'    WHERE XPDR.DIRECTORATE = :P85_DIRECTORATE_OLD',
'    AND XPDR.ID = :P85_ID;',
'',
'    UPDATE XTD_PRTDV_DIVISION XPDV',
'    SET XPDV.DIRECTORATE = :P85_DIRECTORATE_NEW',
'    WHERE XPDV.DIRECTORATE = :P85_DIRECTORATE_OLD',
'    AND XPDV.DIRECTORATE_ID = :P85_ID;',
'    ',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13743357094444930644)
,p_internal_uid=>17815400525297176
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743360064150930645)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Update Division New Value'
,p_static_id=>'update-division-new-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    :P85_DIVISION_NEW := :P85_DIVISION;',
'',
'    UPDATE XTD_PRTDV_DEPTLIST',
'    SET DIVISION = :P85_DIVISION_NEW',
'    WHERE DIVISION = :P85_DIVISION_OLD;',
'    ',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13743357094444930644)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>17816201423297176
);
wwv_flow_imp.component_end;
end;
/
