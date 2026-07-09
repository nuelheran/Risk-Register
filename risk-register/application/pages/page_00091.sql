prompt --application/pages/page_00091
begin
--   Manifest
--     PAGE: 00091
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
 p_id=>91
,p_name=>'Risk Owner List Upload'
,p_alias=>'RISK-OWNER-LIST-UPLOAD'
,p_step_title=>'Risk Owner List Upload'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#back_button {',
'    display: flex;',
'    align-items: center;',
'    justify-content: center;',
'}',
'',
'#back_button .t-Icon {',
'    position: relative;',
'    animation: none;',
'    transition: transform 0.3s ease;',
'}',
'',
'#back_button:hover .t-Icon {',
'    animation: moveLeft 1s linear infinite;',
'}',
'',
'@keyframes moveLeft {',
'    0% {',
'        transform: translateX(5px);',
'    }',
'    50% {',
'        transform: translateX(-5px);',
'    }',
'    100% {',
'        transform: translateX(5px);',
'    }',
'}',
'',
'/* ----------------------------------------------------------------------- */',
'',
'#download_template {',
'    display: flex;',
'    align-items: center;',
'    justify-content: center;',
'    color: #fff;',
'    background-color: #312d2a;',
'}',
'',
'#download_template .t-Icon {',
'    position: relative;',
'    animation: none;',
'    transition: transform 0.3s ease;',
'}',
'',
'#download_template:hover .t-Icon {',
'    animation: moveDown 0.8s ease-in-out infinite;',
'}',
'',
'#download_template:hover{',
'    background-color: #3a3632;',
'    color: #fff;',
'}',
'',
'@keyframes moveDown {',
'    0% {',
'        transform: translateY(-3px);',
'    }',
'    50% {',
'        transform: translateY(3px);',
'    }',
'    100% {',
'        transform: translateY(-3px);',
'    }',
'}',
'',
'/* ----------------------------------------------------------------------- */',
'',
'#upload_button {',
'    display: flex;',
'    align-items: center;',
'    justify-content: center;',
'    color: #fff;',
'    background-color: #312d2a;',
'}',
'',
'#upload_button .t-Icon {',
'    position: relative;',
'    animation: none;',
'    transition: transform 0.3s ease;',
'}',
'',
'#upload_button:hover .t-Icon {',
'    animation: moveDown 0.8s ease-in-out infinite;',
'}',
'',
'#upload_button:hover{',
'    background-color: #3a3632;',
'    color: #fff;',
'}',
'',
'@keyframes moveUp {',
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
'#new_upload_button {',
'    display: flex;',
'    align-items: center;',
'    justify-content: center;',
'    color: #fff;',
'    background-color: #312d2a;',
'}',
'',
'#new_upload_button .t-Icon {',
'    position: relative;',
'    animation: none;',
'    transition: transform 0.3s ease;',
'}',
'',
'#new_upload_button:hover .t-Icon {',
'    animation: moveDown 0.8s ease-in-out infinite;',
'}',
'',
'#new_upload_button:hover{',
'    background-color: #3a3632;',
'    color: #fff;',
'}',
'',
'@keyframes moveUp {',
'    0% {',
'        transform: translateY(3px);',
'    }',
'    50% {',
'        transform: translateY(-3px);',
'    }',
'    100% {',
'        transform: translateY(3px);',
'    }',
'}'))
,p_step_template=>wwv_flow_imp.id(119609025999713557955)
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(109358040736619419983)
,p_protection_level=>'C'
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13768026172547181400)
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
 p_id=>wwv_flow_imp.id(13766220652322536182)
,p_plug_name=>'Button Bar'
,p_static_id=>'button-bar'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--noUI'
,p_plug_template=>wwv_flow_imp.id(109357785782160419748)
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NULL'
,p_plug_display_when_condition=>'P91_FILE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13768025755144181395)
,p_plug_name=>'Button Bar'
,p_static_id=>'button-bar-2'
,p_region_name=>'button_bar_region'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--noUI'
,p_plug_template=>wwv_flow_imp.id(109357785782160419748)
,p_plug_display_sequence=>100
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P91_FILE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109405038285825310435)
,p_plug_name=>'Button Bar'
,p_static_id=>'button-bar-3'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--noUI'
,p_plug_template=>wwv_flow_imp.id(109357785782160419748)
,p_plug_display_sequence=>110
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P91_FILE'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109405040306827310437)
,p_plug_name=>'Data Source'
,p_static_id=>'data-source'
,p_region_template_options=>'#DEFAULT#:t-Region--hideHeader:t-Region--noUI:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>120
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13766219893274536175)
,p_plug_name=>'Error Rows'
,p_static_id=>'error-rows'
,p_region_name=>'error_rows'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>160
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P91_FILE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13766220039939536176)
,p_plug_name=>'Error Rows'
,p_static_id=>'error-rows-2'
,p_parent_plug_id=>wwv_flow_imp.id(13766219893274536175)
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    REGEXP_REPLACE(file_name, ''^\d+/'', '''') as file_name,',
'    line_number, ',
'    column_name,',
'    error_message',
'FROM XTD_PRTDV_FILE_PROCESSING_ERRORS',
'WHERE 1=1 ',
'AND file_name = :P91_FILE',
'ORDER BY line_number;'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Error Rows'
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
 p_id=>wwv_flow_imp.id(13766220160435536177)
,p_max_row_count=>'1000000'
,p_no_data_found_message=>'No error(s).'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>40676297707902708
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13766220366137536180)
,p_db_column_name=>'COLUMN_NAME'
,p_display_order=>30
,p_column_identifier=>'C'
,p_column_label=>'Column Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13766220542962536181)
,p_db_column_name=>'ERROR_MESSAGE'
,p_display_order=>40
,p_column_identifier=>'D'
,p_column_label=>'Error Message'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13766220194340536178)
,p_db_column_name=>'FILE_NAME'
,p_display_order=>10
,p_column_identifier=>'A'
,p_column_label=>'File Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13766220275959536179)
,p_db_column_name=>'LINE_NUMBER'
,p_display_order=>20
,p_column_identifier=>'B'
,p_column_label=>'Line Number'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'LEFT'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(13766243238547081322)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'406994'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'FILE_NAME:LINE_NUMBER:COLUMN_NAME:ERROR_MESSAGE'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13766224276918536219)
,p_plug_name=>'File Columns'
,p_static_id=>'file-columns'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>140
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P91_FILE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13766323586326278770)
,p_plug_name=>'File Columns'
,p_static_id=>'file-columns-2'
,p_parent_plug_id=>wwv_flow_imp.id(13766224276918536219)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13766324836477278782)
,p_plug_name=>'File Columns'
,p_static_id=>'file-columns-3'
,p_parent_plug_id=>wwv_flow_imp.id(13766224276918536219)
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>20
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    column_position                 AS column_id,',
'    REPLACE(column_name, '']'', ''_'')  AS column_name,',
'    data_type,',
'    REPLACE(format_mask, ''"'', '''')   AS format_mask',
'FROM TABLE(APEX_DATA_PARSER.GET_COLUMNS((',
'    SELECT',
'        APEX_DATA_PARSER.DISCOVER (',
'            p_content           => f.blob_content,',
'            p_file_name         => f.name,',
'            p_max_rows          => 500',
'        ) AS profile_json',
'    FROM apex_application_temp_files f',
'    WHERE f.name = :P91_FILE',
')));',
''))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'File Columns'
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
 p_id=>wwv_flow_imp.id(13766324873267278783)
,p_max_row_count=>'1000000'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>40781010539645314
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13766325061800278784)
,p_db_column_name=>'COLUMN_ID'
,p_display_order=>10
,p_column_identifier=>'A'
,p_column_label=>'Column Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13766325148149278785)
,p_db_column_name=>'COLUMN_NAME'
,p_display_order=>20
,p_column_identifier=>'B'
,p_column_label=>'Column Name'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13766325195950278786)
,p_db_column_name=>'DATA_TYPE'
,p_display_order=>30
,p_column_identifier=>'C'
,p_column_label=>'Data Type'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13766325301736278787)
,p_db_column_name=>'FORMAT_MASK'
,p_display_order=>40
,p_column_identifier=>'D'
,p_column_label=>'Format Mask'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(13766342913511540050)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'407991'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'COLUMN_ID:COLUMN_NAME:DATA_TYPE:FORMAT_MASK'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13766221320162536189)
,p_plug_name=>'File Content'
,p_static_id=>'file-content'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>150
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P91_FILE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13766328368964278818)
,p_plug_name=>'File Rows Contained'
,p_static_id=>'file-rows-contained'
,p_parent_plug_id=>wwv_flow_imp.id(13766221320162536189)
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>60
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT p.line_number - 1 AS line_number,',
'       p.col001 AS company, ',
'       p.col002 AS directorate, ',
'       p.col003 AS division, ',
'       p.col004 AS department,',
'',
'       -- Menentukan status proses berdasarkan jumlah error',
'       CASE ',
'           WHEN COUNT(e.line_number) > 0 THEN ''Error''',
'           ELSE ''Success''',
'       END AS process_flag,',
'',
'       -- Menggabungkan semua pesan error untuk baris yang sama',
'       LISTAGG(DISTINCT e.error_message, ''; '') WITHIN GROUP (ORDER BY e.error_message) AS error_description,',
'',
'       -- Menentukan warna latar belakang dan teks berdasarkan kolom yang error',
'       CASE ',
'           WHEN e.column_name = ''COMPANY'' THEN ''#FF0000''',
'           ELSE NULL ',
'       END AS COMPANY_bg_color,',
'       CASE ',
'           WHEN e.column_name = ''DIRECTORATE'' THEN ''#FF0000''',
'           ELSE NULL ',
'       END AS DIRECTORATE_bg_color,',
'       CASE ',
'           WHEN e.column_name = ''DIVISION'' THEN ''#FF0000''',
'           ELSE NULL ',
'       END AS DIVISION_bg_color,',
'       CASE ',
'           WHEN e.column_name = ''DEPARTMENT'' THEN ''#FF0000''',
'           ELSE NULL ',
'       END AS DEPARTMENT_bg_color,',
'',
'       -- Menentukan warna teks berdasarkan kolom yang error',
'       CASE ',
'           WHEN e.column_name = ''COMPANY'' THEN ''#FFFFFF''',
'           ELSE NULL ',
'       END AS COMPANY_text_color,',
'       CASE ',
'           WHEN e.column_name = ''DIRECTORATE'' THEN ''#FFFFFF''',
'           ELSE NULL ',
'       END AS DIRECTORATE_text_color,',
'       CASE ',
'           WHEN e.column_name = ''DIVISION'' THEN ''#FFFFFF''',
'           ELSE NULL ',
'       END AS DIVISION_text_color,',
'       CASE ',
'           WHEN e.column_name = ''DEPARTMENT'' THEN ''#FFFFFF''',
'           ELSE NULL ',
'       END AS DEPARTMENT_text_color,',
'',
'       -- Menentukan warna latar belakang berdasarkan status proses',
'       CASE',
'           WHEN COUNT(e.line_number) > 0 THEN ''#FF0000''',
'           ELSE ''#008000''',
'       END AS process_flag_bg_color,',
'       ',
'       -- Menentukan warna teks berdasarkan status proses',
'       CASE',
'           WHEN COUNT(e.line_number) > 0 THEN ''#FFFFFF''',
'           ELSE ''#FFFFFF''',
'       END AS process_flag_text_color',
'',
'FROM apex_application_temp_files f',
'CROSS JOIN TABLE(apex_data_parser.parse(',
'                  p_content           => f.blob_content,',
'                  p_file_name         => f.name,',
'                  p_xlsx_sheet_name   => CASE WHEN :P91_XLSX_WORKSHEET IS NOT NULL THEN :P91_XLSX_WORKSHEET END,',
'                  p_file_profile      => apex_data_loading.get_file_profile(p_static_id => ''risk_owner_list_data_load''),',
'                  p_max_rows          => 500)) p',
'LEFT JOIN XTD_PRTDV_FILE_PROCESSING_ERRORS e ',
'    ON e.line_number = p.line_number - 1',
'    AND e.file_name = :P91_FILE ',
'WHERE f.name = :P91_FILE',
'  AND p.line_number > 1',
'GROUP BY p.line_number,',
'         p.col001,',
'         p.col002,',
'         p.col003,',
'         p.col004,',
'         e.column_name',
'ORDER BY p.line_number;',
''))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'File Rows Contained'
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
 p_id=>wwv_flow_imp.id(13766328485251278819)
