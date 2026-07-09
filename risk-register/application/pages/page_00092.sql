prompt --application/pages/page_00092
begin
--   Manifest
--     PAGE: 00092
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
 p_id=>92
,p_name=>'Download Template Risk Owner List'
,p_alias=>'DOWNLOAD-TEMPLATE-RISK-OWNER-LIST'
,p_step_title=>'Download Template Risk Owner List'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(119609025999713557955)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13764951603659576711)
,p_plug_name=>'Download Template Rule'
,p_static_id=>'download-template-rule'
,p_region_name=>'download_template_risk_owner'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357839698895419778)
,p_plug_display_sequence=>70
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ID,',
'       DEPARTMENT,',
'       COMPANY_ID,',
'       COMPANY,',
'       DIRECTORATE_ID,',
'       DIRECTORATE,',
'       DIVISION_ID,',
'       DIVISION',
'  from XTD_PRTDV_DEPTLIST',
'where ID = :P92_ID',
'order by ID ASC;  '))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Download Template Rule'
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
 p_id=>wwv_flow_imp.id(13764951758967576712)
,p_max_row_count=>'1000000'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_download_filename=>'&P92_FILE_NAME.'
,p_enable_mail_download=>'Y'
,p_internal_uid=>39407896239943243
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13764952089876576716)
,p_db_column_name=>'COMPANY'
,p_display_order=>20
,p_column_identifier=>'D'
,p_column_label=>'Company'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13764952041372576715)
,p_db_column_name=>'COMPANY_ID'
,p_display_order=>40
,p_column_identifier=>'C'
,p_column_label=>'Company Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13764951921465576714)
,p_db_column_name=>'DEPARTMENT'
,p_display_order=>100
,p_column_identifier=>'B'
,p_column_label=>'Department'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13764952302831576718)
,p_db_column_name=>'DIRECTORATE'
,p_display_order=>70
,p_column_identifier=>'F'
,p_column_label=>'Directorate'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13764952199778576717)
,p_db_column_name=>'DIRECTORATE_ID'
,p_display_order=>60
,p_column_identifier=>'E'
,p_column_label=>'Directorate Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13766219454144536170)
,p_db_column_name=>'DIVISION'
,p_display_order=>90
,p_column_identifier=>'H'
,p_column_label=>'Division'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13764952456781576719)
,p_db_column_name=>'DIVISION_ID'
,p_display_order=>80
,p_column_identifier=>'G'
,p_column_label=>'Division Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13764951782171576713)
,p_db_column_name=>'ID'
,p_display_order=>10
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(13766229648272611019)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'406858'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'COMPANY:DIRECTORATE:DIVISION:DEPARTMENT'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13766219523950536171)
,p_name=>'P92_FILE_NAME'
,p_item_sequence=>60
,p_prompt=>'P92_FILE_NAME'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13766219758341536173)
,p_name=>'P92_ID'
,p_item_sequence=>50
,p_prompt=>'P92_ID'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13766219646329536172)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get File Name'
,p_static_id=>'get-file-name'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_highest_xxx NUMBER;',
'    v_new_xxx NUMBER;',
'    v_department_id NUMBER;',
'BEGIN',
'    SELECT NVL(MAX(TO_NUMBER(REGEXP_SUBSTR(file_name, ''[0-9]+$''))), 0) ',
'    INTO v_highest_xxx',
'    FROM UPLOAD_TRACKING_FILE_NAMES_RISK_OWNER_LIST;',
'',
'    v_new_xxx := v_highest_xxx;',
'',
'    IF v_new_xxx < 0 THEN',
'        v_new_xxx := 0;',
'    END IF;',
'',
'    :P92_FILE_NAME := ''Risk Owner List Upload Template - '' || LPAD(v_highest_xxx + 1, 3, ''0'');',
'',
'    APEX_UTIL.SET_SESSION_STATE(''P92_FILE_NAME'', ''Risk Owner List Upload Template - '' || LPAD(v_new_xxx, 3, ''0''));',
'    ',
'',
'    SELECT NVL(MAX(ID), 0) + 1 INTO v_department_id FROM UPLOAD_TRACKING_FILE_NAMES_RISK_OWNER_LIST;',
'    INSERT INTO UPLOAD_TRACKING_FILE_NAMES_RISK_OWNER_LIST (ID, file_name, created_date)',
'    VALUES (v_department_id, :P92_FILE_NAME, sysdate);',
'    ',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        RAISE_APPLICATION_ERROR(-20001, ''Terjadi kesalahan: '' || SQLERRM);',
'    ',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>40675783601902703
);
wwv_flow_imp.component_end;
end;
/