,p_max_row_count=>'1000000'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>40784622523645350
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13767683524205183571)
,p_db_column_name=>'COMPANY'
,p_display_order=>20
,p_column_identifier=>'B'
,p_column_label=>'Company'
,p_column_html_expression=>'<span style="background-color: #COMPANY_BG_COLOR#; color: #COMPANY_TEXT_COLOR#; padding-right: 5px; padding-left: 5px;">#COMPANY#</span>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13767684075373183577)
,p_db_column_name=>'COMPANY_BG_COLOR'
,p_display_order=>80
,p_column_identifier=>'H'
,p_column_label=>'Company Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13767684382411183580)
,p_db_column_name=>'COMPANY_TEXT_COLOR'
,p_display_order=>110
,p_column_identifier=>'K'
,p_column_label=>'Company Text Color'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13767683773600183574)
,p_db_column_name=>'DEPARTMENT'
,p_display_order=>50
,p_column_identifier=>'E'
,p_column_label=>'Department'
,p_column_html_expression=>'<span style="background-color: #DEPARTMENT_BG_COLOR#; color: #DEPARTMENT_TEXT_COLOR#; padding-right: 5px; padding-left: 5px;">#DEPARTMENT#</span>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13767684704923183583)
,p_db_column_name=>'DEPARTMENT_BG_COLOR'
,p_display_order=>140
,p_column_identifier=>'N'
,p_column_label=>'Department Bg Color'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13767685015601183586)
,p_db_column_name=>'DEPARTMENT_TEXT_COLOR'
,p_display_order=>170
,p_column_identifier=>'Q'
,p_column_label=>'Department Text Color'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13767683647661183572)
,p_db_column_name=>'DIRECTORATE'
,p_display_order=>30
,p_column_identifier=>'C'
,p_column_label=>'Directorate'
,p_column_html_expression=>'<span style="background-color: #DIRECTORATE_BG_COLOR#; color: #DIRECTORATE_TEXT_COLOR#; padding-right: 5px; padding-left: 5px;">#DIRECTORATE#</span>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13767684516148183581)
,p_db_column_name=>'DIRECTORATE_BG_COLOR'
,p_display_order=>120
,p_column_identifier=>'L'
,p_column_label=>'Directorate Bg Color'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13767684826800183584)
,p_db_column_name=>'DIRECTORATE_TEXT_COLOR'
,p_display_order=>150
,p_column_identifier=>'O'
,p_column_label=>'Directorate Text Color'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13767683730114183573)
,p_db_column_name=>'DIVISION'
,p_display_order=>40
,p_column_identifier=>'D'
,p_column_label=>'Division'
,p_column_html_expression=>'<span style="background-color: #DIVISION_BG_COLOR#; color: #DIVISION_TEXT_COLOR#; padding-right: 5px; padding-left: 5px;">#DIVISION#</span>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13767684583367183582)
,p_db_column_name=>'DIVISION_BG_COLOR'
,p_display_order=>130
,p_column_identifier=>'M'
,p_column_label=>'Division Bg Color'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13767684953673183585)
,p_db_column_name=>'DIVISION_TEXT_COLOR'
,p_display_order=>160
,p_column_identifier=>'P'
,p_column_label=>'Division Text Color'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13767684011726183576)
,p_db_column_name=>'ERROR_DESCRIPTION'
,p_display_order=>70
,p_column_identifier=>'G'
,p_column_label=>'Error Description'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13767683377216183570)
,p_db_column_name=>'LINE_NUMBER'
,p_display_order=>10
,p_column_identifier=>'A'
,p_column_label=>'Line Number'
,p_column_type=>'NUMBER'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13767683948216183575)
,p_db_column_name=>'PROCESS_FLAG'
,p_display_order=>60
,p_column_identifier=>'F'
,p_column_label=>'Status'
,p_column_html_expression=>'<span style="background-color: #PROCESS_FLAG_BG_COLOR#; color: #PROCESS_FLAG_TEXT_COLOR#; padding-right: 5px; padding-left: 5px; text-align: center; min-width: fit-content; font-weight: bold;">#PROCESS_FLAG#</span>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13767684256052183578)
,p_db_column_name=>'PROCESS_FLAG_BG_COLOR'
,p_display_order=>90
,p_column_identifier=>'I'
,p_column_label=>'Process Flag Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13767684326441183579)
,p_db_column_name=>'PROCESS_FLAG_TEXT_COLOR'
,p_display_order=>100
,p_column_identifier=>'J'
,p_column_label=>'Process Flag Text Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(13768021465917056934)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'424777'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'LINE_NUMBER:COMPANY:DIRECTORATE:DIVISION:DEPARTMENT:PROCESS_FLAG:ERROR_DESCRIPTION:COMPANY_BG_COLOR:PROCESS_FLAG_BG_COLOR:PROCESS_FLAG_TEXT_COLOR:COMPANY_TEXT_COLOR:DIRECTORATE_BG_COLOR:DIVISION_BG_COLOR:DEPARTMENT_BG_COLOR:DIRECTORATE_TEXT_COLOR:DIV'
||'ISION_TEXT_COLOR:DEPARTMENT_TEXT_COLOR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13768012620642279009)
,p_plug_name=>'File Rows Contained'
,p_static_id=>'file-rows-contained-2'
,p_parent_plug_id=>wwv_flow_imp.id(13766221320162536189)
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>70
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT p.line_number - 1 AS line_number,',
'       p.col001 AS company, ',
'       p.col002 AS directorate, ',
'       p.col003 AS division, ',
'       p.col004 AS department,',
'',
'       CASE ',
'           WHEN COUNT(e.line_number) > 0 THEN ''Error''',
'           ELSE ''Success''',
'       END AS process_flag,',
'',
'       LISTAGG(DISTINCT e.error_message, ''; '') WITHIN GROUP (ORDER BY e.error_message) AS error_description,',
'',
'       CASE WHEN LISTAGG(DISTINCT e.column_name, ''; '') LIKE ''%COMPANY%'' THEN ''#FF0000'' ELSE NULL END AS COMPANY_bg_color,',
'       CASE WHEN LISTAGG(DISTINCT e.column_name, ''; '') LIKE ''%DIRECTORATE%'' THEN ''#FF0000'' ELSE NULL END AS DIRECTORATE_bg_color,',
'       CASE WHEN LISTAGG(DISTINCT e.column_name, ''; '') LIKE ''%DIVISION%'' THEN ''#FF0000'' ELSE NULL END AS DIVISION_bg_color,',
'       CASE WHEN LISTAGG(DISTINCT e.column_name, ''; '') LIKE ''%DEPARTMENT%'' THEN ''#FF0000'' ELSE NULL END AS DEPARTMENT_bg_color,',
'',
'       CASE WHEN LISTAGG(DISTINCT e.column_name, ''; '') LIKE ''%COMPANY%'' THEN ''#FFFFFF'' ELSE NULL END AS COMPANY_text_color,',
'       CASE WHEN LISTAGG(DISTINCT e.column_name, ''; '') LIKE ''%DIRECTORATE%'' THEN ''#FFFFFF'' ELSE NULL END AS DIRECTORATE_text_color,',
'       CASE WHEN LISTAGG(DISTINCT e.column_name, ''; '') LIKE ''%DIVISION%'' THEN ''#FFFFFF'' ELSE NULL END AS DIVISION_text_color,',
'       CASE WHEN LISTAGG(DISTINCT e.column_name, ''; '') LIKE ''%DEPARTMENT%'' THEN ''#FFFFFF'' ELSE NULL END AS DEPARTMENT_text_color,',
'',
'       CASE',
'           WHEN COUNT(e.line_number) > 0 THEN ''#FF0000''',
'           ELSE ''#008000''',
'       END AS process_flag_bg_color,',
'       ',
'       CASE',
'           WHEN COUNT(e.line_number) > 0 THEN ''#FFFFFF''',
'           ELSE ''#FFFFFF''',
'       END AS process_flag_text_color',
'',
'FROM apex_application_temp_files f',
'CROSS JOIN TABLE(apex_data_parser.parse(',
'                  p_content           => f.blob_content,',
'                  p_file_name         => f.name,',
'                  p_xlsx_sheet_name   => CASE WHEN :P91_XLSX_WORKSHEET IS NOT NULL THEN :P91_XLSX_WORKSHEET END,',
'                  p_file_profile      => apex_data_loading.get_file_profile(p_static_id => ''risk_owner_list_data_load''),',
'                  p_max_rows          => 500)) p',
'LEFT JOIN XTD_PRTDV_FILE_PROCESSING_ERRORS e ',
'    ON e.line_number = p.line_number - 1',
'    AND e.file_name = :P91_FILE ',
'WHERE f.name = :P91_FILE',
'  AND p.line_number > 1',
'GROUP BY p.line_number,',
'         p.col001,',
'         p.col002,',
'         p.col003,',
'         p.col004',
'ORDER BY p.line_number;'))
,p_plug_source_type=>'NATIVE_IR'
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P91_FILE'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'File Rows Contained'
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
 p_id=>wwv_flow_imp.id(13768012728341279010)
,p_max_row_count=>'1000000'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_download_filename=>'&P91_FILE_NAME.'
,p_enable_mail_download=>'Y'
,p_internal_uid=>42468865613645541
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13768012906438279012)
,p_db_column_name=>'COMPANY'
,p_display_order=>40
,p_column_identifier=>'B'
,p_column_label=>'Company'
,p_column_html_expression=>'<span style="background-color: #COMPANY_BG_COLOR#; color: #COMPANY_TEXT_COLOR#; padding-right: 5px; padding-left: 5px;">#COMPANY#</span>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13768024561484181383)
,p_db_column_name=>'COMPANY_BG_COLOR'
,p_display_order=>90
,p_column_identifier=>'U'
,p_column_label=>'Company Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13768024933695181387)
,p_db_column_name=>'COMPANY_TEXT_COLOR'
,p_display_order=>130
,p_column_identifier=>'Y'
,p_column_label=>'Company Text Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13768013247050279015)
,p_db_column_name=>'DEPARTMENT'
,p_display_order=>70
,p_column_identifier=>'E'
,p_column_label=>'Department'
,p_column_html_expression=>'<span style="background-color: #DEPARTMENT_BG_COLOR#; color: #DEPARTMENT_TEXT_COLOR#; padding-right: 5px; padding-left: 5px;">#DEPARTMENT#</span>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13768024855180181386)
,p_db_column_name=>'DEPARTMENT_BG_COLOR'
,p_display_order=>120
,p_column_identifier=>'X'
,p_column_label=>'Department Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13768025254530181390)
,p_db_column_name=>'DEPARTMENT_TEXT_COLOR'
,p_display_order=>160
,p_column_identifier=>'AB'
,p_column_label=>'Department Text Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13768013025863279013)
,p_db_column_name=>'DIRECTORATE'
,p_display_order=>50
,p_column_identifier=>'C'
,p_column_label=>'Directorate'
,p_column_html_expression=>'<span style="background-color: #DIRECTORATE_BG_COLOR#; color: #DIRECTORATE_TEXT_COLOR#; padding-right: 5px; padding-left: 5px;">#DIRECTORATE#</span>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13768024593635181384)
,p_db_column_name=>'DIRECTORATE_BG_COLOR'
,p_display_order=>100
,p_column_identifier=>'V'
,p_column_label=>'Directorate Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13768024963172181388)
,p_db_column_name=>'DIRECTORATE_TEXT_COLOR'
,p_display_order=>140
,p_column_identifier=>'Z'
,p_column_label=>'Directorate Text Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13768013073866279014)
,p_db_column_name=>'DIVISION'
,p_display_order=>60
,p_column_identifier=>'D'
,p_column_label=>'Division'
,p_column_html_expression=>'<span style="background-color: #DIVISION_BG_COLOR#; color: #DIVISION_TEXT_COLOR#; padding-right: 5px; padding-left: 5px;">#DIVISION#</span>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13768024684112181385)
,p_db_column_name=>'DIVISION_BG_COLOR'
,p_display_order=>110
,p_column_identifier=>'W'
,p_column_label=>'Division Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13768025095304181389)
,p_db_column_name=>'DIVISION_TEXT_COLOR'
,p_display_order=>150
,p_column_identifier=>'AA'
,p_column_label=>'Division Text Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13768025530558181393)
,p_db_column_name=>'ERROR_DESCRIPTION'
,p_display_order=>80
,p_column_identifier=>'AE'
,p_column_label=>'Error Description'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13768012815120279011)
,p_db_column_name=>'LINE_NUMBER'
,p_display_order=>10
,p_column_identifier=>'A'
,p_column_label=>'Line Number'
,p_column_type=>'NUMBER'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13768013281366279016)
,p_db_column_name=>'PROCESS_FLAG'
,p_display_order=>30
,p_column_identifier=>'F'
,p_column_label=>'Status'
,p_column_html_expression=>'<span style="background-color: #PROCESS_FLAG_BG_COLOR#; color: #PROCESS_FLAG_TEXT_COLOR#; padding-right: 5px; padding-left: 5px; text-align: center; min-width: fit-content; font-weight: bold;">#PROCESS_FLAG#</span>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13768025339415181391)
,p_db_column_name=>'PROCESS_FLAG_BG_COLOR'
,p_display_order=>170
,p_column_identifier=>'AC'
,p_column_label=>'Process Flag Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13768025417479181392)
,p_db_column_name=>'PROCESS_FLAG_TEXT_COLOR'
,p_display_order=>180
,p_column_identifier=>'AD'
,p_column_label=>'Process Flag Text Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(13768038344073259914)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'424945'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'PROCESS_FLAG:ERROR_DESCRIPTION:LINE_NUMBER:COMPANY:DIRECTORATE:DIVISION:DEPARTMENT'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109405045693118310445)
,p_plug_name=>'File Rows Contained'
,p_static_id=>'file-rows-contained-3'
,p_parent_plug_id=>wwv_flow_imp.id(13766221320162536189)
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>50
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT p.line_number - 1 AS line_number,',
'       p.col001 AS company, ',
'       p.col002 AS directorate, ',
'       p.col003 AS division, ',
'       p.col004 AS department,',
'  ',
'       CASE ',
'           WHEN COUNT(e.line_number) > 0 THEN ''Error''',
'           ELSE ''Success''',
'       END AS process_flag,',
'',
'       LISTAGG(DISTINCT e.error_message, ''; '') WITHIN GROUP (ORDER BY e.error_message) AS error_description,',
'',
'       CASE ',
'           WHEN e.column_name = ''COMPANY'' THEN ''#FF0000''',
'           ELSE NULL ',
'       END AS COMPANY_bg_color,',
'       CASE ',
'           WHEN e.column_name = ''DIRECTORATE'' THEN ''#FF0000''',
'           ELSE NULL ',
'       END AS DIRECTORATE_bg_color,',
'       CASE ',
'           WHEN e.column_name = ''DIVISION'' THEN ''#FF0000''',
'           ELSE NULL ',
'       END AS DIVISION_bg_color,',
'       CASE ',
'           WHEN e.column_name = ''DEPARTMENT'' THEN ''#FF0000''',
'           ELSE NULL ',
'       END AS DEPARTMENT_bg_color,',
'',
'       CASE ',
'           WHEN e.column_name = ''COMPANY'' THEN ''#FFFFFF''',
'           ELSE NULL ',
'       END AS COMPANY_text_color,',
'       CASE ',
'           WHEN e.column_name = ''DIRECTORATE'' THEN ''#FFFFFF''',
'           ELSE NULL ',
'       END AS DIRECTORATE_text_color,',
'       CASE ',
'           WHEN e.column_name = ''DIVISION'' THEN ''#FFFFFF''',
'           ELSE NULL ',
'       END AS DIVISION_text_color,',
'       CASE ',
'           WHEN e.column_name = ''DEPARTMENT'' THEN ''#FFFFFF''',
'           ELSE NULL ',
'       END AS DEPARTMENT_text_color,',
'',
'       CASE',
'        WHEN COUNT(e.line_number) > 0 THEN ''#FF0000''',
'        ELSE ''#008000''',
'        END AS process_flag_bg_color,',
'        ',
'        CASE',
'            WHEN COUNT(e.line_number) > 0 THEN ''#FFFFFF''',
'            ELSE ''#FFFFFF''',
'        END AS process_flag_text_color',
'',
'FROM apex_application_temp_files f',
'CROSS JOIN TABLE(apex_data_parser.parse(',
'                  p_content           => f.blob_content,',
'                  p_file_name         => f.name,',
'                  p_xlsx_sheet_name   => CASE WHEN :P91_XLSX_WORKSHEET IS NOT NULL THEN :P91_XLSX_WORKSHEET END,',
'                  p_file_profile      => apex_data_loading.get_file_profile(p_static_id => ''risk_owner_list_data_load''),',
'                  p_max_rows          => 500)) p',
'LEFT JOIN XTD_PRTDV_FILE_PROCESSING_ERRORS e ',
'    ON e.line_number = p.line_number - 1',
'    AND e.file_name = :P91_FILE ',
'WHERE f.name = :P91_FILE',
'  AND p.line_number > 1',
'GROUP BY p.line_number,',
'         p.col001,',
'         p.col002,',
'         p.col003,',
'         p.col004,',
'         e.column_name',
'ORDER BY p.line_number;',
''))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'File Rows Contained'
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
 p_id=>wwv_flow_imp.id(13766223486479536211)
,p_max_row_count=>'1000000'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>40679623751902742
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13766223708256536213)
,p_db_column_name=>'COMPANY'
,p_display_order=>20
,p_column_identifier=>'B'
,p_column_label=>'Company'
,p_column_html_expression=>'<span style="background-color: #COMPANY_BG_COLOR#; color: #COMPANY_TEXT_COLOR#; padding-right: 5px; padding-left: 5px;">#COMPANY#</span>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13766325369316278788)
,p_db_column_name=>'COMPANY_BG_COLOR'
,p_display_order=>80
,p_column_identifier=>'H'
,p_column_label=>'Company Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13766326250555278796)
,p_db_column_name=>'COMPANY_TEXT_COLOR'
,p_display_order=>110
,p_column_identifier=>'K'
,p_column_label=>'Company Text Color'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13766224037450536216)
,p_db_column_name=>'DEPARTMENT'
,p_display_order=>50
,p_column_identifier=>'E'
,p_column_label=>'Department'
,p_column_html_expression=>'<span style="background-color: #DEPARTMENT_BG_COLOR#; color: #DEPARTMENT_TEXT_COLOR#; padding-right: 5px; padding-left: 5px;">#DEPARTMENT#</span>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13766326491260278799)
,p_db_column_name=>'DEPARTMENT_BG_COLOR'
,p_display_order=>140
,p_column_identifier=>'N'
,p_column_label=>'Department Bg Color'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13766326842484278802)
,p_db_column_name=>'DEPARTMENT_TEXT_COLOR'
,p_display_order=>170
,p_column_identifier=>'Q'
,p_column_label=>'Department Text Color'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13766223802013536214)
,p_db_column_name=>'DIRECTORATE'
,p_display_order=>30
,p_column_identifier=>'C'
,p_column_label=>'Directorate'
,p_column_html_expression=>'<span style="background-color: #DIRECTORATE_BG_COLOR#; color: #DIRECTORATE_TEXT_COLOR#; padding-right: 5px; padding-left: 5px;">#DIRECTORATE#</span>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13766326331703278797)
,p_db_column_name=>'DIRECTORATE_BG_COLOR'
,p_display_order=>120
,p_column_identifier=>'L'
,p_column_label=>'Directorate Bg Color'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13766326571983278800)
,p_db_column_name=>'DIRECTORATE_TEXT_COLOR'
,p_display_order=>150
,p_column_identifier=>'O'
,p_column_label=>'Directorate Text Color'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13766223879902536215)
,p_db_column_name=>'DIVISION'
,p_display_order=>40
,p_column_identifier=>'D'
,p_column_label=>'Division'
,p_column_html_expression=>'<span style="background-color: #DIVISION_BG_COLOR#; color: #DIVISION_TEXT_COLOR#; padding-right: 5px; padding-left: 5px;">#DIVISION#</span>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13766326446282278798)
,p_db_column_name=>'DIVISION_BG_COLOR'
,p_display_order=>130
,p_column_identifier=>'M'
,p_column_label=>'Division Bg Color'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13766326754872278801)
,p_db_column_name=>'DIVISION_TEXT_COLOR'
,p_display_order=>160
,p_column_identifier=>'P'
,p_column_label=>'Division Text Color'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13766224218644536218)
,p_db_column_name=>'ERROR_DESCRIPTION'
,p_display_order=>70
,p_column_identifier=>'G'
,p_column_label=>'Error Description'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13766223654708536212)
,p_db_column_name=>'LINE_NUMBER'
,p_display_order=>10
,p_column_identifier=>'A'
,p_column_label=>'Line Number'
,p_column_type=>'NUMBER'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13766224138964536217)
,p_db_column_name=>'PROCESS_FLAG'
,p_display_order=>60
,p_column_identifier=>'F'
,p_column_label=>'Status'
,p_column_html_expression=>'<span style="background-color: #PROCESS_FLAG_BG_COLOR#; color: #PROCESS_FLAG_TEXT_COLOR#; padding-right: 5px; padding-left: 5px; text-align: center; min-width: fit-content; font-weight: bold;">#PROCESS_FLAG#</span>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13766326000166278794)
,p_db_column_name=>'PROCESS_FLAG_BG_COLOR'
,p_display_order=>90
,p_column_identifier=>'I'
,p_column_label=>'Process Flag Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13766326151432278795)
,p_db_column_name=>'PROCESS_FLAG_TEXT_COLOR'
,p_display_order=>100
,p_column_identifier=>'J'
,p_column_label=>'Process Flag Text Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(13766343418077540057)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'407996'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_display_rows=>10
,p_report_columns=>'LINE_NUMBER:COMPANY:DIRECTORATE:DIVISION:DEPARTMENT:PROCESS_FLAG:ERROR_DESCRIPTION:COMPANY_BG_COLOR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109405042751811310442)
,p_plug_name=>'Loaded File'
,p_static_id=>'loaded-file'
,p_parent_plug_id=>wwv_flow_imp.id(109405040306827310437)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P91_FILE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13768026491356181403)
,p_plug_name=>'New Upload?'
,p_static_id=>'new-upload'
,p_region_name=>'new_upload_or_revision'
,p_parent_plug_id=>wwv_flow_imp.id(109405040675716310437)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>',
'    Please click the <span id="download_template_link" style="color: blue; text-decoration: none; cursor: pointer;">''Download Template''</span> button first to get the file upload template and generated file name.<br>',
'    <br>',
'    Please click the <span id="new_upload_link" style="color: blue; text-decoration: none; cursor: pointer;">''Upload''</span> button to upload the file.',
'</p>',
'',
'<script>',
'    document.getElementById(''download_template_link'').addEventListener(''click'', function() {',
'        document.getElementById(''download_template'').click();',
'    });',
'    ',
'    document.getElementById(''new_upload_link'').addEventListener(''click'', function() {',
'        document.getElementById(''new_upload_button'').click();',
'    });',
'</script>',
''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13766328347630278817)
,p_plug_name=>'Row(s) Descriptions'
,p_static_id=>'row-s-descriptions'
,p_region_template_options=>'#DEFAULT#:t-Region--hideHeader:t-Region--scrollBody:margin-top-md'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>90
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_count NUMBER;',
'    l_error_count NUMBER;',
'    l_success_count NUMBER;',
'    l_status_style VARCHAR2(4000);',
'',
'BEGIN',
'    -- Total Rows Count',
'    SELECT COUNT(*)',
'    INTO l_count',
'    FROM apex_application_temp_files f, ',
'         TABLE( apex_data_parser.parse(',
'                  p_content           => f.blob_content,',
'                  p_file_name         => f.name,',
'                  p_file_profile      => apex_data_loading.get_file_profile( p_static_id => ''risk_owner_list_data_load'' ),',
'                  p_max_rows          => 1000',
'            ) ) p',
'    WHERE f.name = :P91_FILE',
'    AND p.line_number > 1;',
'',
'    -- Error Rows Count',
'    SELECT COUNT(DISTINCT line_number)',
'    INTO l_error_count',
'    FROM XTD_PRTDV_FILE_PROCESSING_ERRORS r',
'    WHERE file_name = :P91_FILE;',
'',
'    -- Success Rows Count (Total Rows Count - Error Rows Count)',
'    l_success_count := l_count - l_error_count;',
'',
'    IF :P91_STATUS = ''SUCCESS'' THEN',
'        l_status_style := ''style="background-color: green; color: white; padding-right: 5px; padding-left: 5px;"'';',
'    ELSIF :P91_STATUS = ''FAILED'' THEN',
'        l_status_style := ''style="background-color: red; color: white; padding-right: 5px; padding-left: 5px;"'';',
'    ELSE',
'        l_status_style := '''';  ',
'    END IF;',
'',
'    HTP.PRINT(''<table>'');',
'',
'    HTP.PRINT(''<tr><td>File Name &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td><td> : </td><td><b>'' || :P91_FILE_NAME || ''</b></td></tr>'');',
'',
'    HTP.PRINT(''<tr><td>Success Rows Count &nbsp;&nbsp;&nbsp;&nbsp;</td><td> : </td><td><b>'' || NVL(l_success_count, ''0'') || '' row(s)'' || ''</b></td></tr>'');',
'',
'    HTP.PRINT(''<tr><td>Error Rows Count &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td><td> : </td><td><b>'' || NVL(l_error_count, ''0'') || '' row(s)'' || ''</b></td></tr>'');',
'',
'    HTP.PRINT(''<tr><td>Total Rows Count &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td><td> : </td><td><b>'' || l_count || '' row(s)'' || ''</b></td></tr>'');',
'',
'    HTP.PRINT(''<tr><td>Total Rows Loaded &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td><td> : </td><td><b>'' || NVL(:P91_LOADED_ROW_COUNT, ''0'') || '' row(s)'' || ''</b></td></tr>'');',
'',
'    HTP.PRINT(''<tr><td>Status &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td><td> : </td><td><b '' || l_status_style || ''>'' || NVL(:P91_STATUS, NULL) || ''</b></td></tr>'');',
'',
'    HTP.PRINT(''</table>'');',
'END;',
''))
,p_plug_source_type=>'NATIVE_PLSQL'
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P91_FILE'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13766221429369536190)
,p_plug_name=>'TABS Region Display'
,p_static_id=>'tabs-region-display'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>130
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_DISPLAY_SELECTOR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_region_icons', 'N',
  'include_show_all', 'N',
  'rds_mode', 'STANDARD',
  'remember_selection', 'USER')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109405040675716310437)
,p_plug_name=>'Upload a File'
,p_static_id=>'upload-a-file'
,p_parent_plug_id=>wwv_flow_imp.id(109405040306827310437)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NULL'
,p_plug_display_when_condition=>'P91_FILE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13768025909383181397)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(13768025755144181395)
,p_button_name=>'BACK'
,p_static_id=>'back'
,p_button_static_id=>'back_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Back'
,p_button_position=>'PREVIOUS'
,p_button_condition=>'P91_FILE'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13768027444344181412)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(13768025755144181395)
,p_button_name=>'BACK_UPLOAD'
,p_static_id=>'back-upload'
,p_button_static_id=>'back_button'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Back'
,p_button_position=>'PREVIOUS'
,p_button_redirect_url=>'f?p=&APP_ID.:91:&SESSION.::&DEBUG.:CR,91::'
,p_icon_css_classes=>'fa-arrow-left'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13766185837951937147)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109405038285825310435)
,p_button_name=>'CLEAR'
,p_static_id=>'clear'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_image_alt=>'Clear'
,p_button_position=>'NEXT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13764950489194576700)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(13766220652322536182)
,p_button_name=>'Download_Template'
,p_static_id=>'download-template'
,p_button_static_id=>'download_template'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--padRight'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Download Template'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:92:&SESSION.:IR[download_template_risk_owner]_XLSX_N:&DEBUG.:::'
,p_icon_css_classes=>'fa-download'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13766186212962937147)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109405038285825310435)
,p_button_name=>'LOAD'
,p_static_id=>'load'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Load'
,p_button_position=>'NEXT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13768599857293152679)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(13766220652322536182)
,p_button_name=>'NEW_UPLOAD'
,p_static_id=>'new-upload'
,p_button_static_id=>'new_upload_button'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--padRight'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Upload'
,p_button_position=>'NEXT'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>'fa-upload'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13766220738259536183)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(13766220652322536182)
,p_button_name=>'UPLOAD'
,p_static_id=>'upload'
,p_button_static_id=>'upload_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Upload'
,p_button_position=>'NEXT'
,p_button_condition=>':P91_FILE IS NULL'
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'EXPRESSION'
,p_icon_css_classes=>'fa-upload'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(13766198240057937173)
,p_branch_name=>'go to page 26'
,p_branch_action=>'f?p=&APP_ID.:26:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(13766186212962937147)
,p_branch_sequence=>10
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13766323755151278771)
,p_name=>'P91_COL001'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(13766323586326278770)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13766323778282278772)
,p_name=>'P91_COL002'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(13766323586326278770)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13766323930190278773)
,p_name=>'P91_COL003'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(13766323586326278770)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13766324050910278774)
,p_name=>'P91_COL004'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(13766323586326278770)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13766324080852278775)
,p_name=>'P91_COL005'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(13766323586326278770)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13766324195117278776)
,p_name=>'P91_COL006'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(13766323586326278770)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13766324338009278777)
,p_name=>'P91_COL007'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(13766323586326278770)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13766324459928278778)
,p_name=>'P91_COL008'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(13766323586326278770)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13766324500169278779)
,p_name=>'P91_COL009'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(13766323586326278770)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13766324634665278780)
,p_name=>'P91_COL010'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(13766323586326278770)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13768027465194181413)
,p_name=>'P91_DOWNLOAD_CLICKED'
,p_item_sequence=>50
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109405044104286310453)
,p_name=>'P91_ERROR_ROW_COUNT'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(109405040675716310437)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109405043698724310452)
,p_name=>'P91_FILE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(109405040675716310437)
,p_prompt=>'Upload a File'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_FILE'
,p_grid_label_column_span=>0
,p_field_template=>wwv_flow_imp.id(109357919985797419827)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--stretchInputs'
,p_inline_help_text=>'<i>Max. file size is 2 MB.</i>'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'allow_copy_paste', 'N',
  'allow_multiple_files', 'N',
  'display_as', 'DROPZONE_BLOCK',
  'dropzone_description', 'Supported formats XLSX',
  'dropzone_title', 'Drag and Drop to Upload Files',
  'max_file_size', '2000',
  'purge_file_at', 'SESSION',
  'storage_type', 'APEX_APPLICATION_TEMP_FILES')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109405046783348310460)
,p_name=>'P91_FILE_NAME'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(109405042751811310442)
,p_item_default=>'Pasted Data'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13766328007635278814)
,p_name=>'P91_INSERT_COUNT'
,p_item_sequence=>60
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13766328116744278815)
,p_name=>'P91_LOADED_ROW_COUNT'
,p_item_sequence=>70
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13766328240228278816)
,p_name=>'P91_STATUS'
,p_item_sequence=>80
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109405047981658310461)
,p_name=>'P91_XLSX_WORKSHEET'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(109405042751811310442)
,p_prompt=>'XLSX Worksheet'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.sheet_display_name,',
'       p.sheet_file_name',
'  from apex_application_temp_files f,',
'       table( apex_data_parser.get_xlsx_worksheets( p_content => f.blob_content ) ) p',
' where f.name = :P91_FILE'))
,p_cHeight=>1
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_sheet_count number;',
'begin',
'    select count(*)',
'      into l_sheet_count',
'      from apex_application_temp_files f,',
'           table( apex_data_parser.get_xlsx_worksheets( p_content => f.blob_content ) ) p',
'     where f.name = :P91_FILE;',
'    ',
'     -- display if the XSLX file contains multiple worksheets',
'    return ( l_sheet_count > 1 );',
'exception',
'    when others then ',
'        return false;',
'end;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_computation(
 p_id=>wwv_flow_imp.id(13766194437073937169)
,p_computation_sequence=>10
,p_computation_item=>'P91_FILE_NAME'
,p_static_id=>'p91-file-name'
,p_computation_type=>'QUERY'
,p_computation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select filename',
'  from apex_application_temp_files ',
' where name = :P91_FILE'))
,p_compute_when=>'P91_FILE'
,p_compute_when_type=>'ITEM_IS_NOT_NULL'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(13766194767083937169)
,p_validation_name=>'Is valid file type'
,p_static_id=>'is-valid-file-type'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'if apex_data_parser.assert_file_type(',
'       p_file_name => :P91_FILE_NAME,',
'       p_file_type => apex_data_parser.c_file_type_xlsx )',
'then',
'    return true;',
'else',
'    :P91_FILE := null;',
'    return false;',
'end if;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'Invalid file type. Supported file types XLSX.'
,p_associated_item=>wwv_flow_imp.id(109405043698724310452)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13768599906677152680)
,p_name=>'If NEW_UPLOAD Button Clicked'
,p_static_id=>'if-new-upload-button-clicked'
,p_event_sequence=>50
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(13768599857293152679)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13768600351633152684)
,p_event_id=>wwv_flow_imp.id(13768599906677152680)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'N'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(13768599857293152679)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13768600004068152681)
,p_event_id=>wwv_flow_imp.id(13768599906677152680)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P91_DOWNLOAD_CLICKED'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'suppress_change_event', 'Y',
  'type', 'STATIC_ASSIGNMENT',
  'value', 'Y')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13768600154249152682)
,p_event_id=>wwv_flow_imp.id(13768599906677152680)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P91_FILE'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13768600184607152683)
,p_event_id=>wwv_flow_imp.id(13768599906677152680)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_static_id=>'native-show-2'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(13766220738259536183)
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13768026683978181405)
,p_name=>'Page Load'
,p_static_id=>'page-load'
,p_event_sequence=>30
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13768026771011181406)
,p_event_id=>wwv_flow_imp.id(13768026683978181405)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P91_FILE'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13768027017071181408)
,p_event_id=>wwv_flow_imp.id(13768026683978181405)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_static_id=>'native-hide-2'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(13766220738259536183)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13768599692930152678)
,p_event_id=>wwv_flow_imp.id(13768026683978181405)
,p_event_result=>'TRUE'
,p_action_sequence=>50
,p_static_id=>'native-hide-3'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(13768027444344181412)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13768027237480181410)
,p_event_id=>wwv_flow_imp.id(13768026683978181405)
,p_event_result=>'TRUE'
,p_action_sequence=>60
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P91_DOWNLOAD_CLICKED'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'suppress_change_event', 'Y',
  'type', 'STATIC_ASSIGNMENT')).to_clob
,p_wait_for_result=>'Y'
,p_build_option_id=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13766197210876937172)
,p_name=>'Submit worksheet on change'
,p_static_id=>'submit-worksheet-on-change'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P91_XLSX_WORKSHEET'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13766197692745937172)
,p_event_id=>wwv_flow_imp.id(13766197210876937172)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_processing', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13766196329917937171)
,p_name=>'Upload a File'
,p_static_id=>'upload-a-file'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P91_FILE'
,p_condition_element=>'P91_FILE'
,p_triggering_condition_type=>'NOT_NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13766196791332937172)
,p_event_id=>wwv_flow_imp.id(13766196329917937171)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_processing', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13766195483135937170)
,p_process_sequence=>180
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Cache'
,p_static_id=>'clear-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>':REQUEST = ''CLEAR'' or :P91_ERROR_ROW_COUNT = 0'
,p_process_when_type=>'EXPRESSION'
,p_process_when2=>'PLSQL'
,p_internal_uid=>40651620408303701
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13768026005193181398)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Cache (by BACK Button)'
,p_static_id=>'clear-cache-by-back-button'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13768025909383181397)
,p_internal_uid=>42482142465547929
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13768026130306181399)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Cache (by BACK_UPLOAD Button)'
,p_static_id=>'clear-cache-by-back-upload-button'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13768027444344181412)
,p_internal_uid=>42482267578547930
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13764950269430576698)
,p_process_sequence=>190
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13766186212962937147)
,p_process_success_message=>'Risk Owner List Loaded Successfully.'
,p_internal_uid=>39406406702943229
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13766220838604536184)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Delete Recent Errors'
,p_static_id=>'delete-recent-errors'
,p_process_sql_clob=>'DELETE FROM XTD_PRTDV_FILE_PROCESSING_ERRORS;'
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13766220738259536183)
,p_internal_uid=>40676975876902715
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13766324697694278781)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET FILE_NAME'
,p_static_id=>'get-file-name'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_filename VARCHAR2(255);',
'BEGIN',
'    SELECT filename',
'    INTO v_filename',
'    FROM apex_application_temp_files ',
'    WHERE name = :P91_FILE;',
'',
'    :P91_FILE_NAME := v_filename;',
'',
'EXCEPTION',
'    WHEN NO_DATA_FOUND THEN',
'        :P91_FILE_NAME := NULL; ',
'    WHEN OTHERS THEN',
'        :P91_FILE_NAME := ''Error: '' || SQLERRM;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>40780834966645312
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13766195097620937170)
,p_process_sequence=>170
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_DATA_LOADING'
,p_process_name=>'Load Data'
,p_static_id=>'load-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'data_load_definition_id', wwv_flow_imp.id(13765060609994700091),
  'error_row_count_item', 'P91_INSERT_COUNT',
  'item_containing_xlsx_sheet_name', 'P91_XLSX_WORKSHEET',
  'source_data_type', 'FILE',
  'source_file_browse_item', 'P91_FILE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13766186212962937147)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>40651234893303701
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13766327292941278807)
,p_process_sequence=>130
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Load Data into Table Database'
,p_static_id=>'load-data-into-table-database'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_company_id       NUMBER;',
'    v_directorate_id   NUMBER;',
'    v_division_id      NUMBER;',
'    v_department_id    NUMBER;',
'    v_existing_company_id NUMBER;',
'    v_existing_directorate_id NUMBER;',
'    v_existing_division_id NUMBER;',
'    v_existing_department_id NUMBER;',
'',
'BEGIN',
'    -- Proses loading data untuk setiap baris dalam file upload',
'    FOR rec IN (',
'        SELECT p.line_number - 1 AS line_number,',
'               p.col001 AS company,',
'               p.col002 AS directorate,',
'               p.col003 AS division,',
'               p.col004 AS department',
'        FROM apex_application_temp_files f',
'        CROSS JOIN TABLE(APEX_DATA_PARSER.PARSE(',
'            p_content => f.blob_content,',
'            p_file_name => f.name,',
'            p_skip_rows => 1',
'        )) p',
'        WHERE f.name = :P91_FILE',
'    ) LOOP',
'        BEGIN',
'            -- Memeriksa apakah COMPANY sudah ada di tabel XTD_PRTDV_COMPANY',
'            SELECT ID',
'            INTO v_existing_company_id',
'            FROM XTD_PRTDV_COMPANY',
'            WHERE COMPANY_NAME = rec.company',
'            FETCH FIRST 1 ROWS ONLY;',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                -- Jika COMPANY belum ada, insert baru',
'                SELECT NVL(MAX(ID), 0) + 1',
'                INTO v_company_id',
'                FROM XTD_PRTDV_COMPANY;',
'',
'                INSERT INTO XTD_PRTDV_COMPANY (ID, COMPANY_NAME)',
'                VALUES (v_company_id, rec.company);',
'        END;',
'',
'        -- Memeriksa apakah DIRECTORATE sudah ada di tabel XTD_PRTDV_DIRECTORATE',
'        BEGIN',
'            SELECT ID',
'            INTO v_existing_directorate_id',
'            FROM XTD_PRTDV_DIRECTORATE',
'            WHERE COMPANY_ID = v_company_id',
'              AND DIRECTORATE = rec.directorate',
'            FETCH FIRST 1 ROWS ONLY;',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                -- Jika DIRECTORATE belum ada, insert baru',
'                SELECT NVL(MAX(ID), 0) + 1',
'                INTO v_directorate_id',
'                FROM XTD_PRTDV_DIRECTORATE;',
'',
'                INSERT INTO XTD_PRTDV_DIRECTORATE (ID, COMPANY_ID, COMPANY, DIRECTORATE)',
'                VALUES (v_directorate_id, v_company_id, rec.company, rec.directorate);',
'        END;',
'',
'        -- Memeriksa apakah DIVISION sudah ada di tabel XTD_PRTDV_DIVISION',
'        BEGIN',
'            SELECT ID',
'            INTO v_existing_division_id',
'            FROM XTD_PRTDV_DIVISION',
'            WHERE COMPANY_ID = v_company_id',
'              AND DIRECTORATE_ID = v_directorate_id',
'              AND DIVISION = rec.division',
'            FETCH FIRST 1 ROWS ONLY;',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                -- Jika DIVISION belum ada, insert baru',
'                SELECT NVL(MAX(ID), 0) + 1',
'                INTO v_division_id',
'                FROM XTD_PRTDV_DIVISION;',
'',
'                INSERT INTO XTD_PRTDV_DIVISION (ID, COMPANY_ID, COMPANY, DIRECTORATE_ID, DIRECTORATE, DIVISION)',
'                VALUES (v_division_id, v_company_id, rec.company, v_directorate_id, rec.directorate, rec.division);',
'        END;',
'',
'        -- Memeriksa apakah DEPARTMENT sudah ada di tabel XTD_PRTDV_DEPTLIST',
'        BEGIN',
'            SELECT ID',
'            INTO v_existing_department_id',
'            FROM XTD_PRTDV_DEPTLIST',
'            WHERE COMPANY_ID = v_company_id',
'              AND DIRECTORATE_ID = v_directorate_id',
'              AND DIVISION_ID = v_division_id',
'              AND DEPARTMENT = rec.department',
'            FETCH FIRST 1 ROWS ONLY;',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                -- Jika DEPARTMENT belum ada, insert baru',
'                SELECT NVL(MAX(ID), 0) + 1',
'                INTO v_department_id',
'                FROM XTD_PRTDV_DEPTLIST;',
'',
'                INSERT INTO XTD_PRTDV_DEPTLIST (ID, COMPANY, DIRECTORATE, DIVISION, DEPARTMENT, COMPANY_ID, DIRECTORATE_ID, DIVISION_ID)',
'                VALUES (v_department_id, rec.company, rec.directorate, rec.division, rec.department, v_company_id, v_directorate_id, v_division_id);',
'        END;',
'',
'        -- Memasukkan data ke tabel XTD_PRTDV_DEPARTMENT',
'        SELECT NVL(MAX(ID), 0) + 1',
'        INTO v_department_id',
'        FROM XTD_PRTDV_DEPARTMENT;',
'',
'        INSERT INTO XTD_PRTDV_DEPARTMENT (ID, DEPARTMENT, COMPANY_ID, DIRECTORATE_ID, DIVISION_ID)',
'        VALUES (v_department_id, rec.department, v_company_id, v_directorate_id, v_division_id);',
'',
'    END LOOP;',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13766220738259536183)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>40783430213645338
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13768026288610181401)
,p_process_sequence=>150
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Load Data into Table Database 2'
,p_static_id=>'load-data-into-table-database-2'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_company_id NUMBER;',
'    v_directorate_id NUMBER;',
'    v_division_id NUMBER;',
'    v_department_id NUMBER;',
'    v_company_exists BOOLEAN := FALSE;',
'    v_directorate_exists BOOLEAN := FALSE;',
'    v_division_exists BOOLEAN := FALSE;',
'    v_department_exists BOOLEAN := FALSE;',
'    v_company_name VARCHAR2(100);',
'    l_original_filename VARCHAR(255);',
'',
'BEGIN',
'',
'    SELECT filename',
'    INTO l_original_filename',
'    FROM apex_application_temp_files',
'    WHERE name = :P91_FILE;',
'    ',
'    FOR rec IN (',
'        SELECT COMPANY, DIRECTORATE, DIVISION, DEPARTMENT',
'        FROM XTD_PRTDV_DEPTLIST_INTERFACE',
'        WHERE STATUS = ''SUCCESS'' AND FILE_NAME = l_original_filename',
'    ) LOOP',
'        -- Determine company name',
'        IF UPPER(rec.COMPANY) = ''HOLDING'' THEN',
'            v_company_name := ''Holding'';',
'        ELSE',
'            v_company_name := rec.COMPANY;',
'        END IF;',
'',
'        -- Check if COMPANY already exists',
'        BEGIN',
'            SELECT ID INTO v_company_id',
'            FROM XTD_PRTDV_COMPANY',
'            WHERE COMPANY_NAME = v_company_name;',
'            v_company_exists := TRUE;',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                v_company_exists := FALSE;',
'        END;',
'',
'        -- If COMPANY is ''Holding'' and already exists, raise an error',
'        IF v_company_name = ''Holding'' AND v_company_exists THEN',
'            raise_application_error(-20001, ''Company "Holding" already exists in the database.'');',
'        END IF;',
'',
'        -- Check if DIRECTORATE already exists',
'        IF v_company_exists THEN',
'            BEGIN',
'                SELECT ID INTO v_directorate_id',
'                FROM XTD_PRTDV_DIRECTORATE',
'                WHERE COMPANY_ID = v_company_id AND DIRECTORATE = rec.DIRECTORATE;',
'                v_directorate_exists := TRUE;',
'            EXCEPTION',
'                WHEN NO_DATA_FOUND THEN',
'                    v_directorate_exists := FALSE;',
'            END;',
'        END IF;',
'',
'        -- Check if DIVISION already exists',
'        IF v_directorate_exists THEN',
'            BEGIN',
'                SELECT ID INTO v_division_id',
'                FROM XTD_PRTDV_DIVISION',
'                WHERE DIRECTORATE_ID = v_directorate_id AND DIVISION = rec.DIVISION;',
'                v_division_exists := TRUE;',
'            EXCEPTION',
'                WHEN NO_DATA_FOUND THEN',
'                    v_division_exists := FALSE;',
'            END;',
'        END IF;',
'',
'        -- Check if DEPARTMENT already exists',
'        IF v_division_exists THEN',
'            BEGIN',
'                SELECT ID INTO v_department_id',
'                FROM XTD_PRTDV_DEPARTMENT',
'                WHERE DIVISION_ID = v_division_id AND DEPARTMENT = rec.DEPARTMENT;',
'                v_department_exists := TRUE;',
'            EXCEPTION',
'                WHEN NO_DATA_FOUND THEN',
'                    v_department_exists := FALSE;',
'            END;',
'        END IF;',
'',
'        -- If all exist, raise an error',
'        IF v_company_exists AND v_directorate_exists AND v_division_exists AND v_department_exists THEN',
'            raise_application_error(-20002, ''Risk Owner already exists in the database.'');',
'        END IF;',
'',
'        -- Insert COMPANY if it doesn''t exist',
'        IF NOT v_company_exists THEN',
'            SELECT NVL(MAX(ID), 0) + 1 INTO v_company_id FROM XTD_PRTDV_COMPANY;',
'            INSERT INTO XTD_PRTDV_COMPANY (ID, COMPANY_NAME)',
'            VALUES (v_company_id, v_company_name);',
'        END IF;',
'',
'        -- Insert DIRECTORATE if it doesn''t exist',
'        IF NOT v_directorate_exists THEN',
'            SELECT NVL(MAX(ID), 0) + 1 INTO v_directorate_id FROM XTD_PRTDV_DIRECTORATE;',
'            INSERT INTO XTD_PRTDV_DIRECTORATE (ID, COMPANY_ID, COMPANY, DIRECTORATE)',
'            VALUES (v_directorate_id, v_company_id, v_company_name, rec.DIRECTORATE);',
'        END IF;',
'',
'        -- Insert DIVISION if it doesn''t exist',
'        IF NOT v_division_exists THEN',
'            SELECT NVL(MAX(ID), 0) + 1 INTO v_division_id FROM XTD_PRTDV_DIVISION;',
'            INSERT INTO XTD_PRTDV_DIVISION (ID, COMPANY_ID, COMPANY, DIRECTORATE_ID, DIRECTORATE, DIVISION)',
'            VALUES (v_division_id, v_company_id, v_company_name, v_directorate_id, rec.DIRECTORATE, rec.DIVISION);',
'        END IF;',
'',
'        -- Insert DEPARTMENT if it doesn''t exist',
'        IF NOT v_department_exists THEN',
'            SELECT NVL(MAX(ID), 0) + 1 INTO v_department_id FROM XTD_PRTDV_DEPTLIST;',
'            INSERT INTO XTD_PRTDV_DEPTLIST (ID, COMPANY, DIRECTORATE, DIVISION, DEPARTMENT, COMPANY_ID, DIRECTORATE_ID, DIVISION_ID)',
'            VALUES (v_department_id, v_company_name, rec.DIRECTORATE, rec.DIVISION, rec.DEPARTMENT, v_company_id, v_directorate_id, v_division_id);',
'',
'            SELECT NVL(MAX(ID), 0) + 1 INTO v_department_id FROM XTD_PRTDV_DEPARTMENT;',
'            INSERT INTO XTD_PRTDV_DEPARTMENT (ID, DEPARTMENT, COMPANY_ID, DIRECTORATE_ID, DIVISION_ID)',
'            VALUES (v_department_id, rec.DEPARTMENT, v_company_id, v_directorate_id, v_division_id);',
'        END IF;',
'    END LOOP;',
'',
'    COMMIT;',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        ROLLBACK;',
'        raise_application_error(-20003, ''An error occurred: '' || SQLERRM);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13766220738259536183)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>42482425882547932
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13780152996952869270)
,p_process_sequence=>160
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Load Data into Table Database 2 (rev.)'
,p_static_id=>'load-data-into-table-database-2-rev'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_company_id NUMBER;',
'    v_directorate_id NUMBER;',
'    v_division_id NUMBER;',
'    v_department_id NUMBER;',
'    v_company_exists BOOLEAN := FALSE;',
'    v_directorate_exists BOOLEAN := FALSE;',
'    v_division_exists BOOLEAN := FALSE;',
'    v_department_exists BOOLEAN := FALSE;',
'    v_department_in_deptlist_exists BOOLEAN := FALSE;',
'    v_company_name VARCHAR2(100);',
'    l_original_filename VARCHAR(255);',
'',
'BEGIN',
'',
'    SELECT filename',
'    INTO l_original_filename',
'    FROM apex_application_temp_files',
'    WHERE name = :P91_FILE;',
'    ',
'    FOR rec IN (',
'        SELECT COMPANY, DIRECTORATE, DIVISION, DEPARTMENT',
'        FROM XTD_PRTDV_DEPTLIST_INTERFACE',
'        WHERE STATUS = ''SUCCESS'' AND FILE_NAME = l_original_filename',
'    ) LOOP',
'        -- Determine company name',
'        IF UPPER(rec.COMPANY) = ''HOLDING'' THEN',
'            v_company_name := ''Holding'';',
'        ELSE',
'            v_company_name := rec.COMPANY;',
'        END IF;',
'',
'        -- Check if COMPANY already exists',
'        BEGIN',
'            SELECT ID INTO v_company_id',
'            FROM XTD_PRTDV_COMPANY',
'            WHERE COMPANY_NAME = v_company_name;',
'            v_company_exists := TRUE;',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                v_company_exists := FALSE;',
'        END;',
'',
'        -- If COMPANY is ''Holding'' and already exists, raise an error',
'        IF v_company_name = ''Holding'' AND v_company_exists THEN',
'            raise_application_error(-20001, ''Company "Holding" already exists in the database.'');',
'        END IF;',
'',
'        -- Check if DIRECTORATE already exists',
'        IF v_company_exists THEN',
'            BEGIN',
'                SELECT ID INTO v_directorate_id',
'                FROM XTD_PRTDV_DIRECTORATE',
'                WHERE COMPANY_ID = v_company_id AND DIRECTORATE = rec.DIRECTORATE;',
'                v_directorate_exists := TRUE;',
'            EXCEPTION',
'                WHEN NO_DATA_FOUND THEN',
'                    v_directorate_exists := FALSE;',
'            END;',
'        END IF;',
'',
'        -- Check if DIVISION already exists',
'        IF v_directorate_exists THEN',
'            BEGIN',
'                SELECT ID INTO v_division_id',
'                FROM XTD_PRTDV_DIVISION',
'                WHERE DIRECTORATE_ID = v_directorate_id AND DIVISION = rec.DIVISION;',
'                v_division_exists := TRUE;',
'            EXCEPTION',
'                WHEN NO_DATA_FOUND THEN',
'                    v_division_exists := FALSE;',
'            END;',
'        END IF;',
'',
'        -- Check if DEPARTMENT already exists in XTD_PRTDV_DEPARTMENT',
'        IF v_division_exists THEN',
'            BEGIN',
'                SELECT ID INTO v_department_id',
'                FROM XTD_PRTDV_DEPARTMENT',
'                WHERE DIVISION_ID = v_division_id AND DEPARTMENT = rec.DEPARTMENT;',
'                v_department_exists := TRUE;',
'            EXCEPTION',
'                WHEN NO_DATA_FOUND THEN',
'                    v_department_exists := FALSE;',
'            END;',
'        END IF;',
'',
'        -- Check if DEPARTMENT already exists in XTD_PRTDV_DEPTLIST',
'        IF v_department_exists THEN',
'            BEGIN',
'                SELECT ID INTO v_department_id',
'                FROM XTD_PRTDV_DEPTLIST',
'                WHERE DIVISION_ID = v_division_id AND DEPARTMENT = rec.DEPARTMENT;',
'                v_department_in_deptlist_exists := TRUE;',
'            EXCEPTION',
'                WHEN NO_DATA_FOUND THEN',
'                    v_department_in_deptlist_exists := FALSE;',
'            END;',
'        END IF;',
'',
'        -- If all exist, raise an error',
'        IF v_company_exists AND v_directorate_exists AND v_division_exists AND v_department_exists AND v_department_in_deptlist_exists THEN',
'            raise_application_error(-20002, ''Risk Owner already exists in the database.'');',
'        END IF;',
'',
'        -- Insert COMPANY if it doesn''t exist',
'        IF NOT v_company_exists THEN',
'            SELECT NVL(MAX(ID), 0) + 1 INTO v_company_id FROM XTD_PRTDV_COMPANY;',
'            INSERT INTO XTD_PRTDV_COMPANY (ID, COMPANY_NAME)',
'            VALUES (v_company_id, v_company_name);',
'        END IF;',
'',
'        -- Insert DIRECTORATE if it doesn''t exist',
'        IF NOT v_directorate_exists THEN',
'            SELECT NVL(MAX(ID), 0) + 1 INTO v_directorate_id FROM XTD_PRTDV_DIRECTORATE;',
'            INSERT INTO XTD_PRTDV_DIRECTORATE (ID, COMPANY_ID, COMPANY, DIRECTORATE)',
'            VALUES (v_directorate_id, v_company_id, v_company_name, rec.DIRECTORATE);',
'        END IF;',
'',
'        -- Insert DIVISION if it doesn''t exist',
'        IF NOT v_division_exists THEN',
'            SELECT NVL(MAX(ID), 0) + 1 INTO v_division_id FROM XTD_PRTDV_DIVISION;',
'            INSERT INTO XTD_PRTDV_DIVISION (ID, COMPANY_ID, COMPANY, DIRECTORATE_ID, DIRECTORATE, DIVISION)',
'            VALUES (v_division_id, v_company_id, v_company_name, v_directorate_id, rec.DIRECTORATE, rec.DIVISION);',
'        END IF;',
'',
'        -- Insert DEPARTMENT if it doesn''t exist',
'        IF NOT v_department_exists THEN',
'            SELECT NVL(MAX(ID), 0) + 1 INTO v_department_id FROM XTD_PRTDV_DEPTLIST;',
'            INSERT INTO XTD_PRTDV_DEPTLIST (ID, COMPANY, DIRECTORATE, DIVISION, DEPARTMENT, COMPANY_ID, DIRECTORATE_ID, DIVISION_ID)',
'            VALUES (v_department_id, v_company_name, rec.DIRECTORATE, rec.DIVISION, rec.DEPARTMENT, v_company_id, v_directorate_id, v_division_id);',
'',
'            SELECT NVL(MAX(ID), 0) + 1 INTO v_department_id FROM XTD_PRTDV_DEPARTMENT;',
'            INSERT INTO XTD_PRTDV_DEPARTMENT (ID, DEPARTMENT, COMPANY_ID, DIRECTORATE_ID, DIVISION_ID)',
'            VALUES (v_department_id, rec.DEPARTMENT, v_company_id, v_directorate_id, v_division_id);',
'        END IF;',
'    END LOOP;',
'',
'    COMMIT;',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        ROLLBACK;',
'        raise_application_error(-20003, ''An error occurred: '' || SQLERRM);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13766220738259536183)
,p_internal_uid=>54609134225235801
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13766327882041278813)
,p_process_sequence=>140
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Load Data into XTD_PRTDV_DEPTLIST_INTERFACE'
,p_static_id=>'load-data-into-xtd-prtdv-deptlist-interface'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_error_count       NUMBER;',
'    l_file_name         VARCHAR2(255);',
'    l_original_filename VARCHAR2(255);',
'    l_uploaded_date     DATE := SYSDATE;',
'    l_uploaded_by       VARCHAR2(255) := :APP_USER;',
'    l_status            VARCHAR2(10);',
'',
'BEGIN',
'    ',
'    l_file_name := :P91_FILE;',
'',
'    SELECT filename',
'    INTO l_original_filename ',
'    FROM apex_application_temp_files',
'    WHERE name = :P91_FILE;',
'    ',
'    DELETE FROM XTD_PRTDV_DEPTLIST_INTERFACE',
'    WHERE FILE_NAME = l_original_filename;',
'',
'    SELECT COUNT(*)',
'    INTO l_error_count',
'    FROM xtd_prtdv_file_processing_errors',
'    WHERE file_name = :P91_FILE;',
'    ',
'    IF l_error_count > 0 THEN',
'        :P91_STATUS := ''FAILED'';',
'        :P91_LOADED_ROW_COUNT := 0;',
'        RETURN;',
'    END IF;',
'',
'    IF l_error_count = 0 THEN',
'        :P91_STATUS := ''SUCCESS'';',
'        FOR rec IN (',
'            SELECT p.line_number - 1 AS line_number,',
'                   p.col001 AS company,',
'                   p.col002 AS directorate,',
'                   p.col003 AS division,',
'                   p.col004 AS department',
'            FROM apex_application_temp_files f',
'            CROSS JOIN TABLE(APEX_DATA_PARSER.PARSE(',
'                p_content           => f.blob_content,',
'                p_file_name         => f.name,',
'                p_skip_rows         => 1',
'            )) p',
'            WHERE f.name = :P91_FILE',
'        ) LOOP',
'            INSERT INTO XTD_PRTDV_DEPTLIST_INTERFACE (',
'                COMPANY,',
'                DIRECTORATE,',
'                DIVISION,',
'                DEPARTMENT,',
'                UPLOADED_DATE,',
'                UPLOADED_BY,',
'                FILE_NAME,',
'                STATUS',
'            ) VALUES (',
'                rec.company,',
'                rec.directorate,',
'                rec.division,',
'                rec.department,',
'                l_uploaded_date,',
'                l_uploaded_by,',
'                l_original_filename,',
'                ''SUCCESS''',
'            );',
'',
'        END LOOP;',
'    ELSE',
'        :P91_STATUS := ''FAILED'';',
'        :P91_LOADED_ROW_COUNT := 0;',
'        RETURN;',
'    END IF;',
'    ',
'    IF :P91_STATUS = ''SUCCESS'' THEN',
'        SELECT COUNT(*)',
'        INTO :P91_LOADED_ROW_COUNT',
'        FROM XTD_PRTDV_DEPTLIST_INTERFACE',
'        WHERE FILE_NAME = l_original_filename;',
'    END IF;',
'',
'    COMMIT;',
'    ',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        RAISE_APPLICATION_ERROR(-20001, ''Error: '' || SQLERRM);',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13766220738259536183)
,p_internal_uid=>40784019313645344
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13766220945275536185)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Validate Duplicates Data'
,p_static_id=>'validate-duplicates-data'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_file_name VARCHAR2(255);',
'    v_line_number NUMBER;',
'    v_column_name VARCHAR2(255);',
'    v_error_message VARCHAR2(4000);',
'    ',
'    v_company VARCHAR2(255);',
'    v_directorate VARCHAR2(255);',
'    v_division VARCHAR2(255);',
'    v_department VARCHAR2(255);',
'',
'    CURSOR file_data_cursor IS',
'        SELECT p.line_number - 1 AS line_number,',
'               p.col001 AS company,',
'               p.col002 AS directorate,',
'               p.col003 AS division,',
'               p.col004 AS department',
'        FROM apex_application_temp_files f',
'        CROSS JOIN TABLE(APEX_DATA_PARSER.PARSE(',
'            p_content           => f.blob_content,',
'            p_file_name         => f.name,',
'            p_skip_rows         => 1',
'        )) p',
'        WHERE f.name = :P91_FILE;',
'',
'    CURSOR db_data_cursor IS',
'        SELECT company, directorate, division',
'        FROM xtd_prtdv_deptlist;',
'    ',
'    TYPE file_data_array IS TABLE OF file_data_cursor%ROWTYPE INDEX BY PLS_INTEGER;',
'    v_file_data file_data_array;',
'    ',
'BEGIN',
'    v_file_name := :P91_FILE;',
'    ',
'    FOR rec IN file_data_cursor LOOP',
'        FOR i IN 1..v_file_data.COUNT LOOP',
'            IF v_file_data(i).company = rec.company AND',
'               v_file_data(i).directorate = rec.directorate AND',
'               v_file_data(i).division = rec.division AND',
'               v_file_data(i).department = rec.department THEN',
'                v_error_message := ''Duplikasi data ditemukan: terdapat COMPANY, DIRECTORATE, DIVISION dan DEPARTMENT yang sama di dalam file upload.'';',
'                EXIT;',
'            END IF;',
'        END LOOP;',
'',
'        IF v_error_message IS NOT NULL THEN',
'            INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'            VALUES (v_file_name, rec.line_number, ''Semua Kolom'', v_error_message);',
'            v_error_message := NULL;',
'        END IF;',
'        ',
'        FOR db_rec IN db_data_cursor LOOP',
'            IF rec.company = db_rec.company AND',
'               rec.directorate = db_rec.directorate AND',
'               rec.division = db_rec.division THEN',
'                v_error_message := ''Duplikasi data ditemukan: terdapat COMPANY, DIRECTORATE, DIVISION dan DEPARTMENT sudah ada di database.'';',
'                EXIT; ',
'            END IF;',
'        END LOOP;',
'',
'        IF v_error_message IS NOT NULL THEN',
'            INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'            VALUES (v_file_name, rec.line_number, ''Semua Kolom'', v_error_message);',
'            v_error_message := NULL;',
'        END IF;',
'',
'        v_file_data(v_file_data.COUNT + 1) := rec;',
'    END LOOP;',
'',
'    COMMIT;',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        ROLLBACK;',
'        RAISE;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13766220738259536183)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>40677082547902716
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13766325525437278789)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Validate Duplicates Data (1)'
,p_static_id=>'validate-duplicates-data-2'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_error_message       VARCHAR2(4000);',
'    v_count               NUMBER;',
'    v_file_exists         NUMBER;',
'    v_valid_company       VARCHAR2(4000);',
'    v_valid_directorate   VARCHAR2(4000);',
'    v_valid_division      VARCHAR2(4000);',
'    ',
'    v_first_company       VARCHAR2(255);',
'    v_first_directorate   VARCHAR2(255);',
'    v_first_division      VARCHAR2(255);',
'    v_first_record_found  BOOLEAN := FALSE;',
'',
'BEGIN',
'    SELECT COUNT(*)',
'    INTO v_file_exists',
'    FROM XTD_PRTDV_DEPTLIST_INTERFACE',
'    WHERE FILE_NAME = (',
'        SELECT filename ',
'        FROM apex_application_temp_files ',
'        WHERE name = :P91_FILE',
'    );',
'',
'    IF v_file_exists > 0 THEN',
'        v_error_message := ''Nama file sudah ada di database. Tidak dapat memproses file dengan nama yang sama.'';',
'        INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'        VALUES (:P91_FILE, NULL, ''FILE_NAME'', v_error_message);',
'    END IF;',
'',
'    SELECT LISTAGG(company, '', '') WITHIN GROUP (ORDER BY company)',
'    INTO v_valid_company',
'    FROM xtd_prtdv_deptlist;',
'',
'    SELECT LISTAGG(directorate, '', '') WITHIN GROUP (ORDER BY directorate)',
'    INTO v_valid_directorate',
'    FROM xtd_prtdv_deptlist;',
'',
'    SELECT LISTAGG(division, '', '') WITHIN GROUP (ORDER BY division)',
'    INTO v_valid_division',
'    FROM xtd_prtdv_deptlist;',
'',
'    FOR rec IN (',
'        SELECT p.line_number - 1 AS line_number,',
'               p.col001 AS company,',
'               p.col002 AS directorate,',
'               p.col003 AS division,',
'               p.col004 AS department',
'        FROM apex_application_temp_files f',
'        CROSS JOIN TABLE(APEX_DATA_PARSER.PARSE(',
'            p_content           => f.blob_content,',
'            p_file_name         => f.name,',
'            p_skip_rows         => 1',
'        )) p',
'        WHERE f.name = :P91_FILE',
'    ) LOOP',
'        BEGIN',
'            IF rec.company IS NULL OR rec.directorate IS NULL OR rec.division IS NULL THEN',
'                v_error_message := ''Kolom COMPANY, DIRECTORATE, dan DIVISION tidak boleh kosong.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''COMPANY / DIRECTORATE / DIVISION'', v_error_message);',
'                CONTINUE;',
'            END IF;',
'',
'            SELECT COUNT(*)',
'            INTO v_count',
'            FROM xtd_prtdv_deptlist',
'            WHERE company = rec.company',
'              AND directorate = rec.directorate',
'              AND division = rec.division;',
'',
'            IF v_count > 0 THEN',
'                v_error_message := ''Duplikasi data ditemukan: terdapat COMPANY, DIRECTORATE, dan DIVISION yang sudah ada di database.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''COMPANY / DIRECTORATE / DIVISION'', v_error_message);',
'                CONTINUE;',
'            END IF;',
'',
'            IF NOT v_first_record_found THEN',
'                v_first_company := rec.company;',
'                v_first_directorate := rec.directorate;',
'                v_first_division := rec.division;',
'                v_first_record_found := TRUE;',
'            ELSE',
'                IF rec.company != v_first_company',
'                OR rec.directorate != v_first_directorate',
'                OR rec.division != v_first_division THEN',
'                    v_error_message := ''Semua data dalam file upload harus memiliki COMPANY, DIRECTORATE, dan DIVISION yang sama.'';',
'                    INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                    VALUES (:P91_FILE, rec.line_number, ''COMPANY / DIRECTORATE / DIVISION'', v_error_message);',
'                    CONTINUE;',
'                END IF;',
'            END IF;',
'',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                NULL;',
'            WHEN OTHERS THEN',
'                NULL;',
'        END;',
'    END LOOP;',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13766220738259536183)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>40781662709645320
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13766325760264278791)
,p_process_sequence=>60
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Validate Duplicates Data (2)'
,p_static_id=>'validate-duplicates-data-3'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_error_message       VARCHAR2(4000);',
'    v_count               NUMBER;',
'    ',
'    TYPE file_data_type IS TABLE OF VARCHAR2(255) INDEX BY VARCHAR2(255);',
'    v_file_data file_data_type;',
'',
'BEGIN',
'    FOR rec IN (',
'        SELECT p.line_number - 1 AS line_number,',
'               p.col001 AS company,',
'               p.col002 AS directorate,',
'               p.col003 AS division,',
'               p.col004 AS department',
'        FROM apex_application_temp_files f',
'        CROSS JOIN TABLE(APEX_DATA_PARSER.PARSE(',
'            p_content           => f.blob_content,',
'            p_file_name         => f.name,',
'            p_skip_rows         => 1',
'        )) p',
'        WHERE f.name = :P91_FILE',
'    ) LOOP',
'        BEGIN',
'            IF rec.company IS NULL OR rec.directorate IS NULL OR rec.division IS NULL OR rec.department IS NULL THEN',
'                v_error_message := ''Kolom COMPANY, DIRECTORATE, DIVISION, dan DEPARTMENT tidak boleh kosong.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''COMPANY / DIRECTORATE / DIVISION / DEPARTMENT'', v_error_message);',
'                CONTINUE;',
'            END IF;',
'',
'            SELECT COUNT(*)',
'            INTO v_count',
'            FROM xtd_prtdv_deptlist',
'            WHERE UPPER(company) = UPPER(rec.company)',
'              AND UPPER(directorate) = UPPER(rec.directorate)',
'              AND UPPER(division) = UPPER(rec.division)',
'              AND UPPER(department) = UPPER(rec.department);',
'',
'            IF v_count > 0 THEN',
'                v_error_message := ''Duplikasi data ditemukan: terdapat kombinasi COMPANY, DIRECTORATE, DIVISION, dan DEPARTMENT sudah terdaftar di database.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''COMPANY / DIRECTORATE / DIVISION / DEPARTMENT'', v_error_message);',
'                CONTINUE;',
'            END IF;',
'',
'            IF v_file_data.EXISTS(rec.company || rec.directorate || rec.division || rec.department) THEN',
'                v_error_message := ''Semua data dalam satu file upload tidak boleh ada kombinasi COMPANY, DIRECTORATE, DIVISION, dan DEPARTMENT yang sama.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''COMPANY / DIRECTORATE / DIVISION / DEPARTMENT'', v_error_message);',
'            ELSE',
'                v_file_data(rec.company || rec.directorate || rec.division || rec.department) := ''Tersedia'';',
'            END IF;',
'',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                NULL;',
'            WHEN OTHERS THEN',
'                NULL;',
'        END;',
'    END LOOP;',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13766220738259536183)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>40781897536645322
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13766325817891278792)
,p_process_sequence=>80
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Validate Duplicates Data (FINAL)'
,p_static_id=>'validate-duplicates-data-final'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_error_message       VARCHAR2(4000);',
'    v_count               NUMBER;',
'    ',
'    TYPE file_data_type IS TABLE OF VARCHAR2(255) INDEX BY VARCHAR2(255);',
'    v_file_data file_data_type;',
'',
'BEGIN',
'    FOR rec IN (',
'        SELECT p.line_number - 1 AS line_number,',
'               p.col001 AS company,',
'               p.col002 AS directorate,',
'               p.col003 AS division,',
'               p.col004 AS department',
'        FROM apex_application_temp_files f',
'        CROSS JOIN TABLE(APEX_DATA_PARSER.PARSE(',
'            p_content           => f.blob_content,',
'            p_file_name         => f.name,',
'            p_skip_rows         => 1',
'        )) p',
'        WHERE f.name = :P91_FILE',
'    ) LOOP',
'        BEGIN',
'            IF rec.company IS NULL THEN',
'                v_error_message := ''Kolom COMPANY tidak boleh kosong.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''COMPANY'', v_error_message);',
'                CONTINUE;',
'            ELSIF rec.directorate IS NULL THEN',
'                v_error_message := ''Kolom DIRECTORATE tidak boleh kosong.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''DIRECTORATE'', v_error_message);',
'                CONTINUE;',
'            ELSIF rec.division IS NULL THEN',
'                v_error_message := ''Kolom DIVISION tidak boleh kosong.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''DIVISION'', v_error_message);',
'                CONTINUE;',
'            ELSIF rec.department IS NULL THEN',
'                v_error_message := ''Kolom DEPARTMENT tidak boleh kosong.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''DEPARTMENT'', v_error_message);',
'                CONTINUE;',
'            END IF;',
'',
'            SELECT COUNT(*)',
'            INTO v_count',
'            FROM xtd_prtdv_deptlist',
'            WHERE UPPER(company) = UPPER(rec.company)',
'              AND UPPER(directorate) = UPPER(rec.directorate)',
'              AND UPPER(division) = UPPER(rec.division)',
'              AND UPPER(department) = UPPER(rec.department);',
'',
'            IF v_count > 0 THEN',
'                v_error_message := ''Duplikasi data ditemukan: terdapat kombinasi COMPANY, DIRECTORATE, DIVISION, dan DEPARTMENT sudah terdaftar di database.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''COMPANY / DIRECTORATE / DIVISION / DEPARTMENT'', v_error_message);',
'                CONTINUE;',
'            END IF;',
'',
'            IF v_file_data.EXISTS(rec.company || rec.directorate || rec.division || rec.department) THEN',
'                v_error_message := ''Semua data dalam satu file upload tidak boleh ada kombinasi COMPANY, DIRECTORATE, DIVISION, dan DEPARTMENT yang sama.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''COMPANY / DIRECTORATE / DIVISION / DEPARTMENT'', v_error_message);',
'            ELSE',
'                v_file_data(rec.company || rec.directorate || rec.division || rec.department) := ''Tersedia'';',
'            END IF;',
'',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                NULL;',
'            WHEN OTHERS THEN',
'                NULL;',
'        END;',
'    END LOOP;',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13766220738259536183)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>40781955163645323
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13766327062400278804)
,p_process_sequence=>90
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Validate Duplicates Data (FINAL)_1'
,p_static_id=>'validate-duplicates-data-final-2'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_error_message       VARCHAR2(4000);',
'    v_count               NUMBER;',
'    ',
'    TYPE file_data_type IS TABLE OF VARCHAR2(255) INDEX BY VARCHAR2(255);',
'    v_file_data file_data_type;',
'',
'BEGIN',
'    FOR rec IN (',
'        SELECT p.line_number - 1 AS line_number,',
'               p.col001 AS company,',
'               p.col002 AS directorate,',
'               p.col003 AS division,',
'               p.col004 AS department',
'        FROM apex_application_temp_files f',
'        CROSS JOIN TABLE(APEX_DATA_PARSER.PARSE(',
'            p_content           => f.blob_content,',
'            p_file_name         => f.name,',
'            p_skip_rows         => 1',
'        )) p',
'        WHERE f.name = :P91_FILE',
'    ) LOOP',
'        BEGIN',
'            -- Cek jika ada kolom yang kosong dan spesifikasikan kolom yang kosong',
'            IF rec.company IS NULL THEN',
'                v_error_message := ''Kolom COMPANY tidak boleh kosong.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''COMPANY'', v_error_message);',
'            END IF;',
'',
'            IF rec.directorate IS NULL THEN',
'                v_error_message := ''Kolom DIRECTORATE tidak boleh kosong.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''DIRECTORATE'', v_error_message);',
'            END IF;',
'',
'            IF rec.division IS NULL THEN',
'                v_error_message := ''Kolom DIVISION tidak boleh kosong.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''DIVISION'', v_error_message);',
'            END IF;',
'',
'            IF rec.department IS NULL THEN',
'                v_error_message := ''Kolom DEPARTMENT tidak boleh kosong.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''DEPARTMENT'', v_error_message);',
'            END IF;',
'',
'            IF rec.company IS NULL OR rec.directorate IS NULL OR rec.division IS NULL OR rec.department IS NULL THEN',
'                CONTINUE;',
'            END IF;',
'',
'            SELECT COUNT(*)',
'            INTO v_count',
'            FROM xtd_prtdv_deptlist',
'            WHERE UPPER(company) = UPPER(rec.company)',
'              AND UPPER(directorate) = UPPER(rec.directorate)',
'              AND UPPER(division) = UPPER(rec.division)',
'              AND UPPER(department) = UPPER(rec.department);',
'',
'            IF v_count > 0 THEN',
'                v_error_message := ''Duplikasi data ditemukan: terdapat kombinasi COMPANY, DIRECTORATE, DIVISION, dan DEPARTMENT sudah terdaftar di database.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''COMPANY / DIRECTORATE / DIVISION / DEPARTMENT'', v_error_message);',
'                CONTINUE;',
'            END IF;',
'',
'            IF v_file_data.EXISTS(rec.company || rec.directorate || rec.division || rec.department) THEN',
'                v_error_message := ''Semua data dalam satu file upload tidak boleh ada kombinasi COMPANY, DIRECTORATE, DIVISION, dan DEPARTMENT yang sama.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''COMPANY / DIRECTORATE / DIVISION / DEPARTMENT'', v_error_message);',
'            ELSE',
'                v_file_data(rec.company || rec.directorate || rec.division || rec.department) := ''Tersedia'';',
'            END IF;',
'',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                NULL;',
'            WHEN OTHERS THEN',
'                NULL;',
'        END;',
'    END LOOP;',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13766220738259536183)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>40783199672645335
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13766327073592278805)
,p_process_sequence=>100
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Validate Duplicates Data (FINAL) rev.'
,p_static_id=>'validate-duplicates-data-final-rev'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_error_message       VARCHAR2(4000);',
'    v_count               NUMBER;',
'    v_first_record_found  BOOLEAN := FALSE;',
'    v_company             VARCHAR2(255);',
'    v_directorate         VARCHAR2(255);',
'    v_division            VARCHAR2(255);',
'    v_department          VARCHAR2(255);',
'',
'BEGIN',
'    FOR rec IN (',
'        SELECT p.line_number - 1 AS line_number,',
'               p.col001 AS company,',
'               p.col002 AS directorate,',
'               p.col003 AS division,',
'               p.col004 AS department',
'        FROM apex_application_temp_files f',
'        CROSS JOIN TABLE(APEX_DATA_PARSER.PARSE(',
'            p_content           => f.blob_content,',
'            p_file_name         => f.name,',
'            p_skip_rows         => 1',
'        )) p',
'        WHERE f.name = :P91_FILE',
'    ) LOOP',
'        BEGIN',
'            IF rec.company IS NULL THEN',
'                v_error_message := ''Kolom COMPANY tidak boleh kosong.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''COMPANY'', v_error_message);',
'                CONTINUE;',
'            END IF;',
'            ',
'            IF rec.directorate IS NULL THEN',
'                v_error_message := ''Kolom DIRECTORATE tidak boleh kosong.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''DIRECTORATE'', v_error_message);',
'                CONTINUE;',
'            END IF;',
'            ',
'            IF rec.division IS NULL THEN',
'                v_error_message := ''Kolom DIVISION tidak boleh kosong.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''DIVISION'', v_error_message);',
'                CONTINUE;',
'            END IF;',
'            ',
'            IF rec.department IS NULL THEN',
'                v_error_message := ''Kolom DEPARTMENT tidak boleh kosong.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''DEPARTMENT'', v_error_message);',
'                CONTINUE;',
'            END IF;',
'',
'            SELECT COUNT(*)',
'            INTO v_count',
'            FROM (',
'                SELECT DISTINCT p.col001 AS company,',
'                                p.col002 AS directorate,',
'                                p.col003 AS division,',
'                                p.col004 AS department',
'                FROM apex_application_temp_files f',
'                CROSS JOIN TABLE(APEX_DATA_PARSER.PARSE(',
'                    p_content           => f.blob_content,',
'                    p_file_name         => f.name,',
'                    p_skip_rows         => 1',
'                )) p',
'                WHERE f.name = :P91_FILE',
'            ) ',
'            WHERE company = rec.company ',
'              AND directorate = rec.directorate ',
'              AND division = rec.division ',
'              AND department = rec.department;',
'',
'            IF v_count > 1 THEN',
'                v_error_message := ''Semua data dalam satu file upload tidak boleh ada COMPANY, DIRECTORATE, DIVISION, dan DEPARTMENT yang sama.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''COMPANY / DIRECTORATE / DIVISION / DEPARTMENT'', v_error_message);',
'                CONTINUE;',
'            END IF;',
'',
'            SELECT COUNT(*)',
'            INTO v_count',
'            FROM xtd_prtdv_deptlist',
'            WHERE UPPER(company) = UPPER(rec.company)',
'              AND UPPER(directorate) = UPPER(rec.directorate)',
'              AND UPPER(division) = UPPER(rec.division)',
'              AND UPPER(department) = UPPER(rec.department);',
'',
'            IF v_count > 0 THEN',
'                v_error_message := ''Duplikasi data ditemukan: kombinasi COMPANY, DIRECTORATE, DIVISION, dan DEPARTMENT sudah ada di database.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''COMPANY / DIRECTORATE / DIVISION / DEPARTMENT'', v_error_message);',
'                CONTINUE;',
'            END IF;',
'',
'        EXCEPTION',
'            WHEN OTHERS THEN',
'                NULL;',
'        END;',
'    END LOOP;',
'',
'    COMMIT;',
'',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13766220738259536183)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>40783210864645336
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13766327174272278806)
,p_process_sequence=>110
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Validate Duplicates Data (FINAL) rev._1'
,p_static_id=>'validate-duplicates-data-final-rev-2'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_error_message       VARCHAR2(4000);',
'    v_file_name           VARCHAR2(255);',
'    v_count               NUMBER;',
'    v_first_record_found  BOOLEAN := FALSE;',
'    v_valid_dept_count    NUMBER;',
'    ',
'BEGIN',
'    v_file_name := :P91_FILE;',
'    ',
'    -- Validasi kolom yang kosong (COMPANY, DIRECTORATE, DIVISION, DEPARTMENT)',
'    FOR rec IN (',
'        SELECT p.line_number - 1 AS line_number,',
'               p.col001 AS company,',
'               p.col002 AS directorate,',
'               p.col003 AS division,',
'               p.col004 AS department',
'        FROM apex_application_temp_files f',
'        CROSS JOIN TABLE(APEX_DATA_PARSER.PARSE(',
'            p_content           => f.blob_content,',
'            p_file_name         => f.name,',
'            p_skip_rows         => 1',
'        )) p',
'        WHERE f.name = v_file_name',
'    ) LOOP',
'        BEGIN',
'            -- Validasi kolom kosong',
'            IF rec.company IS NULL THEN',
'                v_error_message := ''Kolom COMPANY tidak boleh kosong.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (v_file_name, rec.line_number, ''COMPANY'', v_error_message);',
'            END IF;',
'',
'            IF rec.directorate IS NULL THEN',
'                v_error_message := ''Kolom DIRECTORATE tidak boleh kosong.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (v_file_name, rec.line_number, ''DIRECTORATE'', v_error_message);',
'            END IF;',
'',
'            IF rec.division IS NULL THEN',
'                v_error_message := ''Kolom DIVISION tidak boleh kosong.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (v_file_name, rec.line_number, ''DIVISION'', v_error_message);',
'            END IF;',
'',
'            IF rec.department IS NULL THEN',
'                v_error_message := ''Kolom DEPARTMENT tidak boleh kosong.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (v_file_name, rec.line_number, ''DEPARTMENT'', v_error_message);',
'            END IF;',
'',
'            -- Validasi duplikasi kombinasi data dalam file',
'            SELECT COUNT(*)',
'            INTO v_count',
'            FROM ( ',
'                SELECT p.col001, p.col002, p.col003, p.col004',
'                FROM apex_application_temp_files f',
'                CROSS JOIN TABLE(APEX_DATA_PARSER.PARSE(',
'                    p_content => f.blob_content,',
'                    p_file_name => f.name,',
'                    p_skip_rows => 1',
'                )) p',
'                WHERE f.name = v_file_name',
'                GROUP BY p.col001, p.col002, p.col003, p.col004',
'                HAVING COUNT(*) > 1',
'            );',
'            IF v_count > 0 THEN',
'                v_error_message := ''Kombinasi COMPANY, DIRECTORATE, DIVISION, dan DEPARTMENT tidak boleh ada yang sama di dalam file upload.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (v_file_name, rec.line_number, ''Semua Kolom'', v_error_message);',
'            END IF;',
'',
'            -- Validasi duplikasi dengan data di database',
'            SELECT COUNT(*)',
'            INTO v_valid_dept_count',
'            FROM xtd_prtdv_deptlist',
'            WHERE company = rec.company',
'              AND directorate = rec.directorate',
'              AND division = rec.division',
'              AND department = rec.department;',
'            IF v_valid_dept_count > 0 THEN',
'                v_error_message := ''Kombinasi COMPANY, DIRECTORATE, DIVISION, dan DEPARTMENT sudah ada di database.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (v_file_name, rec.line_number, ''Semua Kolom'', v_error_message);',
'            END IF;',
'',
'        EXCEPTION',
'            WHEN OTHERS THEN',
'                NULL;',
'        END;',
'    END LOOP;',
'    ',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13766220738259536183)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>40783311544645337
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13766327446788278808)
,p_process_sequence=>120
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Validate Duplicates Data (FINAL) rev._1_1'
,p_static_id=>'validate-duplicates-data-final-rev-3'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_error_message       VARCHAR2(4000);',
'    v_count               NUMBER;',
'    v_first_record_found  BOOLEAN := FALSE;',
'    v_valid_dept_count    NUMBER;',
'    ',
'    TYPE t_unique_combos IS TABLE OF VARCHAR2(4000) INDEX BY VARCHAR2(4000);',
'    v_seen_combos         t_unique_combos;',
'BEGIN',
'    ',
'    FOR rec IN (',
'        SELECT p.line_number - 1 AS line_number,',
'               p.col001 AS company,',
'               p.col002 AS directorate,',
'               p.col003 AS division,',
'               p.col004 AS department',
'        FROM apex_application_temp_files f',
'        CROSS JOIN TABLE(APEX_DATA_PARSER.PARSE(',
'            p_content           => f.blob_content,',
'            p_file_name         => f.name,',
'            p_skip_rows         => 1',
'        )) p',
'        WHERE f.name = :P91_FILE',
'    ) LOOP',
'        BEGIN',
'            IF rec.company IS NULL THEN',
'                v_error_message := ''Kolom COMPANY tidak boleh kosong.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''COMPANY'', v_error_message);',
'            END IF;',
'',
'            IF rec.directorate IS NULL THEN',
'                v_error_message := ''Kolom DIRECTORATE tidak boleh kosong.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''DIRECTORATE'', v_error_message);',
'            END IF;',
'',
'            IF rec.division IS NULL THEN',
'                v_error_message := ''Kolom DIVISION tidak boleh kosong.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''DIVISION'', v_error_message);',
'            END IF;',
'',
'            IF rec.department IS NULL THEN',
'                v_error_message := ''Kolom DEPARTMENT tidak boleh kosong.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''DEPARTMENT'', v_error_message);',
'            END IF;',
'            DECLARE',
'                v_combo_key VARCHAR2(4000);',
'            BEGIN',
'                v_combo_key := rec.company || ''|'' || rec.directorate || ''|'' || rec.division || ''|'' || rec.department;',
'',
'                IF v_seen_combos.EXISTS(v_combo_key) THEN',
'                    v_error_message := ''Kombinasi COMPANY, DIRECTORATE, DIVISION, dan DEPARTMENT tidak boleh ada yang sama di dalam file upload.'';',
'                    INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                    VALUES (:P91_FILE, rec.line_number, ''Semua Kolom'', v_error_message);',
'                ELSE',
'                    v_seen_combos(v_combo_key) := ''X'';',
'                END IF;',
'            END;',
'',
'            SELECT COUNT(*)',
'            INTO v_valid_dept_count',
'            FROM xtd_prtdv_deptlist',
'            WHERE UPPER(company) = UPPER(rec.company)',
'              AND UPPER(directorate) = UPPER(rec.directorate)',
'              AND UPPER(division) = UPPER(rec.division)',
'              AND UPPER(department) = UPPER(rec.department);',
'            IF v_valid_dept_count > 0 THEN',
'                v_error_message := ''Kombinasi COMPANY, DIRECTORATE, DIVISION, dan DEPARTMENT sudah ada di database.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''Semua Kolom'', v_error_message);',
'            END IF;',
'',
'        EXCEPTION',
'            WHEN OTHERS THEN',
'                NULL;',
'        END;',
'    END LOOP;',
'    ',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13766220738259536183)
,p_internal_uid=>40783584060645339
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13766325936389278793)
,p_process_sequence=>70
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Validate Duplicates Data (gajadi)'
,p_static_id=>'validate-duplicates-data-gajadi'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_error_message       VARCHAR2(4000);',
'    v_count               NUMBER;',
'    ',
'    TYPE file_data_type IS TABLE OF VARCHAR2(255) INDEX BY VARCHAR2(255);',
'    v_file_data file_data_type;',
'',
'BEGIN',
'    FOR rec IN (',
'        SELECT p.line_number - 1 AS line_number,',
'               p.col001 AS company,',
'               p.col002 AS directorate,',
'               p.col003 AS division,',
'               p.col004 AS department',
'        FROM apex_application_temp_files f',
'        CROSS JOIN TABLE(APEX_DATA_PARSER.PARSE(',
'            p_content           => f.blob_content,',
'            p_file_name         => f.name,',
'            p_skip_rows         => 1',
'        )) p',
'        WHERE f.name = :P91_FILE',
'    ) LOOP',
'        BEGIN',
'            IF rec.company IS NULL THEN',
'                v_error_message := ''Kolom COMPANY tidak boleh kosong.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''COMPANY'', v_error_message);',
'                CONTINUE;',
'            ELSIF rec.directorate IS NULL THEN',
'                v_error_message := ''Kolom DIRECTORATE tidak boleh kosong.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''DIRECTORATE'', v_error_message);',
'                CONTINUE;',
'            ELSIF rec.division IS NULL THEN',
'                v_error_message := ''Kolom DIVISION tidak boleh kosong.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''DIVISION'', v_error_message);',
'                CONTINUE;',
'            ELSIF rec.department IS NULL THEN',
'                v_error_message := ''Kolom DEPARTMENT tidak boleh kosong.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''DEPARTMENT'', v_error_message);',
'                CONTINUE;',
'            END IF;',
'',
'            -- Cek apakah COMPANY sudah ada di tabel XTD_PRTDV_COMPANY',
'            SELECT COUNT(*)',
'            INTO v_count',
'            FROM xtd_prtdv_company',
'            WHERE company_name = rec.company;',
'',
'            IF v_count > 0 THEN',
'                v_error_message := ''Duplikasi data ditemukan: COMPANY "'' || rec.company || ''" sudah ada di tabel XTD_PRTDV_COMPANY.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''COMPANY'', v_error_message);',
'                CONTINUE;',
'            END IF;',
'',
'            -- Cek apakah DIRECTORATE sudah ada di tabel XTD_PRTDV_DIRECTORATE',
'            SELECT COUNT(*)',
'            INTO v_count',
'            FROM xtd_prtdv_directorate',
'            WHERE directorate = rec.directorate;',
'',
'            IF v_count > 0 THEN',
'                v_error_message := ''Duplikasi data ditemukan: DIRECTORATE "'' || rec.directorate || ''" sudah ada di tabel XTD_PRTDV_DIRECTORATE.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''DIRECTORATE'', v_error_message);',
'                CONTINUE;',
'            END IF;',
'',
'            -- Cek apakah DIVISION sudah ada di tabel XTD_PRTDV_DIVISION',
'            SELECT COUNT(*)',
'            INTO v_count',
'            FROM xtd_prtdv_division',
'            WHERE division = rec.division;',
'',
'            IF v_count > 0 THEN',
'                v_error_message := ''Duplikasi data ditemukan: DIVISION "'' || rec.division || ''" sudah ada di tabel XTD_PRTDV_DIVISION.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''DIVISION'', v_error_message);',
'                CONTINUE;',
'            END IF;',
'',
'            -- Cek apakah DEPARTMENT sudah ada di tabel XTD_PRTDV_DEPARTMENT',
'            SELECT COUNT(*)',
'            INTO v_count',
'            FROM xtd_prtdv_department',
'            WHERE department = rec.department;',
'',
'            IF v_count > 0 THEN',
'                v_error_message := ''Duplikasi data ditemukan: DEPARTMENT "'' || rec.department || ''" sudah ada di tabel XTD_PRTDV_DEPARTMENT.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''DEPARTMENT'', v_error_message);',
'                CONTINUE;',
'            END IF;',
'',
'            IF v_file_data.EXISTS(rec.company || rec.directorate || rec.division || rec.department) THEN',
'                v_error_message := ''Semua data dalam satu file upload tidak boleh ada kombinasi COMPANY, DIRECTORATE, DIVISION, dan DEPARTMENT yang sama.'';',
'                INSERT INTO xtd_prtdv_file_processing_errors (file_name, line_number, column_name, error_message)',
'                VALUES (:P91_FILE, rec.line_number, ''COMPANY / DIRECTORATE / DIVISION / DEPARTMENT'', v_error_message);',
'            ELSE',
'                v_file_data(rec.company || rec.directorate || rec.division || rec.department) := ''Tersedia'';',
'            END IF;',
'',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                NULL;',
'            WHEN OTHERS THEN',
'                NULL;',
'        END;',
'    END LOOP;',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13766220738259536183)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>40782073661645324
);
wwv_flow_imp.component_end;
end;
/
