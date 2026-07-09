prompt --application/pages/page_00007
begin
--   Manifest
--     PAGE: 00007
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
 p_id=>7
,p_name=>'Risk Data Load'
,p_alias=>'RISK-DATA-LOAD2'
,p_step_title=>'Risk Data Load'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/* ----------------------------------------------------------------------- */',
'',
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
 p_id=>wwv_flow_imp.id(109364396677676006767)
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
 p_id=>wwv_flow_imp.id(13814877488347655491)
,p_plug_name=>'Button Bar'
,p_static_id=>'button-bar'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--noUI'
,p_plug_template=>wwv_flow_imp.id(109357785782160419748)
,p_plug_display_sequence=>90
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NULL'
,p_plug_display_when_condition=>'P7_FILE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13816687278344344757)
,p_plug_name=>'Button Bar'
,p_static_id=>'button-bar-2'
,p_region_name=>'button_bar_region'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--noUI'
,p_plug_template=>wwv_flow_imp.id(109357785782160419748)
,p_plug_display_sequence=>110
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P7_FILE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109364397328867006770)
,p_plug_name=>'Button Bar'
,p_static_id=>'button-bar-3'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--noUI'
,p_plug_template=>wwv_flow_imp.id(109357785782160419748)
,p_plug_display_sequence=>120
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P7_FILE'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109364399349869006772)
,p_plug_name=>'Data Source'
,p_static_id=>'data-source'
,p_region_template_options=>'#DEFAULT#:t-Region--hideHeader:t-Region--noUI:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>130
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13814906145635719231)
,p_plug_name=>'Error Rows'
,p_static_id=>'error-rows'
,p_region_name=>'error_rows'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>180
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P7_FILE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13814906292300719232)
,p_plug_name=>'Error Rows'
,p_static_id=>'error-rows-2'
,p_parent_plug_id=>wwv_flow_imp.id(13814906145635719231)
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
'FROM XTD_PRTDV_RR_FILE_PROCESSING_ERRORS',
'WHERE 1=1 ',
'AND file_name = (SELECT filename FROM apex_application_temp_files WHERE name = :P7_FILE)',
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
 p_id=>wwv_flow_imp.id(13814906412796719233)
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
,p_internal_uid=>89362550069085764
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13814906618498719236)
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
 p_id=>wwv_flow_imp.id(13814906795323719237)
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
 p_id=>wwv_flow_imp.id(13814906446701719234)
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
 p_id=>wwv_flow_imp.id(13814906528320719235)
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
 p_id=>wwv_flow_imp.id(13814929490908264378)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'406994'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'FILE_NAME:LINE_NUMBER:COLUMN_NAME:ERROR_MESSAGE'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13814887464257711278)
,p_plug_name=>'File Columns'
,p_static_id=>'file-columns'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>160
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P7_FILE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13814986773665453829)
,p_plug_name=>'File Columns'
,p_static_id=>'file-columns-2'
,p_parent_plug_id=>wwv_flow_imp.id(13814887464257711278)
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
 p_id=>wwv_flow_imp.id(13814988023816453841)
,p_plug_name=>'File Columns'
,p_static_id=>'file-columns-3'
,p_parent_plug_id=>wwv_flow_imp.id(13814887464257711278)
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
'    WHERE f.name = :P7_FILE',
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
 p_id=>wwv_flow_imp.id(13814988060606453842)
,p_max_row_count=>'1000000'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>89444197878820373
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13814988249139453843)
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
 p_id=>wwv_flow_imp.id(13814988335488453844)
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
 p_id=>wwv_flow_imp.id(13814988383289453845)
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
 p_id=>wwv_flow_imp.id(13814988489075453846)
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
 p_id=>wwv_flow_imp.id(13815006100850715109)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'407991'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'COLUMN_ID:COLUMN_NAME:DATA_TYPE:FORMAT_MASK'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13814890172062715041)
,p_plug_name=>'File Content'
,p_static_id=>'file-content'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>170
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P7_FILE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13814997220864457670)
,p_plug_name=>'File Rows Contained'
,p_static_id=>'file-rows-contained'
,p_parent_plug_id=>wwv_flow_imp.id(13814890172062715041)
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
'                  p_xlsx_sheet_name   => CASE WHEN :P7_XLSX_WORKSHEET IS NOT NULL THEN :P7_XLSX_WORKSHEET END,',
'                  p_file_profile      => apex_data_loading.get_file_profile(p_static_id => ''risk_owner_list_data_load''),',
'                  p_max_rows          => 500)) p',
'LEFT JOIN XTD_PRTDV_FILE_PROCESSING_ERRORS e ',
'    ON e.line_number = p.line_number - 1',
'    AND e.file_name = :P7_FILE ',
'WHERE f.name = :P7_FILE',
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
 p_id=>wwv_flow_imp.id(13814997337151457671)
,p_max_row_count=>'1000000'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>89453474423824202
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13816352376105362423)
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
 p_id=>wwv_flow_imp.id(13816352927273362429)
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
 p_id=>wwv_flow_imp.id(13816353234311362432)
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
 p_id=>wwv_flow_imp.id(13816352625500362426)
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
 p_id=>wwv_flow_imp.id(13816353556823362435)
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
 p_id=>wwv_flow_imp.id(13816353867501362438)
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
 p_id=>wwv_flow_imp.id(13816352499561362424)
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
 p_id=>wwv_flow_imp.id(13816353368048362433)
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
 p_id=>wwv_flow_imp.id(13816353678700362436)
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
 p_id=>wwv_flow_imp.id(13816352582014362425)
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
 p_id=>wwv_flow_imp.id(13816353435267362434)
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
 p_id=>wwv_flow_imp.id(13816353805573362437)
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
 p_id=>wwv_flow_imp.id(13816352863626362428)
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
 p_id=>wwv_flow_imp.id(13816352229116362422)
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
 p_id=>wwv_flow_imp.id(13816352800116362427)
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
 p_id=>wwv_flow_imp.id(13816353107952362430)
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
 p_id=>wwv_flow_imp.id(13816353178341362431)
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
 p_id=>wwv_flow_imp.id(13816690317817235786)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'424777'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'LINE_NUMBER:COMPANY:DIRECTORATE:DIVISION:DEPARTMENT:PROCESS_FLAG:ERROR_DESCRIPTION:COMPANY_BG_COLOR:PROCESS_FLAG_BG_COLOR:PROCESS_FLAG_TEXT_COLOR:COMPANY_TEXT_COLOR:DIRECTORATE_BG_COLOR:DIVISION_BG_COLOR:DEPARTMENT_BG_COLOR:DIRECTORATE_TEXT_COLOR:DIV'
||'ISION_TEXT_COLOR:DEPARTMENT_TEXT_COLOR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13816681472542457861)
,p_plug_name=>'File Rows Contained'
,p_static_id=>'file-rows-contained-2'
,p_parent_plug_id=>wwv_flow_imp.id(13814890172062715041)
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>80
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT p.line_number - 1 AS line_number,',
'       p.col001 AS company,',
'       p.col002 AS period,',
'       p.col003 AS directorate,',
'       p.col004 AS division,',
'       p.col005 AS risk_owner,',
'       p.col006 AS risk_id,',
'       p.col007 AS kpi,',
'       p.col008 AS kpi_activity,',
'    --    p.col009 AS inherent_risk,',
'    --    p.col010 AS inherent_loss_event,',
'    --    p.col011 AS inherent_cause,',
'    --    p.col012 AS inherent_consequences,',
'    --    p.col013 AS inherent_opportunity,',
'',
'       REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col009, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(10)) AS inherent_risk,',
'       REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col010, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(10)) AS inherent_loss_event,',
'       REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col011, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(10)) AS inherent_cause,',
'       REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col012, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(10)) AS inherent_consequences,',
'       REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col013, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(10)) AS inherent_opportunity,',
'',
'       CASE ',
'           WHEN LOWER(p.col014) = ''pihak ketiga'' THEN ''Pihak ketiga''',
'           WHEN INSTR(p.col014, '' '') > 0 THEN INITCAP(REGEXP_REPLACE(REGEXP_REPLACE(p.col014, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''))',
'           ELSE REGEXP_REPLACE(REGEXP_REPLACE(p.col014, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''')',
'       END AS risk_category,',
'                   ',
'       p.col015 AS inherent_impact,',
'       p.col016 AS inherent_likelihood,',
'       p.col017 AS inherent_overall,',
'    --    p.col018 AS inherent_impact_reason,',
'    --    p.col019 AS inherent_likelihood_reason,',
'    --    p.col020 AS inherent_existing_control,',
'',
'       REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col018, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(10)) AS inherent_impact_reason,',
'       REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col019, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(10)) AS inherent_likelihood_reason,',
'       REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col020, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(10)) AS inherent_existing_control,',
'',
'       p.col021 AS residual_impact,',
'       p.col022 AS residual_likelihood,',
'       p.col023 AS residual_overall,',
'       p.col024 AS risk_accepted,',
'    --    p.col025 AS residual_impact_reason,',
'    --    p.col026 AS residual_likelihood_reason,',
'    --    p.col027 AS residual_treatment_plan,',
'       REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col025, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(10)) AS residual_impact_reason,',
'       REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col026, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(10)) AS residual_likelihood_reason,',
'       REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col027, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(10)) AS residual_treatment_plan,',
'       ',
'       p.col028 AS residual_due_date,',
'       p.col029 AS residual_treatment_pic,',
'       p.col030 AS expected_risk_impact,',
'       p.col031 AS expected_risk_likelihood,',
'       p.col032 AS expected_risk_overall,',
'',
'       CASE ',
'           WHEN COUNT(e.line_number) > 0 THEN ''Error''',
'           ELSE ''Success''',
'       END AS process_flag,',
'',
'       LISTAGG(DISTINCT e.error_message, ''; '') WITHIN GROUP (ORDER BY e.error_message) AS error_description,',
'',
'       -- Warna latar belakang untuk kolom yang error',
'       CASE WHEN LISTAGG(DISTINCT e.column_name, ''; '') LIKE ''%COMPANY%'' THEN ''#FF0000'' ELSE NULL END AS COMPANY_bg_color,',
'       CASE WHEN LISTAGG(DISTINCT e.column_name, ''; '') LIKE ''%PERIOD%'' THEN ''#FF0000'' ELSE NULL END AS PERIOD_bg_color,',
'       CASE WHEN LISTAGG(DISTINCT e.column_name, ''; '') LIKE ''%DIRECTORATE%'' THEN ''#FF0000'' ELSE NULL END AS DIRECTORATE_bg_color,',
'       CASE WHEN LISTAGG(DISTINCT e.column_name, ''; '') LIKE ''%DIVISION%'' THEN ''#FF0000'' ELSE NULL END AS DIVISION_bg_color,',
'       CASE WHEN LISTAGG(DISTINCT e.column_name, ''; '') LIKE ''%RISK_OWNER%'' THEN ''#FF0000'' ELSE NULL END AS RISK_OWNER_bg_color,',
'       CASE WHEN LISTAGG(DISTINCT e.column_name, ''; '') LIKE ''%RISK_ID%'' THEN ''#FF0000'' ELSE NULL END AS RISK_ID_bg_color,',
'       CASE WHEN LISTAGG(DISTINCT e.column_name, ''; '') LIKE ''%INHERENT_LOSS_EVENT%'' THEN ''#FF0000'' ELSE NULL END AS INHERENT_LOSS_EVENT_bg_color,',
'       CASE WHEN LISTAGG(DISTINCT e.column_name, ''; '') LIKE ''%RISK_CATEGORY%'' THEN ''#FF0000'' ELSE NULL END AS RISK_CATEGORY_bg_color,',
'',
'       -- Warna teks untuk kolom yang error',
'       CASE WHEN LISTAGG(DISTINCT e.column_name, ''; '') LIKE ''%COMPANY%'' THEN ''#FFFFFF'' ELSE NULL END AS COMPANY_text_color,',
'       CASE WHEN LISTAGG(DISTINCT e.column_name, ''; '') LIKE ''%PERIOD%'' THEN ''#FFFFFF'' ELSE NULL END AS PERIOD_text_color,',
'       CASE WHEN LISTAGG(DISTINCT e.column_name, ''; '') LIKE ''%DIRECTORATE%'' THEN ''#FFFFFF'' ELSE NULL END AS DIRECTORATE_text_color,',
'       CASE WHEN LISTAGG(DISTINCT e.column_name, ''; '') LIKE ''%DIVISION%'' THEN ''#FFFFFF'' ELSE NULL END AS DIVISION_text_color,',
'       CASE WHEN LISTAGG(DISTINCT e.column_name, ''; '') LIKE ''%RISK_OWNER%'' THEN ''#FFFFFF'' ELSE NULL END AS RISK_OWNER_text_color,',
'       CASE WHEN LISTAGG(DISTINCT e.column_name, ''; '') LIKE ''%RISK_ID%'' THEN ''#FFFFFF'' ELSE NULL END AS RISK_ID_text_color,',
'       CASE WHEN LISTAGG(DISTINCT e.column_name, ''; '') LIKE ''%INHERENT_LOSS_EVENT%'' THEN ''#FFFFFF'' ELSE NULL END AS INHERENT_LOSS_EVENT_text_color,',
'       CASE WHEN LISTAGG(DISTINCT e.column_name, ''; '') LIKE ''%RISK_CATEGORY%'' THEN ''#FFFFFF'' ELSE NULL END AS RISK_CATEGORY_text_color,',
'',
'       -- Warna latar belakang dan teks untuk process_flag',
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
'                  p_skip_rows         => 1,',
'                  p_xlsx_sheet_name   => CASE WHEN :P7_XLSX_WORKSHEET IS NOT NULL THEN :P7_XLSX_WORKSHEET END,',
'                  p_file_profile      => apex_data_loading.get_file_profile(p_static_id => ''risk_data_load''),',
'                  p_max_rows          => 500)) p',
'LEFT JOIN XTD_PRTDV_RR_FILE_PROCESSING_ERRORS e ',
'    ON e.line_number = p.line_number - 1',
'    AND e.file_name = (SELECT filename FROM apex_application_temp_files WHERE name = :P7_FILE)',
'WHERE f.name = :P7_FILE',
'  AND p.line_number > 1',
'GROUP BY p.line_number,',
'         p.col001,',
'         p.col002,',
'         p.col003,',
'         p.col004,',
'         p.col005,',
'         p.col006,',
'         p.col007,',
'         p.col008,',
'         p.col009,',
'         p.col010,',
'         p.col011,',
'         p.col012,',
'         p.col013,',
'         p.col014,',
'         p.col015,',
'         p.col016,',
'         p.col017,',
'         p.col018,',
'         p.col019,',
'         p.col020,',
'         p.col021,',
'         p.col022,',
'         p.col023,',
'         p.col024,',
'         p.col025,',
'         p.col026,',
'         p.col027,',
'         p.col028,',
'         p.col029,',
'         p.col030,',
'         p.col031,',
'         p.col032',
'ORDER BY p.line_number;'))
,p_plug_source_type=>'NATIVE_IR'
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P7_FILE'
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
 p_id=>wwv_flow_imp.id(13816681580241457862)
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
,p_internal_uid=>91137717513824393
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13816681758338457864)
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
 p_id=>wwv_flow_imp.id(13816693413384360235)
,p_db_column_name=>'COMPANY_BG_COLOR'
,p_display_order=>500
,p_column_identifier=>'U'
,p_column_label=>'Company Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13816693785595360239)
,p_db_column_name=>'COMPANY_TEXT_COLOR'
,p_display_order=>530
,p_column_identifier=>'Y'
,p_column_label=>'Company Text Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13816681877763457865)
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
 p_id=>wwv_flow_imp.id(13816693445535360236)
,p_db_column_name=>'DIRECTORATE_BG_COLOR'
,p_display_order=>510
,p_column_identifier=>'V'
,p_column_label=>'Directorate Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13816693815072360240)
,p_db_column_name=>'DIRECTORATE_TEXT_COLOR'
,p_display_order=>540
,p_column_identifier=>'Z'
,p_column_label=>'Directorate Text Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13816681925766457866)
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
 p_id=>wwv_flow_imp.id(13816693536012360237)
,p_db_column_name=>'DIVISION_BG_COLOR'
,p_display_order=>520
,p_column_identifier=>'W'
,p_column_label=>'Division Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13816693947204360241)
,p_db_column_name=>'DIVISION_TEXT_COLOR'
,p_display_order=>550
,p_column_identifier=>'AA'
,p_column_label=>'Division Text Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13816694382458360245)
,p_db_column_name=>'ERROR_DESCRIPTION'
,p_display_order=>80
,p_column_identifier=>'AE'
,p_column_label=>'Error Description'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774692620518072475)
,p_db_column_name=>'EXPECTED_RISK_IMPACT'
,p_display_order=>450
,p_column_identifier=>'BF'
,p_column_label=>'Expected Risk Impact'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774692725965072476)
,p_db_column_name=>'EXPECTED_RISK_LIKELIHOOD'
,p_display_order=>460
,p_column_identifier=>'BG'
,p_column_label=>'Expected Risk Likelihood'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774692765382072477)
,p_db_column_name=>'EXPECTED_RISK_OVERALL'
,p_display_order=>470
,p_column_identifier=>'BH'
,p_column_label=>'Expected Risk Overall'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774254999280122606)
,p_db_column_name=>'INHERENT_CAUSE'
,p_display_order=>260
,p_column_identifier=>'AM'
,p_column_label=>'Cause'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774255120332122607)
,p_db_column_name=>'INHERENT_CONSEQUENCES'
,p_display_order=>270
,p_column_identifier=>'AN'
,p_column_label=>'Consequences'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774255958356122615)
,p_db_column_name=>'INHERENT_EXISTING_CONTROL'
,p_display_order=>350
,p_column_identifier=>'AV'
,p_column_label=>'Existing Control'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774255409143122610)
,p_db_column_name=>'INHERENT_IMPACT'
,p_display_order=>300
,p_column_identifier=>'AQ'
,p_column_label=>'Inherent Impact'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774255707058122613)
,p_db_column_name=>'INHERENT_IMPACT_REASON'
,p_display_order=>330
,p_column_identifier=>'AT'
,p_column_label=>'Inherent Impact Reason'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774255511238122611)
,p_db_column_name=>'INHERENT_LIKELIHOOD'
,p_display_order=>310
,p_column_identifier=>'AR'
,p_column_label=>'Inherent Likelihood'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774255789089122614)
,p_db_column_name=>'INHERENT_LIKELIHOOD_REASON'
,p_display_order=>340
,p_column_identifier=>'AU'
,p_column_label=>'Inherent Likelihood Reason'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774254892569122605)
,p_db_column_name=>'INHERENT_LOSS_EVENT'
,p_display_order=>250
,p_column_identifier=>'AL'
,p_column_label=>'Risk/Loss Event/Issue'
,p_column_html_expression=>'<span style="background-color: #INHERENT_LOSS_EVENT_BG_COLOR#; color: #INHERENT_LOSS_EVENT_TEXT_COLOR#; padding-right: 5px; padding-left: 5px;">#INHERENT_LOSS_EVENT#</span>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774693303338072482)
,p_db_column_name=>'INHERENT_LOSS_EVENT_BG_COLOR'
,p_display_order=>610
,p_column_identifier=>'BM'
,p_column_label=>'Inherent Loss Event Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774693724903072486)
,p_db_column_name=>'INHERENT_LOSS_EVENT_TEXT_COLOR'
,p_display_order=>650
,p_column_identifier=>'BQ'
,p_column_label=>'Inherent Loss Event Text Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774255178610122608)
,p_db_column_name=>'INHERENT_OPPORTUNITY'
,p_display_order=>280
,p_column_identifier=>'AO'
,p_column_label=>'Opportunity'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774255620494122612)
,p_db_column_name=>'INHERENT_OVERALL'
,p_display_order=>320
,p_column_identifier=>'AS'
,p_column_label=>'Inherent Overall'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774254843880122604)
,p_db_column_name=>'INHERENT_RISK'
,p_display_order=>240
,p_column_identifier=>'AK'
,p_column_label=>'What Could go Wrong?'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774254616157122602)
,p_db_column_name=>'KPI'
,p_display_order=>220
,p_column_identifier=>'AI'
,p_column_label=>'KPI'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774254671548122603)
,p_db_column_name=>'KPI_ACTIVITY'
,p_display_order=>230
,p_column_identifier=>'AJ'
,p_column_label=>'Activity'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13816681667020457863)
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
 p_id=>wwv_flow_imp.id(13774254267294122599)
,p_db_column_name=>'PERIOD'
,p_display_order=>190
,p_column_identifier=>'AF'
,p_column_label=>'Period'
,p_column_html_expression=>'<span style="background-color: #PERIOD_BG_COLOR#; color: #PERIOD_TEXT_COLOR#; padding-right: 5px; padding-left: 5px;">#PERIOD#</span>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774693096827072480)
,p_db_column_name=>'PERIOD_BG_COLOR'
,p_display_order=>590
,p_column_identifier=>'BK'
,p_column_label=>'Period Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774693490489072484)
,p_db_column_name=>'PERIOD_TEXT_COLOR'
,p_display_order=>630
,p_column_identifier=>'BO'
,p_column_label=>'Period Text Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13816682133266457868)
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
 p_id=>wwv_flow_imp.id(13816694191315360243)
,p_db_column_name=>'PROCESS_FLAG_BG_COLOR'
,p_display_order=>480
,p_column_identifier=>'AC'
,p_column_label=>'Process Flag Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13816694269379360244)
,p_db_column_name=>'PROCESS_FLAG_TEXT_COLOR'
,p_display_order=>490
,p_column_identifier=>'AD'
,p_column_label=>'Process Flag Text Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774692437775072473)
,p_db_column_name=>'RESIDUAL_DUE_DATE'
,p_display_order=>430
,p_column_identifier=>'BD'
,p_column_label=>'Due Date'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774256027887122616)
,p_db_column_name=>'RESIDUAL_IMPACT'
,p_display_order=>360
,p_column_identifier=>'AW'
,p_column_label=>'Residual Impact'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774692098423072470)
,p_db_column_name=>'RESIDUAL_IMPACT_REASON'
,p_display_order=>400
,p_column_identifier=>'BA'
,p_column_label=>'Residual Impact Reason'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774256084985122617)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD'
,p_display_order=>370
,p_column_identifier=>'AX'
,p_column_label=>'Residual Likelihood'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774692247602072471)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD_REASON'
,p_display_order=>410
,p_column_identifier=>'BB'
,p_column_label=>'Residual Likelihood Reason'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774256242011122618)
,p_db_column_name=>'RESIDUAL_OVERALL'
,p_display_order=>380
,p_column_identifier=>'AY'
,p_column_label=>'Residual Overall'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774692508017072474)
,p_db_column_name=>'RESIDUAL_TREATMENT_PIC'
,p_display_order=>440
,p_column_identifier=>'BE'
,p_column_label=>'PIC'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774692350976072472)
,p_db_column_name=>'RESIDUAL_TREATMENT_PLAN'
,p_display_order=>420
,p_column_identifier=>'BC'
,p_column_label=>'Treatment Plan'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774256333545122619)
,p_db_column_name=>'RISK_ACCEPTED'
,p_display_order=>390
,p_column_identifier=>'AZ'
,p_column_label=>'Risk Accepted?'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774255320839122609)
,p_db_column_name=>'RISK_CATEGORY'
,p_display_order=>290
,p_column_identifier=>'AP'
,p_column_label=>'Risk Category'
,p_column_html_expression=>'<span style="background-color: #RISK_CATEGORY_BG_COLOR#; color: #RISK_CATEGORY_TEXT_COLOR#; padding-right: 5px; padding-left: 5px;">#RISK_CATEGORY#</span>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774693457756072483)
,p_db_column_name=>'RISK_CATEGORY_BG_COLOR'
,p_display_order=>620
,p_column_identifier=>'BN'
,p_column_label=>'Risk Category Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774693787007072487)
,p_db_column_name=>'RISK_CATEGORY_TEXT_COLOR'
,p_display_order=>660
,p_column_identifier=>'BR'
,p_column_label=>'Risk Category Text Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774254541389122601)
,p_db_column_name=>'RISK_ID'
,p_display_order=>210
,p_column_identifier=>'AH'
,p_column_label=>'Risk ID'
,p_column_html_expression=>'<span style="background-color: #RISK_ID_BG_COLOR#; color: #RISK_ID_TEXT_COLOR#; padding-right: 5px; padding-left: 5px;">#RISK_ID#</span>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774693178105072481)
,p_db_column_name=>'RISK_ID_BG_COLOR'
,p_display_order=>600
,p_column_identifier=>'BL'
,p_column_label=>'Risk Id Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774693658412072485)
,p_db_column_name=>'RISK_ID_TEXT_COLOR'
,p_display_order=>640
,p_column_identifier=>'BP'
,p_column_label=>'Risk Id Text Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774254451138122600)
,p_db_column_name=>'RISK_OWNER'
,p_display_order=>200
,p_column_identifier=>'AG'
,p_column_label=>'Risk Owner'
,p_column_html_expression=>'<span style="background-color: #RISK_OWNER_BG_COLOR#; color: #RISK_OWNER_TEXT_COLOR#; padding-right: 5px; padding-left: 5px; white-space: normal; overflow: hidden; text-overflow: ellipsis; width: auto; min-width: 100px;">#RISK_OWNER#</span>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_static_id=>'RISK_OWNER_COL'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774692951125072478)
,p_db_column_name=>'RISK_OWNER_BG_COLOR'
,p_display_order=>570
,p_column_identifier=>'BI'
,p_column_label=>'Risk Owner Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774693041469072479)
,p_db_column_name=>'RISK_OWNER_TEXT_COLOR'
,p_display_order=>580
,p_column_identifier=>'BJ'
,p_column_label=>'Risk Owner Text Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(13816707195973438766)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'424945'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'PROCESS_FLAG:LINE_NUMBER:ERROR_DESCRIPTION:COMPANY:PERIOD:DIRECTORATE:DIVISION:RISK_OWNER:RISK_ID:KPI:KPI_ACTIVITY:INHERENT_RISK:INHERENT_LOSS_EVENT:INHERENT_CAUSE:INHERENT_CONSEQUENCES:INHERENT_OPPORTUNITY:RISK_CATEGORY:INHERENT_IMPACT:INHERENT_LIKE'
||'LIHOOD:INHERENT_OVERALL:INHERENT_IMPACT_REASON:INHERENT_LIKELIHOOD_REASON:INHERENT_EXISTING_CONTROL:RESIDUAL_IMPACT:RESIDUAL_LIKELIHOOD:RESIDUAL_OVERALL:RISK_ACCEPTED:RESIDUAL_IMPACT_REASON:RESIDUAL_LIKELIHOOD_REASON:RESIDUAL_TREATMENT_PLAN:RESIDUAL_'
||'DUE_DATE:RESIDUAL_TREATMENT_PIC:EXPECTED_RISK_IMPACT:EXPECTED_RISK_LIKELIHOOD:EXPECTED_RISK_OVERALL'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109453714545018489297)
,p_plug_name=>'File Rows Contained'
,p_static_id=>'file-rows-contained-3'
,p_parent_plug_id=>wwv_flow_imp.id(13814890172062715041)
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
'                  p_xlsx_sheet_name   => CASE WHEN :P7_XLSX_WORKSHEET IS NOT NULL THEN :P7_XLSX_WORKSHEET END,',
'                  p_file_profile      => apex_data_loading.get_file_profile(p_static_id => ''risk_owner_list_data_load''),',
'                  p_max_rows          => 500)) p',
'LEFT JOIN XTD_PRTDV_FILE_PROCESSING_ERRORS e ',
'    ON e.line_number = p.line_number - 1',
'    AND e.file_name = :P7_FILE ',
'WHERE f.name = :P7_FILE',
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
 p_id=>wwv_flow_imp.id(13814892338379715063)
,p_max_row_count=>'1000000'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>89348475652081594
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13814892560156715065)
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
 p_id=>wwv_flow_imp.id(13814994221216457640)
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
 p_id=>wwv_flow_imp.id(13814995102455457648)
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
 p_id=>wwv_flow_imp.id(13814892889350715068)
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
 p_id=>wwv_flow_imp.id(13814995343160457651)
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
 p_id=>wwv_flow_imp.id(13814995694384457654)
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
 p_id=>wwv_flow_imp.id(13814892653913715066)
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
 p_id=>wwv_flow_imp.id(13814995183603457649)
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
 p_id=>wwv_flow_imp.id(13814995423883457652)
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
 p_id=>wwv_flow_imp.id(13814892731802715067)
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
 p_id=>wwv_flow_imp.id(13814995298182457650)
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
 p_id=>wwv_flow_imp.id(13814995606772457653)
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
 p_id=>wwv_flow_imp.id(13814893070544715070)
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
 p_id=>wwv_flow_imp.id(13814892506608715064)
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
 p_id=>wwv_flow_imp.id(13814892990864715069)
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
 p_id=>wwv_flow_imp.id(13814994852066457646)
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
 p_id=>wwv_flow_imp.id(13814995003332457647)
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
 p_id=>wwv_flow_imp.id(13815012269977718909)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'407996'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_display_rows=>10
,p_report_columns=>'LINE_NUMBER:COMPANY:DIRECTORATE:DIVISION:DEPARTMENT:PROCESS_FLAG:ERROR_DESCRIPTION:COMPANY_BG_COLOR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109364401794853006777)
,p_plug_name=>'Loaded File'
,p_static_id=>'loaded-file'
,p_parent_plug_id=>wwv_flow_imp.id(109364399349869006772)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P7_FILE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13816681944688288865)
,p_plug_name=>'New Upload?'
,p_static_id=>'new-upload'
,p_region_name=>'new_upload_or_revision'
,p_parent_plug_id=>wwv_flow_imp.id(109364399718758006772)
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
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(109364404736160006780)
,p_name=>'Preview'
,p_static_id=>'preview'
,p_parent_plug_id=>wwv_flow_imp.id(13814890172062715041)
,p_template=>wwv_flow_imp.id(109357849561490419783)
,p_display_sequence=>70
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--staticRowColors:t-Report--rowHighlight:t-Report--horizontalBorders:t-Report--hideNoPagination'
,p_display_point=>'SUB_REGIONS'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.line_number,',
'       p.col001, p.col002, p.col003, p.col004, p.col005, p.col006, p.col007, p.col008, p.col009, p.col010',
'       -- add more columns (col011 to col300) here.',
'  from apex_application_temp_files f, ',
'       table( apex_data_parser.parse(',
'                  p_content           => f.blob_content,',
'                  p_file_name         => f.filename,',
'                  p_xlsx_sheet_name   => case when :P7_XLSX_WORKSHEET is not null then :P7_XLSX_WORKSHEET end,',
'                  p_file_profile      => apex_data_loading.get_file_profile( p_static_id => ''risk_data_load'' ),',
'                  p_max_rows          => 100 ) ) p',
' where f.name = :P7_FILE'))
,p_display_when_condition=>'P7_FILE'
,p_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(109357887728545419807)
,p_query_headings_type=>'NO_HEADINGS'
,p_query_num_rows=>50
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'no data found'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_query_row_count_max=>500
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364405536100006786)
,p_query_column_id=>2
,p_column_alias=>'COL001'
,p_column_display_sequence=>2
,p_column_heading=>'Col001'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364405903121006787)
,p_query_column_id=>3
,p_column_alias=>'COL002'
,p_column_display_sequence=>3
,p_column_heading=>'Col002'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364406350786006787)
,p_query_column_id=>4
,p_column_alias=>'COL003'
,p_column_display_sequence=>4
,p_column_heading=>'Col003'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364406758504006789)
,p_query_column_id=>5
,p_column_alias=>'COL004'
,p_column_display_sequence=>5
,p_column_heading=>'Col004'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364407122173006790)
,p_query_column_id=>6
,p_column_alias=>'COL005'
,p_column_display_sequence=>6
,p_column_heading=>'Col005'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364407573269006790)
,p_query_column_id=>7
,p_column_alias=>'COL006'
,p_column_display_sequence=>7
,p_column_heading=>'Col006'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364407977226006790)
,p_query_column_id=>8
,p_column_alias=>'COL007'
,p_column_display_sequence=>8
,p_column_heading=>'Col007'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364408311388006791)
,p_query_column_id=>9
,p_column_alias=>'COL008'
,p_column_display_sequence=>9
,p_column_heading=>'Col008'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364408751064006791)
,p_query_column_id=>10
,p_column_alias=>'COL009'
,p_column_display_sequence=>10
,p_column_heading=>'Col009'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364409106390006791)
,p_query_column_id=>11
,p_column_alias=>'COL010'
,p_column_display_sequence=>11
,p_column_heading=>'Col010'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364405088050006786)
,p_query_column_id=>1
,p_column_alias=>'LINE_NUMBER'
,p_column_display_sequence=>1
,p_column_heading=>'Line Number'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13814988736681422712)
,p_plug_name=>'Row(s) Descriptions'
,p_static_id=>'row-s-descriptions'
,p_region_template_options=>'#DEFAULT#:t-Region--hideHeader:t-Region--scrollBody:margin-top-md'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>100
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
'    WHERE f.name = :P7_FILE',
'    AND p.line_number > 1;',
'',
'    -- Error Rows Count',
'    SELECT COUNT(DISTINCT line_number)',
'    INTO l_error_count',
'    FROM XTD_PRTDV_RR_FILE_PROCESSING_ERRORS r',
'    WHERE file_name = (SELECT filename FROM apex_application_temp_files WHERE name = :P7_FILE);',
'',
'    -- Success Rows Count (Total Rows Count - Error Rows Count)',
'    l_success_count := l_count - l_error_count;',
'',
'    IF :P7_STATUS = ''SUCCESS'' THEN',
'        l_status_style := ''style="background-color: green; color: white; padding-right: 5px; padding-left: 5px;"'';',
'    ELSIF :P7_STATUS = ''FAILED'' THEN',
'        l_status_style := ''style="background-color: red; color: white; padding-right: 5px; padding-left: 5px;"'';',
'    ELSE',
'        l_status_style := '''';  ',
'    END IF;',
'',
'    HTP.PRINT(''<table>'');',
'',
'    HTP.PRINT(''<tr><td>File Name &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td><td> : </td><td><b>'' || :P7_FILE_NAME || ''</b></td></tr>'');',
'',
'    HTP.PRINT(''<tr><td>Success Rows Count &nbsp;&nbsp;&nbsp;&nbsp;</td><td> : </td><td><b>'' || NVL(l_success_count, ''0'') || '' row(s)'' || ''</b></td></tr>'');',
'',
'    HTP.PRINT(''<tr><td>Error Rows Count &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td><td> : </td><td><b>'' || NVL(l_error_count, ''0'') || '' row(s)'' || ''</b></td></tr>'');',
'',
'    HTP.PRINT(''<tr><td>Total Rows Count &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td><td> : </td><td><b>'' || l_count || '' row(s)'' || ''</b></td></tr>'');',
'',
'    HTP.PRINT(''<tr><td>Total Rows Loaded &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td><td> : </td><td><b>'' || NVL(:P7_LOADED_ROW_COUNT, ''0'') || '' row(s)'' || ''</b></td></tr>'');',
'',
'    HTP.PRINT(''<tr><td>Status &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td><td> : </td><td><b '' || l_status_style || ''>'' || NVL(:P7_STATUS, NULL) || ''</b></td></tr>'');',
'',
'    HTP.PRINT(''</table>'');',
'END;',
''))
,p_plug_source_type=>'NATIVE_PLSQL'
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P7_FILE'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13814884082802707092)
,p_plug_name=>'TABS Region Display'
,p_static_id=>'tabs-region-display'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>150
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
 p_id=>wwv_flow_imp.id(109364399718758006772)
,p_plug_name=>'Upload a File'
,p_static_id=>'upload-a-file'
,p_parent_plug_id=>wwv_flow_imp.id(109364399349869006772)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NULL'
,p_plug_display_when_condition=>'P7_FILE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13774206088236796832)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(13816687278344344757)
,p_button_name=>'BACK'
,p_static_id=>'back'
,p_button_static_id=>'back_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Back to Upload'
,p_button_position=>'PREVIOUS'
,p_button_condition=>'P7_FILE'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13774205665045796831)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(13816687278344344757)
,p_button_name=>'BACK_UPLOAD'
,p_static_id=>'back-upload'
,p_button_static_id=>'back_button'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Back'
,p_button_position=>'PREVIOUS'
,p_button_redirect_url=>'f?p=&APP_ID.:7:&SESSION.::&DEBUG.:CR,91::'
,p_icon_css_classes=>'fa-arrow-left'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109364397786701006771)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109364397328867006770)
,p_button_name=>'CLEAR'
,p_static_id=>'clear'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_image_alt=>'Clear'
,p_button_position=>'NEXT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13774201031477752779)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(13814877488347655491)
,p_button_name=>'Download_Template'
,p_static_id=>'download-template'
,p_button_static_id=>'download_template'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--padRight'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Download Template'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:96:&SESSION.:IR[download_template_risk_register]_XLSX_N:&DEBUG.:::'
,p_icon_css_classes=>'fa-download'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109364398121604006771)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109364397328867006770)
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
 p_id=>wwv_flow_imp.id(13774201422901752780)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(13814877488347655491)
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
 p_id=>wwv_flow_imp.id(13774201783024752780)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(13814877488347655491)
,p_button_name=>'UPLOAD'
,p_static_id=>'upload'
,p_button_static_id=>'upload_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Upload'
,p_button_position=>'NEXT'
,p_button_condition=>':P7_FILE IS NULL'
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'EXPRESSION'
,p_icon_css_classes=>'fa-upload'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(109369235210646649203)
,p_branch_name=>'go to page 26'
,p_branch_action=>'f?p=&APP_ID.:26:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(109364398121604006771)
,p_branch_sequence=>10
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13814989488579453840)
,p_name=>'P7_COL001'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(13814986773665453829)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13814989511710453841)
,p_name=>'P7_COL002'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(13814986773665453829)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13814989663618453842)
,p_name=>'P7_COL003'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(13814986773665453829)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13814989784338453843)
,p_name=>'P7_COL004'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(13814986773665453829)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13814989814280453844)
,p_name=>'P7_COL005'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(13814986773665453829)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13814989928545453845)
,p_name=>'P7_COL006'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(13814986773665453829)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13814990071437453846)
,p_name=>'P7_COL007'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(13814986773665453829)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13814990193356453847)
,p_name=>'P7_COL008'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(13814986773665453829)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13814990233597453848)
,p_name=>'P7_COL009'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(13814986773665453829)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13814990368093453849)
,p_name=>'P7_COL010'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(13814986773665453829)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109364400551918006774)
,p_name=>'P7_ERROR_ROW_COUNT'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(109364399718758006772)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109364400146356006773)
,p_name=>'P7_FILE'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(109364399718758006772)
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
 p_id=>wwv_flow_imp.id(109364402239587006778)
,p_name=>'P7_FILE_NAME'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(109364401794853006777)
,p_item_default=>'Pasted Data'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13774205233984793280)
,p_name=>'P7_INSERT_COUNT'
,p_item_sequence=>50
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13774204955017786570)
,p_name=>'P7_LOADED_ROW_COUNT'
,p_item_sequence=>60
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13774204594730781177)
,p_name=>'P7_STATUS'
,p_item_sequence=>70
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109364403437897006779)
,p_name=>'P7_XLSX_WORKSHEET'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(109364401794853006777)
,p_prompt=>'XLSX Worksheet'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.sheet_display_name,',
'       p.sheet_file_name',
'  from apex_application_temp_files f,',
'       table( apex_data_parser.get_xlsx_worksheets( p_content => f.blob_content ) ) p',
' where f.name = :P7_FILE'))
,p_cHeight=>1
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_sheet_count number;',
'begin',
'    select count(*)',
'      into l_sheet_count',
'      from apex_application_temp_files f,',
'           table( apex_data_parser.get_xlsx_worksheets( p_content => f.blob_content ) ) p',
'     where f.name = :P7_FILE;',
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
 p_id=>wwv_flow_imp.id(109364402778593006778)
,p_computation_sequence=>10
,p_computation_item=>'P7_FILE_NAME'
,p_static_id=>'p7-file-name'
,p_computation_type=>'QUERY'
,p_computation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select filename',
'  from apex_application_temp_files ',
' where name = :P7_FILE'))
,p_compute_when=>'P7_FILE'
,p_compute_when_type=>'ITEM_IS_NOT_NULL'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(109364403137872006778)
,p_validation_name=>'Is valid file type'
,p_static_id=>'is-valid-file-type'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'if apex_data_parser.assert_file_type(',
'       p_file_name => :P7_FILE_NAME,',
'       p_file_type => apex_data_parser.c_file_type_xlsx )',
'then',
'    return true;',
'else',
'    :P7_FILE := null;',
'    return false;',
'end if;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'Invalid file type. Supported file types XLSX.'
,p_associated_item=>wwv_flow_imp.id(109364400146356006773)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13774234760997825680)
,p_name=>'If NEW_UPLOAD Button Clicked'
,p_static_id=>'if-new-upload-button-clicked'
,p_event_sequence=>40
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(13774201422901752780)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13774235584400825681)
,p_event_id=>wwv_flow_imp.id(13774234760997825680)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'N'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(13774201422901752780)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13774236102092825682)
,p_event_id=>wwv_flow_imp.id(13774234760997825680)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P7_DOWNLOAD_CLICKED'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'suppress_change_event', 'Y',
  'type', 'STATIC_ASSIGNMENT',
  'value', 'Y')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13774236588367825682)
,p_event_id=>wwv_flow_imp.id(13774234760997825680)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P7_FILE'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13774235147193825681)
,p_event_id=>wwv_flow_imp.id(13774234760997825680)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_static_id=>'native-show-2'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(13774201783024752780)
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13774232413689820234)
,p_name=>'Page Load'
,p_static_id=>'page-load'
,p_event_sequence=>30
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13774233270335820235)
,p_event_id=>wwv_flow_imp.id(13774232413689820234)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P7_FILE'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13774233808372820236)
,p_event_id=>wwv_flow_imp.id(13774232413689820234)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_static_id=>'native-hide-2'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(13774201783024752780)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13774232852883820235)
,p_event_id=>wwv_flow_imp.id(13774232413689820234)
,p_event_result=>'TRUE'
,p_action_sequence=>50
,p_static_id=>'native-hide-3'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(13774205665045796831)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13774234287219820236)
,p_event_id=>wwv_flow_imp.id(13774232413689820234)
,p_event_result=>'TRUE'
,p_action_sequence=>60
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P7_DOWNLOAD_CLICKED'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'suppress_change_event', 'Y',
  'type', 'STATIC_ASSIGNMENT')).to_clob
,p_wait_for_result=>'Y'
,p_build_option_id=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109364403856619006780)
,p_name=>'Submit worksheet on change'
,p_static_id=>'submit-worksheet-on-change'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P7_XLSX_WORKSHEET'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109364404336400006780)
,p_event_id=>wwv_flow_imp.id(109364403856619006780)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_processing', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109364400899655006776)
,p_name=>'Upload a File'
,p_static_id=>'upload-a-file'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P7_FILE'
,p_condition_element=>'P7_FILE'
,p_triggering_condition_type=>'NOT_NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109364401455966006777)
,p_event_id=>wwv_flow_imp.id(109364400899655006776)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_processing', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109364399072928006772)
,p_process_sequence=>210
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Cache'
,p_static_id=>'clear-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>':REQUEST = ''CLEAR'' or :P7_ERROR_ROW_COUNT = 0'
,p_process_when_type=>'EXPRESSION'
,p_process_when2=>'PLSQL'
,p_internal_uid=>25407286352669412
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13774237051978831354)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Cache (by BACK Button)'
,p_static_id=>'clear-cache-by-back-button'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13774206088236796832)
,p_internal_uid=>48693189251197885
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13774237275555835093)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Cache (by BACK_UPLOAD Button)'
,p_static_id=>'clear-cache-by-back-upload-button'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13774205665045796831)
,p_internal_uid=>48693412828201624
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13774237578086839281)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Delete Recent Errors'
,p_static_id=>'delete-recent-errors'
,p_process_sql_clob=>'DELETE FROM XTD_PRTDV_RR_FILE_PROCESSING_ERRORS;'
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13774201783024752780)
,p_internal_uid=>48693715359205812
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13774202308417756148)
,p_process_sequence=>40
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
'    WHERE name = :P7_FILE;',
'',
'    :P7_FILE_NAME := v_filename;',
'',
'EXCEPTION',
'    WHEN NO_DATA_FOUND THEN',
'        :P7_FILE_NAME := NULL; ',
'    WHEN OTHERS THEN',
'        :P7_FILE_NAME := ''Error: '' || SQLERRM;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>48658445690122679
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109364398592275006772)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_DATA_LOADING'
,p_process_name=>'Load Data'
,p_static_id=>'load-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'data_load_definition_id', wwv_flow_imp.id(120859930240441346537),
  'error_row_count_item', 'P7_ERROR_ROW_COUNT',
  'item_containing_xlsx_sheet_name', 'P7_XLSX_WORKSHEET',
  'source_data_type', 'FILE',
  'source_file_browse_item', 'P7_FILE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109364398121604006771)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>25406805699669412
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13774289365078316142)
,p_process_sequence=>190
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Load Data into Master Table'
,p_static_id=>'load-data-into-master-table'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_error_count       NUMBER;',
'    l_file_name         VARCHAR2(255);',
'    l_original_filename VARCHAR2(255);',
'    l_uploaded_date     DATE := SYSDATE;',
'    l_uploaded_by       VARCHAR2(255) := :APP_USER;',
'    l_status            VARCHAR2(10);',
'    l_loaded_row_count  NUMBER := 0;',
'',
'BEGIN',
'    -- Mendapatkan nama file yang diupload',
'    l_file_name := :P7_FILE;',
'',
'    SELECT filename',
'    INTO l_original_filename ',
'    FROM apex_application_temp_files',
'    WHERE name = :P7_FILE;',
'',
'    -- Menghitung jumlah error yang terjadi selama validasi',
'    SELECT COUNT(*)',
'    INTO l_error_count',
'    FROM XTD_PRTDV_RR_FILE_PROCESSING_ERRORS',
'    WHERE file_name = :P7_FILE;',
'',
'    -- Jika ada error, hentikan proses',
'    IF l_error_count > 0 THEN',
'        :P7_STATUS := ''FAILED'';',
'        :P7_LOADED_ROW_COUNT := 0;',
'        RETURN;',
'    END IF;',
'',
'    -- Jika tidak ada error, lanjutkan proses transfer data',
'    IF l_error_count = 0 THEN',
'        FOR rec IN (',
'            SELECT COMPANY,',
'                   PERIOD,',
'                   DIRECTORATE,',
'                   DIVISION,',
'                   RISK_OWNER,',
'                   RISK_ID,',
'                   INHERENT_LOSS_EVENT,',
'                   RISK_CATEGORY,',
'                   KPI,',
'                   KPI_ACTIVITY,',
'                   INHERENT_RISK,',
'                   INHERENT_CAUSE,',
'                   INHERENT_CONSEQUENCES,',
'                   INHERENT_OPPORTUNITY,',
'                   INHERENT_IMPACT,',
'                   INHERENT_LIKELIHOOD,',
'                   INHERENT_OVERALL,',
'                   INHERENT_IMPACT_REASON,',
'                   INHERENT_LIKELIHOOD_REASON,',
'                   INHERENT_EXISTING_CONTROL,',
'                   RESIDUAL_IMPACT,',
'                   RESIDUAL_LIKELIHOOD,',
'                   RESIDUAL_OVERALL,',
'                   RISK_ACCEPTED,',
'                   RESIDUAL_IMPACT_REASON,',
'                   RESIDUAL_LIKELIHOOD_REASON,',
'                   RESIDUAL_TREATMENT_PLAN,',
'                   RESIDUAL_DUE_DATE,',
'                   RESIDUAL_TREATMENT_PIC,',
'                   EXPECTED_RISK_IMPACT,',
'                   EXPECTED_RISK_LIKELIHOOD,',
'                   EXPECTED_RISK_OVERALL,',
'                   CREATED_DATE,',
'                   CREATED_BY,',
'                   FILE_NAME,',
'                   STATUS',
'            FROM XTD_PRTDV_DEPT_KPI_INTERFACE',
'            WHERE FILE_NAME = l_original_filename',
'              AND STATUS = ''SUCCESS''',
'        ) LOOP',
'            BEGIN',
'                -- Insert data ke tabel XTD_PRTDV_DEPT_KPI',
'                INSERT INTO XTD_PRTDV_DEPT_KPI (',
'                    risk_id, ',
'                    company, ',
'                    directorate, ',
'                    division, ',
'                    risk_owner, ',
'                    period, ',
'                    kpi, ',
'                    kpi_activity, ',
'                    inherent_risk, ',
'                    inherent_loss_event, ',
'                    inherent_cause, ',
'                    inherent_consequences, ',
'                    inherent_opportunity,',
'                    risk_category, ',
'                    inherent_impact, ',
'                    inherent_likelihood, ',
'                    inherent_overall, ',
'                    inherent_impact_reason, ',
'                    inherent_likelihood_reason, ',
'                    inherent_existing_control, ',
'                    residual_impact, ',
'                    residual_likelihood, ',
'                    residual_overall,',
'                    risk_accepted,',
'                    residual_impact_reason,',
'                    residual_likelihood_reason,',
'                    residual_treatment_plan,',
'                    residual_due_date,',
'                    residual_treatment_pic,',
'                    expected_risk_impact,',
'                    expected_risk_likelihood,',
'                    expected_risk_overall,',
'                    company_id, ',
'                    directorate_id, ',
'                    division_id, ',
'                    department_id,',
'                    status,',
'                    source',
'                ) VALUES (',
'                    rec.RISK_ID,',
'                    rec.COMPANY,',
'                    rec.DIRECTORATE,',
'                    rec.DIVISION,',
'                    rec.RISK_OWNER,',
'                    rec.PERIOD,',
'                    rec.KPI,',
'                    rec.KPI_ACTIVITY,',
'                    rec.INHERENT_RISK,',
'                    rec.INHERENT_LOSS_EVENT,',
'                    rec.INHERENT_CAUSE,',
'                    rec.INHERENT_CONSEQUENCES,',
'                    rec.INHERENT_OPPORTUNITY,',
'                    rec.RISK_CATEGORY,',
'                    rec.INHERENT_IMPACT,',
'                    rec.INHERENT_LIKELIHOOD,',
'                    rec.INHERENT_OVERALL,',
'                    rec.INHERENT_IMPACT_REASON,',
'                    rec.INHERENT_LIKELIHOOD_REASON,',
'                    rec.INHERENT_EXISTING_CONTROL,',
'                    rec.RESIDUAL_IMPACT,',
'                    rec.RESIDUAL_LIKELIHOOD,',
'                    rec.RESIDUAL_OVERALL,',
'                    rec.RISK_ACCEPTED,',
'                    rec.RESIDUAL_IMPACT_REASON,',
'                    rec.RESIDUAL_LIKELIHOOD_REASON,',
'                    rec.RESIDUAL_TREATMENT_PLAN,',
'                    rec.RESIDUAL_DUE_DATE,',
'                    rec.RESIDUAL_TREATMENT_PIC,',
'                    rec.EXPECTED_RISK_IMPACT,',
'                    rec.EXPECTED_RISK_LIKELIHOOD,',
'                    rec.EXPECTED_RISK_OVERALL,',
'                    (SELECT ID FROM XTD_PRTDV_COMPANY WHERE COMPANY_NAME = rec.COMPANY), -- COMPANY_ID',
'                    (SELECT ID FROM XTD_PRTDV_DIRECTORATE WHERE DIRECTORATE = rec.DIRECTORATE), -- DIRECTORATE_ID',
'                    (SELECT ID FROM XTD_PRTDV_DIVISION WHERE DIVISION = rec.DIVISION), -- DIVISION_ID',
'                    (SELECT ID FROM XTD_PRTDV_DEPARTMENT WHERE DEPARTMENT = rec.RISK_OWNER), -- DEPARTMENT_ID',
'                    ''OPEN'', -- STATUS',
'                    ''FILE_UPLOAD'' -- SOURCE',
'                );',
'',
'                -- Update status di tabel interface menjadi PROCESSED',
'                UPDATE XTD_PRTDV_DEPT_KPI_INTERFACE',
'                SET STATUS = ''PROCESSED''',
'                WHERE FILE_NAME = l_original_filename',
'                  AND RISK_ID = rec.RISK_ID;',
'',
'                -- Menghitung jumlah baris yang berhasil dimasukkan',
'                l_loaded_row_count := l_loaded_row_count + 1;',
'            EXCEPTION',
'                WHEN OTHERS THEN',
'                    -- Jika terjadi error, tampilkan inline notification',
'                    apex_error.add_error(',
'                        p_message => ''Error saat memindahkan data: '' || SQLERRM,',
'                        p_display_location => apex_error.c_inline_in_notification',
'                    );',
'            END;',
'        END LOOP;',
'',
'        -- Update status dan jumlah baris yang dimasukkan',
'        :P7_STATUS := ''SUCCESS'';',
'        :P7_LOADED_ROW_COUNT := l_loaded_row_count;',
'    ELSE',
'        -- Jika ada error, update status ke FAILED',
'        :P7_STATUS := ''FAILED'';',
'        :P7_LOADED_ROW_COUNT := 0;',
'    END IF;',
'',
'    COMMIT;',
'',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        -- Jika terjadi error, rollback dan tampilkan pesan error',
'        ROLLBACK;',
'        apex_error.add_error(',
'            p_message => ''Error: '' || SQLERRM,',
'            p_display_location => apex_error.c_inline_in_notification',
'        );',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13774201783024752780)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>48745502350682673
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13774694064498072490)
,p_process_sequence=>200
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Load Data into Master Table (FINAL)'
,p_static_id=>'load-data-into-master-table-final'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_error_count       NUMBER;',
'    l_original_filename VARCHAR2(255);',
'    l_uploaded_date     DATE := SYSDATE;',
'    l_uploaded_by       VARCHAR2(255) := :APP_USER;',
'    l_status            VARCHAR2(10);',
'    l_loaded_row_count  NUMBER := 0;',
'',
'BEGIN',
'',
'    SELECT filename',
'    INTO l_original_filename ',
'    FROM apex_application_temp_files',
'    WHERE name = :P7_FILE;',
'',
'    SELECT COUNT(*)',
'    INTO l_error_count',
'    FROM XTD_PRTDV_RR_FILE_PROCESSING_ERRORS',
'    WHERE file_name = l_original_filename ;',
'',
'    IF l_error_count > 0 THEN',
'        :P7_STATUS := ''FAILED'';',
'        :P7_LOADED_ROW_COUNT := 0;',
'        RETURN;',
'    END IF;',
'',
'    IF l_error_count = 0 THEN',
'        FOR rec IN (',
'            SELECT COMPANY,',
'                   PERIOD,',
'                   DIRECTORATE,',
'                   DIVISION,',
'                   RISK_OWNER,',
'                   RISK_ID,',
'                   INHERENT_LOSS_EVENT,',
'                   RISK_CATEGORY,',
'                   KPI,',
'                   KPI_ACTIVITY,',
'                   INHERENT_RISK,',
'                   INHERENT_CAUSE,',
'                   INHERENT_CONSEQUENCES,',
'                   INHERENT_OPPORTUNITY,',
'                   INHERENT_IMPACT,',
'                   INHERENT_LIKELIHOOD,',
'                   INHERENT_OVERALL,',
'                   INHERENT_IMPACT_REASON,',
'                   INHERENT_LIKELIHOOD_REASON,',
'                   INHERENT_EXISTING_CONTROL,',
'                   RESIDUAL_IMPACT,',
'                   RESIDUAL_LIKELIHOOD,',
'                   RESIDUAL_OVERALL,',
'                   RISK_ACCEPTED,',
'                   RESIDUAL_IMPACT_REASON,',
'                   RESIDUAL_LIKELIHOOD_REASON,',
'                   RESIDUAL_TREATMENT_PLAN,',
'                   RESIDUAL_DUE_DATE,',
'                   RESIDUAL_TREATMENT_PIC,',
'                   EXPECTED_RISK_IMPACT,',
'                   EXPECTED_RISK_LIKELIHOOD,',
'                   EXPECTED_RISK_OVERALL,',
'                   CREATED_DATE,',
'                   CREATED_BY,',
'                   FILE_NAME,',
'                   STATUS',
'            FROM XTD_PRTDV_DEPT_KPI_INTERFACE',
'            WHERE FILE_NAME = l_original_filename',
'              AND STATUS = ''SUCCESS''',
'        ) LOOP',
'            BEGIN',
'                INSERT INTO XTD_PRTDV_DEPT_KPI (',
'                    risk_id, ',
'                    company, ',
'                    directorate, ',
'                    division, ',
'                    risk_owner, ',
'                    period, ',
'                    kpi, ',
'                    kpi_activity, ',
'                    inherent_risk, ',
'                    inherent_loss_event, ',
'                    inherent_cause, ',
'                    inherent_consequences, ',
'                    inherent_opportunity,',
'                    risk_category, ',
'                    inherent_impact, ',
'                    inherent_likelihood, ',
'                    inherent_overall, ',
'                    inherent_impact_reason, ',
'                    inherent_likelihood_reason, ',
'                    inherent_existing_control, ',
'                    residual_impact, ',
'                    residual_likelihood, ',
'                    residual_overall,',
'                    risk_accepted,',
'                    residual_impact_reason,',
'                    residual_likelihood_reason,',
'                    residual_treatment_plan,',
'                    residual_due_date,',
'                    residual_treatment_pic,',
'                    expected_risk_impact,',
'                    expected_risk_likelihood,',
'                    expected_risk_overall,',
'                    company_id, ',
'                    directorate_id, ',
'                    division_id, ',
'                    department_id,',
'                    INHERENT_OVERALL_ID,',
'                    RESIDUAL_OVERALL_ID,',
'                    EXPECTED_RISK_OVERALL_ID,',
'                    status,',
'                    source',
'                ) VALUES (',
'                    rec.RISK_ID,',
'                    rec.COMPANY,',
'                    rec.DIRECTORATE,',
'                    rec.DIVISION,',
'                    rec.RISK_OWNER,',
'                    rec.PERIOD,',
'                    rec.KPI,',
'                    rec.KPI_ACTIVITY,',
'                    rec.INHERENT_RISK,',
'                    rec.INHERENT_LOSS_EVENT,',
'                    rec.INHERENT_CAUSE,',
'                    rec.INHERENT_CONSEQUENCES,',
'                    rec.INHERENT_OPPORTUNITY,',
'                    rec.RISK_CATEGORY,',
'                    rec.INHERENT_IMPACT,',
'                    rec.INHERENT_LIKELIHOOD,',
'                    rec.INHERENT_OVERALL,',
'                    rec.INHERENT_IMPACT_REASON,',
'                    rec.INHERENT_LIKELIHOOD_REASON,',
'                    rec.INHERENT_EXISTING_CONTROL,',
'                    rec.RESIDUAL_IMPACT,',
'                    rec.RESIDUAL_LIKELIHOOD,',
'                    rec.RESIDUAL_OVERALL,',
'                    rec.RISK_ACCEPTED,',
'                    rec.RESIDUAL_IMPACT_REASON,',
'                    rec.RESIDUAL_LIKELIHOOD_REASON,',
'                    rec.RESIDUAL_TREATMENT_PLAN,',
'                    rec.RESIDUAL_DUE_DATE,',
'                    rec.RESIDUAL_TREATMENT_PIC,',
'                    rec.EXPECTED_RISK_IMPACT,',
'                    rec.EXPECTED_RISK_LIKELIHOOD,',
'                    rec.EXPECTED_RISK_OVERALL,',
'                    (SELECT ID FROM XTD_PRTDV_COMPANY WHERE COMPANY_NAME = rec.COMPANY), -- COMPANY_ID',
'                    (SELECT ID FROM XTD_PRTDV_DIRECTORATE WHERE DIRECTORATE = rec.DIRECTORATE AND COMPANY = rec.COMPANY), -- DIRECTORATE_ID',
'                    (SELECT ID FROM XTD_PRTDV_DIVISION WHERE DIVISION = rec.DIVISION AND DIRECTORATE = rec.DIRECTORATE AND COMPANY = rec.COMPANY), -- DIVISION_ID',
'                    (SELECT ID FROM XTD_PRTDV_DEPTLIST WHERE DEPARTMENT = rec.RISK_OWNER AND DIVISION = rec.DIVISION AND DIRECTORATE = rec.DIRECTORATE AND COMPANY = rec.COMPANY), -- DEPARTMENT_ID',
'                    (SELECT ID FROM XTD_PRTDV_OVERALL WHERE IMPACT = rec.INHERENT_IMPACT AND LIKELIHOOD = rec.INHERENT_LIKELIHOOD),',
'                    (SELECT ID FROM XTD_PRTDV_OVERALL WHERE IMPACT = rec.RESIDUAL_IMPACT AND LIKELIHOOD = rec.RESIDUAL_LIKELIHOOD),',
'                    (SELECT ID FROM XTD_PRTDV_OVERALL WHERE IMPACT = rec.EXPECTED_RISK_IMPACT AND LIKELIHOOD = rec.EXPECTED_RISK_LIKELIHOOD),',
'                    ''OPEN'',',
'                    ''FILE_UPLOAD''',
'                );',
'',
'                UPDATE XTD_PRTDV_DEPT_KPI_INTERFACE',
'                SET STATUS = ''PROCESSED''',
'                WHERE FILE_NAME = l_original_filename',
'                  AND RISK_ID = rec.RISK_ID;',
'',
'                l_loaded_row_count := l_loaded_row_count + 1;',
'            EXCEPTION',
'                WHEN OTHERS THEN',
'                    apex_error.add_error(',
'                        p_message => ''Error saat memindahkan data: '' || SQLERRM,',
'                        p_display_location => apex_error.c_inline_in_notification',
'                    );',
'            END;',
'        END LOOP;',
'',
'        :P7_STATUS := ''SUCCESS'';',
'        :P7_LOADED_ROW_COUNT := l_loaded_row_count;',
'    ELSE',
'        :P7_STATUS := ''FAILED'';',
'        :P7_LOADED_ROW_COUNT := 0;',
'    END IF;',
'',
'    COMMIT;',
'',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        ROLLBACK;',
'        apex_error.add_error(',
'            p_message => ''Error: '' || SQLERRM,',
'            p_display_location => apex_error.c_inline_in_notification',
'        );',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13774201783024752780)
,p_internal_uid=>49150201770439021
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13774289140648312751)
,p_process_sequence=>150
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Load Data into XTD_PRTDV_DEPT_KPI_INTERFACE'
,p_static_id=>'load-data-into-xtd-prtdv-dept-kpi-interface'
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
'    l_file_name := :P7_FILE;',
'',
'    SELECT filename',
'    INTO l_original_filename ',
'    FROM apex_application_temp_files',
'    WHERE name = :P7_FILE;',
'    ',
'    DELETE FROM XTD_PRTDV_DEPTLIST_INTERFACE',
'    WHERE FILE_NAME = l_original_filename;',
'',
'    SELECT COUNT(*)',
'    INTO l_error_count',
'    FROM XTD_PRTDV_RR_FILE_PROCESSING_ERRORS',
'    WHERE file_name = :P7_FILE;',
'    ',
'    IF l_error_count > 0 THEN',
'        :P7_STATUS := ''FAILED'';',
'        :P7_LOADED_ROW_COUNT := 0;',
'        RETURN;',
'    END IF;',
'',
'    IF l_error_count = 0 THEN',
'        :P7_STATUS := ''SUCCESS'';',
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
'            WHERE f.name = :P7_FILE',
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
'        :P7_STATUS := ''FAILED'';',
'        :P7_LOADED_ROW_COUNT := 0;',
'        RETURN;',
'    END IF;',
'    ',
'    IF :P7_STATUS = ''SUCCESS'' THEN',
'        SELECT COUNT(*)',
'        INTO :P7_LOADED_ROW_COUNT',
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
,p_process_when_button_id=>wwv_flow_imp.id(13774201783024752780)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>48745277920679282
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13774254075985122597)
,p_process_sequence=>160
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Load Data into XTD_PRTDV_DEPT_KPI_INTERFACE_1'
,p_static_id=>'load-data-into-xtd-prtdv-dept-kpi-interface-2'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_error_count       NUMBER;',
'    l_original_filename VARCHAR2(255);',
'    l_uploaded_date     DATE := SYSDATE;',
'    l_uploaded_by       VARCHAR2(255) := :APP_USER;',
'    l_status            VARCHAR2(10);',
'',
'BEGIN',
'',
'    SELECT filename',
'    INTO l_original_filename ',
'    FROM apex_application_temp_files',
'    WHERE name = :P7_FILE;',
'',
'    DELETE FROM XTD_PRTDV_DEPT_KPI_INTERFACE',
'    WHERE FILE_NAME = l_original_filename;',
'',
'    SELECT COUNT(*)',
'    INTO l_error_count',
'    FROM XTD_PRTDV_RR_FILE_PROCESSING_ERRORS',
'    WHERE file_name = l_original_filename;',
'',
'    IF l_error_count > 0 THEN',
'        :P7_STATUS := ''FAILED'';',
'        :P7_LOADED_ROW_COUNT := 0;',
'        RETURN;',
'    END IF;',
'',
'    -- SELECT NVL(MAX(ID), 0) + 1 ',
'    -- INTO v_dki_id',
'    -- FROM XTD_PRTDV_DEPT_KPI_INTERFACE;',
'    ',
'    IF l_error_count = 0 THEN',
'        :P7_STATUS := ''SUCCESS'';',
'        FOR rec IN (',
'            SELECT p.line_number - 1 AS line_number,',
'                   p.col001 AS company,',
'                   p.col002 AS period,',
'                   p.col003 AS directorate,',
'                   p.col004 AS division,',
'                   p.col005 AS risk_owner,',
'                   p.col006 AS risk_id,',
'                   p.col007 AS kpi,',
'                   p.col008 AS kpi_activity,',
'                   p.col009 AS inherent_risk,',
'                   p.col010 AS inherent_loss_event,',
'                   p.col011 AS inherent_cause,',
'                   p.col012 AS inherent_consequences,',
'                   p.col013 AS inherent_opportunity,',
'                   p.col014 AS risk_category,',
'                   p.col015 AS inherent_impact,',
'                   p.col016 AS inherent_likelihood,',
'                   p.col017 AS inherent_overall,',
'                   p.col018 AS inherent_impact_reason,',
'                   p.col019 AS inherent_likelihood_reason,',
'                   p.col020 AS inherent_existing_control,',
'                   p.col021 AS residual_impact,',
'                   p.col022 AS residual_likelihood,',
'                   p.col023 AS residual_overall,',
'                   p.col024 AS risk_accepted,',
'                   p.col025 AS residual_impact_reason,',
'                   p.col026 AS residual_likelihood_reason,',
'                   p.col027 AS residual_treatment_plan,',
'                   p.col028 AS residual_due_date,',
'                   p.col029 AS residual_treatment_pic,',
'                   p.col030 AS expected_risk_impact,',
'                   p.col031 AS expected_risk_likelihood,',
'                   p.col032 AS expected_risk_overall',
'            FROM apex_application_temp_files f',
'            CROSS JOIN TABLE(APEX_DATA_PARSER.PARSE(',
'                p_content           => f.blob_content,',
'                p_file_name         => f.name,',
'                p_skip_rows         => 1',
'            )) p',
'            WHERE f.name = :P7_FILE',
'        ) LOOP',
'            INSERT INTO XTD_PRTDV_DEPT_KPI_INTERFACE (',
'                COMPANY,',
'                PERIOD,',
'                DIRECTORATE,',
'                DIVISION,',
'                RISK_OWNER,',
'                RISK_ID,',
'                INHERENT_LOSS_EVENT,',
'                RISK_CATEGORY,',
'                KPI,',
'                KPI_ACTIVITY,',
'                INHERENT_RISK,',
'                INHERENT_CAUSE,',
'                INHERENT_CONSEQUENCES,',
'                INHERENT_OPPORTUNITY,',
'                INHERENT_IMPACT,',
'                INHERENT_LIKELIHOOD,',
'                INHERENT_OVERALL,',
'                INHERENT_IMPACT_REASON,',
'                INHERENT_LIKELIHOOD_REASON,',
'                INHERENT_EXISTING_CONTROL,',
'                RESIDUAL_IMPACT,',
'                RESIDUAL_LIKELIHOOD,',
'                RESIDUAL_OVERALL,',
'                RISK_ACCEPTED,',
'                RESIDUAL_IMPACT_REASON,',
'                RESIDUAL_LIKELIHOOD_REASON,',
'                RESIDUAL_TREATMENT_PLAN,',
'                RESIDUAL_DUE_DATE,',
'                RESIDUAL_TREATMENT_PIC,',
'                EXPECTED_RISK_IMPACT,',
'                EXPECTED_RISK_LIKELIHOOD,',
'                EXPECTED_RISK_OVERALL,',
'                CREATED_DATE,',
'                CREATED_BY,',
'                FILE_NAME,',
'                STATUS',
'            ) VALUES (',
'                rec.company,',
'                rec.period,',
'                rec.directorate,',
'                rec.division,',
'                rec.risk_owner,',
'                rec.risk_id,',
'                rec.inherent_loss_event,',
'                rec.risk_category,',
'                rec.kpi,',
'                rec.kpi_activity,',
'                rec.inherent_risk,',
'                rec.inherent_cause,',
'                rec.inherent_consequences,',
'                rec.inherent_opportunity,',
'                rec.inherent_impact,',
'                rec.inherent_likelihood,',
'                rec.inherent_overall,',
'                rec.inherent_impact_reason,',
'                rec.inherent_likelihood_reason,',
'                rec.inherent_existing_control,',
'                rec.residual_impact,',
'                rec.residual_likelihood,',
'                rec.residual_overall,',
'                rec.risk_accepted,',
'                rec.residual_impact_reason,',
'                rec.residual_likelihood_reason,',
'                rec.residual_treatment_plan,',
'                rec.residual_due_date,',
'                rec.residual_treatment_pic,',
'                rec.expected_risk_impact,',
'                rec.expected_risk_likelihood,',
'                rec.expected_risk_overall,',
'                l_uploaded_date,',
'                l_uploaded_by,',
'                l_original_filename,',
'                ''SUCCESS''',
'            );',
'        END LOOP;',
'    ELSE',
'        :P7_STATUS := ''FAILED'';',
'        :P7_LOADED_ROW_COUNT := 0;',
'        RETURN;',
'    END IF;',
'',
'    IF :P7_STATUS = ''SUCCESS'' THEN',
'        SELECT COUNT(*)',
'        INTO :P7_LOADED_ROW_COUNT',
'        FROM XTD_PRTDV_DEPT_KPI_INTERFACE',
'        WHERE FILE_NAME = l_original_filename;',
'    END IF;',
'',
'    COMMIT;',
'',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        RAISE_APPLICATION_ERROR(-20001, ''Error: '' || SQLERRM);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13774201783024752780)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>48710213257489128
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13774694552839072494)
,p_process_sequence=>170
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Load Data into XTD_PRTDV_DEPT_KPI_INTERFACE (FINAL)'
,p_static_id=>'load-data-into-xtd-prtdv-dept-kpi-interface-final'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_error_count       NUMBER;',
'    l_original_filename VARCHAR2(255);',
'    l_uploaded_date     DATE := SYSDATE;',
'    l_uploaded_by       VARCHAR2(255) := :APP_USER;',
'    l_status            VARCHAR2(10);',
'',
'BEGIN',
'',
'    SELECT filename',
'    INTO l_original_filename ',
'    FROM apex_application_temp_files',
'    WHERE name = :P7_FILE;',
'',
'    DELETE FROM XTD_PRTDV_DEPT_KPI_INTERFACE',
'    WHERE FILE_NAME = l_original_filename;',
'',
'    SELECT COUNT(*)',
'    INTO l_error_count',
'    FROM XTD_PRTDV_RR_FILE_PROCESSING_ERRORS',
'    WHERE file_name = l_original_filename;',
'',
'    IF l_error_count > 0 THEN',
'        :P7_STATUS := ''FAILED'';',
'        :P7_LOADED_ROW_COUNT := 0;',
'        RETURN;',
'    END IF;',
'',
'    IF l_error_count = 0 THEN',
'        :P7_STATUS := ''SUCCESS'';',
'        FOR rec IN (',
'            SELECT p.line_number - 1 AS line_number,',
'                   -- Membersihkan hanya di awal dan akhir (kiri dan kanan) untuk setiap kolom',
'                   -- Izinkan tanda buka kurung ''('' di awalan dan tanda tutup kurung '')'' di akhiran',
'                   REGEXP_REPLACE(REGEXP_REPLACE(p.col001, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS company,',
'                   REGEXP_REPLACE(REGEXP_REPLACE(p.col002, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS period,',
'                   REGEXP_REPLACE(REGEXP_REPLACE(p.col003, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS directorate,',
'                   REGEXP_REPLACE(REGEXP_REPLACE(p.col004, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS division,',
'                   REGEXP_REPLACE(REGEXP_REPLACE(p.col005, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS risk_owner,',
'                   -- Ubah semua huruf pada Risk ID menjadi huruf besar (capitalized)',
'                   UPPER(REGEXP_REPLACE(REGEXP_REPLACE(p.col006, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''')) AS risk_id,',
'                   p.col007 AS kpi,',
'                   p.col008 AS kpi_activity,',
'                --    p.col009 AS inherent_risk,',
'                   REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col009, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(10)) AS inherent_risk,',
'                   -- Ganti _x000D_ dengan karakter Enter (newline) pada kolom yang memungkinkan',
'                   REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col010, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(10)) AS inherent_loss_event,',
'                   REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col011, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(10)) AS inherent_cause,',
'                   REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col012, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(10)) AS inherent_consequences,',
'                   REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col013, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(10)) AS inherent_opportunity,',
'                   -- Ubah huruf pertama setiap kata pada Risk Category menjadi huruf besar (jika dipisahkan oleh spasi)',
'                   CASE ',
'                       WHEN INSTR(p.col014, '' '') > 0 THEN INITCAP(REGEXP_REPLACE(REGEXP_REPLACE(p.col014, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''')) -- Jika ada spasi, gunakan INITCAP',
'                       ELSE REGEXP_REPLACE(REGEXP_REPLACE(p.col014, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') -- Jika tidak ada spasi, biarkan aslinya',
'                   END AS risk_category,',
'                   p.col015 AS inherent_impact,',
'                   p.col016 AS inherent_likelihood,',
'                   p.col017 AS inherent_overall,',
'                   REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col018, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(10)) AS inherent_impact_reason,',
'                   REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col019, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(10)) AS inherent_likelihood_reason,',
'                   REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col020, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(10)) AS inherent_existing_control,',
'                   p.col021 AS residual_impact,',
'                   p.col022 AS residual_likelihood,',
'                   p.col023 AS residual_overall,',
'                   p.col024 AS risk_accepted,',
'                   REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col025, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(10)) AS residual_impact_reason,',
'                   REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col026, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(10)) AS residual_likelihood_reason,',
'                   REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col027, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(10)) AS residual_treatment_plan,',
'                   p.col028 AS residual_due_date,',
'                   p.col029 AS residual_treatment_pic,',
'                   p.col030 AS expected_risk_impact,',
'                   p.col031 AS expected_risk_likelihood,',
'                   p.col032 AS expected_risk_overall',
'            FROM apex_application_temp_files f',
'            CROSS JOIN TABLE(APEX_DATA_PARSER.PARSE(',
'                p_content           => f.blob_content,',
'                p_file_name         => f.name,',
'                p_skip_rows         => 1',
'            )) p',
'            WHERE f.name = :P7_FILE',
'        ) LOOP',
'            INSERT INTO XTD_PRTDV_DEPT_KPI_INTERFACE (',
'                COMPANY,',
'                PERIOD,',
'                DIRECTORATE,',
'                DIVISION,',
'                RISK_OWNER,',
'                RISK_ID,',
'                INHERENT_LOSS_EVENT,',
'                RISK_CATEGORY,',
'                KPI,',
'                KPI_ACTIVITY,',
'                INHERENT_RISK,',
'                INHERENT_CAUSE,',
'                INHERENT_CONSEQUENCES,',
'                INHERENT_OPPORTUNITY,',
'                INHERENT_IMPACT,',
'                INHERENT_LIKELIHOOD,',
'                INHERENT_OVERALL,',
'                INHERENT_IMPACT_REASON,',
'                INHERENT_LIKELIHOOD_REASON,',
'                INHERENT_EXISTING_CONTROL,',
'                RESIDUAL_IMPACT,',
'                RESIDUAL_LIKELIHOOD,',
'                RESIDUAL_OVERALL,',
'                RISK_ACCEPTED,',
'                RESIDUAL_IMPACT_REASON,',
'                RESIDUAL_LIKELIHOOD_REASON,',
'                RESIDUAL_TREATMENT_PLAN,',
'                RESIDUAL_DUE_DATE,',
'                RESIDUAL_TREATMENT_PIC,',
'                EXPECTED_RISK_IMPACT,',
'                EXPECTED_RISK_LIKELIHOOD,',
'                EXPECTED_RISK_OVERALL,',
'                CREATED_DATE,',
'                CREATED_BY,',
'                FILE_NAME,',
'                STATUS',
'            ) VALUES (',
'                rec.company,',
'                rec.period,',
'                rec.directorate,',
'                rec.division,',
'                rec.risk_owner,',
'                rec.risk_id,',
'                rec.inherent_loss_event,',
'                rec.risk_category,',
'                rec.kpi,',
'                rec.kpi_activity,',
'                rec.inherent_risk,',
'                rec.inherent_cause,',
'                rec.inherent_consequences,',
'                rec.inherent_opportunity,',
'                rec.inherent_impact,',
'                rec.inherent_likelihood,',
'                rec.inherent_overall,',
'                rec.inherent_impact_reason,',
'                rec.inherent_likelihood_reason,',
'                rec.inherent_existing_control,',
'                rec.residual_impact,',
'                rec.residual_likelihood,',
'                rec.residual_overall,',
'                rec.risk_accepted,',
'                rec.residual_impact_reason,',
'                rec.residual_likelihood_reason,',
'                rec.residual_treatment_plan,',
'                rec.residual_due_date,',
'                rec.residual_treatment_pic,',
'                rec.expected_risk_impact,',
'                rec.expected_risk_likelihood,',
'                rec.expected_risk_overall,',
'                l_uploaded_date,',
'                l_uploaded_by,',
'                l_original_filename,',
'                ''SUCCESS''',
'            );',
'        END LOOP;',
'    ELSE',
'        :P7_STATUS := ''FAILED'';',
'        :P7_LOADED_ROW_COUNT := 0;',
'        RETURN;',
'    END IF;',
'',
'    IF :P7_STATUS = ''SUCCESS'' THEN',
'        SELECT COUNT(*)',
'        INTO :P7_LOADED_ROW_COUNT',
'        FROM XTD_PRTDV_DEPT_KPI_INTERFACE',
'        WHERE FILE_NAME = l_original_filename;',
'    END IF;',
'',
'    COMMIT;',
'',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        RAISE_APPLICATION_ERROR(-20001, ''Error: '' || SQLERRM);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13774201783024752780)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>49150690111439025
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13774694569357072495)
,p_process_sequence=>180
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Load Data into XTD_PRTDV_DEPT_KPI_INTERFACE (FINAL) rev.'
,p_static_id=>'load-data-into-xtd-prtdv-dept-kpi-interface-final-rev'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_error_count       NUMBER;',
'    l_original_filename VARCHAR2(255);',
'    l_uploaded_date     DATE := SYSDATE;',
'    l_uploaded_by       VARCHAR2(255) := :APP_USER;',
'    l_status            VARCHAR2(10);',
'',
'BEGIN',
'',
'    SELECT filename',
'    INTO l_original_filename ',
'    FROM apex_application_temp_files',
'    WHERE name = :P7_FILE;',
'',
'    DELETE FROM XTD_PRTDV_DEPT_KPI_INTERFACE',
'    WHERE FILE_NAME = l_original_filename;',
'',
'    SELECT COUNT(*)',
'    INTO l_error_count',
'    FROM XTD_PRTDV_RR_FILE_PROCESSING_ERRORS',
'    WHERE file_name = l_original_filename;',
'',
'    IF l_error_count > 0 THEN',
'        :P7_STATUS := ''FAILED'';',
'        :P7_LOADED_ROW_COUNT := 0;',
'        RETURN;',
'    END IF;',
'',
'    IF l_error_count = 0 THEN',
'        :P7_STATUS := ''SUCCESS'';',
'        FOR rec IN (',
'            SELECT p.line_number - 1 AS line_number,',
'                   REGEXP_REPLACE(REGEXP_REPLACE(p.col001, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS company,',
'                   REGEXP_REPLACE(REGEXP_REPLACE(p.col002, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS period,',
'                   REGEXP_REPLACE(REGEXP_REPLACE(p.col003, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS directorate,',
'                   REGEXP_REPLACE(REGEXP_REPLACE(p.col004, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS division,',
'                   REGEXP_REPLACE(REGEXP_REPLACE(p.col005, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS risk_owner,',
'                   UPPER(REGEXP_REPLACE(REGEXP_REPLACE(p.col006, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''')) AS risk_id,',
'                   p.col007 AS kpi,',
'                   p.col008 AS kpi_activity,',
'                   REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col009, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(13) || CHR(10)) AS inherent_risk,',
'                   REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col010, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(13) || CHR(10)) AS inherent_loss_event,',
'                   REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col011, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(13) || CHR(10)) AS inherent_cause,',
'                   REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col012, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(13) || CHR(10)) AS inherent_consequences,',
'                   REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col013, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(13) || CHR(10)) AS inherent_opportunity,',
'                --    CASE ',
'                --        WHEN INSTR(p.col014, '' '') > 0 THEN INITCAP(REGEXP_REPLACE(REGEXP_REPLACE(p.col014, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''))',
'                --        ELSE REGEXP_REPLACE(REGEXP_REPLACE(p.col014, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''')',
'                --    END AS risk_category,',
'                   CASE ',
'                       WHEN LOWER(p.col014) = ''pihak ketiga'' THEN ''Pihak ketiga''',
'                       WHEN INSTR(p.col014, '' '') > 0 THEN INITCAP(REGEXP_REPLACE(REGEXP_REPLACE(p.col014, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''))',
'                       ELSE REGEXP_REPLACE(REGEXP_REPLACE(p.col014, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''')',
'                   END AS risk_category,',
'                   p.col015 AS inherent_impact,',
'                   p.col016 AS inherent_likelihood,',
'                   p.col017 AS inherent_overall,',
'                   REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col018, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(13) || CHR(10)) AS inherent_impact_reason,',
'                   REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col019, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(13) || CHR(10)) AS inherent_likelihood_reason,',
'                   REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col020, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(13) || CHR(10)) AS inherent_existing_control,',
'                   p.col021 AS residual_impact,',
'                   p.col022 AS residual_likelihood,',
'                   p.col023 AS residual_overall,',
'                   p.col024 AS risk_accepted,',
'                   REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col025, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(13) || CHR(10)) AS residual_impact_reason,',
'                   REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col026, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(13) || CHR(10)) AS residual_likelihood_reason,',
'                   REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col027, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(13) || CHR(10)) AS residual_treatment_plan,',
'                   p.col028 AS residual_due_date,',
'                   p.col029 AS residual_treatment_pic,',
'                   p.col030 AS expected_risk_impact,',
'                   p.col031 AS expected_risk_likelihood,',
'                   p.col032 AS expected_risk_overall',
'            FROM apex_application_temp_files f',
'            CROSS JOIN TABLE(APEX_DATA_PARSER.PARSE(',
'                p_content           => f.blob_content,',
'                p_file_name         => f.name,',
'                p_skip_rows         => 1',
'            )) p',
'            WHERE f.name = :P7_FILE',
'        ) LOOP',
'            INSERT INTO XTD_PRTDV_DEPT_KPI_INTERFACE (',
'                COMPANY,',
'                PERIOD,',
'                DIRECTORATE,',
'                DIVISION,',
'                RISK_OWNER,',
'                RISK_ID,',
'                INHERENT_LOSS_EVENT,',
'                RISK_CATEGORY,',
'                KPI,',
'                KPI_ACTIVITY,',
'                INHERENT_RISK,',
'                INHERENT_CAUSE,',
'                INHERENT_CONSEQUENCES,',
'                INHERENT_OPPORTUNITY,',
'                INHERENT_IMPACT,',
'                INHERENT_LIKELIHOOD,',
'                INHERENT_OVERALL,',
'                INHERENT_IMPACT_REASON,',
'                INHERENT_LIKELIHOOD_REASON,',
'                INHERENT_EXISTING_CONTROL,',
'                RESIDUAL_IMPACT,',
'                RESIDUAL_LIKELIHOOD,',
'                RESIDUAL_OVERALL,',
'                RISK_ACCEPTED,',
'                RESIDUAL_IMPACT_REASON,',
'                RESIDUAL_LIKELIHOOD_REASON,',
'                RESIDUAL_TREATMENT_PLAN,',
'                RESIDUAL_DUE_DATE,',
'                RESIDUAL_TREATMENT_PIC,',
'                EXPECTED_RISK_IMPACT,',
'                EXPECTED_RISK_LIKELIHOOD,',
'                EXPECTED_RISK_OVERALL,',
'                CREATED_DATE,',
'                CREATED_BY,',
'                FILE_NAME,',
'                STATUS',
'            ) VALUES (',
'                rec.company,',
'                rec.period,',
'                rec.directorate,',
'                rec.division,',
'                rec.risk_owner,',
'                rec.risk_id,',
'                rec.inherent_loss_event,',
'                rec.risk_category,',
'                rec.kpi,',
'                rec.kpi_activity,',
'                rec.inherent_risk,',
'                rec.inherent_cause,',
'                rec.inherent_consequences,',
'                rec.inherent_opportunity,',
'                rec.inherent_impact,',
'                rec.inherent_likelihood,',
'                rec.inherent_overall,',
'                rec.inherent_impact_reason,',
'                rec.inherent_likelihood_reason,',
'                rec.inherent_existing_control,',
'                rec.residual_impact,',
'                rec.residual_likelihood,',
'                rec.residual_overall,',
'                rec.risk_accepted,',
'                rec.residual_impact_reason,',
'                rec.residual_likelihood_reason,',
'                rec.residual_treatment_plan,',
'                rec.residual_due_date,',
'                rec.residual_treatment_pic,',
'                rec.expected_risk_impact,',
'                rec.expected_risk_likelihood,',
'                rec.expected_risk_overall,',
'                l_uploaded_date,',
'                l_uploaded_by,',
'                l_original_filename,',
'                ''SUCCESS''',
'            );',
'        END LOOP;',
'    ELSE',
'        :P7_STATUS := ''FAILED'';',
'        :P7_LOADED_ROW_COUNT := 0;',
'        RETURN;',
'    END IF;',
'',
'    IF :P7_STATUS = ''SUCCESS'' THEN',
'        SELECT COUNT(*)',
'        INTO :P7_LOADED_ROW_COUNT',
'        FROM XTD_PRTDV_DEPT_KPI_INTERFACE',
'        WHERE FILE_NAME = l_original_filename;',
'    END IF;',
'',
'    COMMIT;',
'',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        RAISE_APPLICATION_ERROR(-20001, ''Error: '' || SQLERRM);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13774201783024752780)
,p_internal_uid=>49150706629439026
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109369231012572649161)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Load to XTD_PRTDV_DEPT_RISKS'
,p_static_id=>'load-to-xtd-prtdv-dept-risks'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'   l_id number; ',
'   l_file_names apex_t_varchar2;',
'   l_file apex_application_temp_files%rowtype;',
'BEGIN',
'   l_file_names := apex_string.split (',
'      p_str => :P7_FILE,',
'      p_sep => '':''',
'   );',
'',
'   FOR i IN 1 .. l_file_names.count LOOP',
'      SELECT *',
'      INTO l_file',
'      FROM apex_application_temp_files',
'      WHERE name = l_file_names(i);',
'',
'      INSERT INTO XTD_PRTDV_DEPT_RISKS (',
'         RISK_ID,',
'         DEPT_ID,',
'         RISK_OWNER,',
'         PRTDV_DEPT_KPI_ID',
'      ) VALUES (',
'         :COL006,',
'         :COL001,',
'         l_file.blob_content,',
'         :P3_ID -- set WBS_ID accordingly',
'      );',
'   END LOOP;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>30239225997311801
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13774288797038302421)
,p_process_sequence=>80
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Validate Duplicates Data'
,p_static_id=>'validate-duplicates-data'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_error_message       VARCHAR2(4000);',
'    v_count               NUMBER;',
'    v_valid_dept_count    NUMBER;',
'    v_file_name           VARCHAR2(255);',
'    v_original_filename   VARCHAR2(255);',
'    ',
'BEGIN',
'    SELECT filename',
'    INTO v_original_filename ',
'    FROM apex_application_temp_files',
'    WHERE name = :P7_FILE;',
'',
'    FOR rec IN (',
'        SELECT p.line_number - 1 AS line_number,',
'               p.col001 AS company,',
'               p.col002 AS period,',
'               p.col003 AS directorate,',
'               p.col004 AS division,',
'               p.col005 AS risk_owner,',
'               p.col006 AS risk_id,',
'               p.col010 AS inherent_loss_event,',
'               p.col014 AS risk_category',
'        FROM apex_application_temp_files f',
'        CROSS JOIN TABLE(APEX_DATA_PARSER.PARSE(',
'            p_content           => f.blob_content,',
'            p_file_name         => f.name,',
'            p_skip_rows         => 1',
'        )) p',
'        WHERE f.name = :P7_FILE',
'    ) LOOP',
'        BEGIN',
'            IF rec.company IS NULL THEN',
'                v_error_message := ''Kolom COMPANY tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''COMPANY'', v_error_message);',
'            END IF;',
'',
'            IF rec.period IS NULL THEN',
'                v_error_message := ''Kolom PERIOD tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''PERIOD'', v_error_message);',
'            END IF;',
'',
'            IF rec.directorate IS NULL THEN',
'                v_error_message := ''Kolom DIRECTORATE tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''DIRECTORATE'', v_error_message);',
'            END IF;',
'',
'            IF rec.risk_owner IS NULL THEN',
'                v_error_message := ''Kolom RISK_OWNER tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_OWNER'', v_error_message);',
'            END IF;',
'',
'            IF rec.risk_id IS NULL THEN',
'                v_error_message := ''Kolom RISK_ID tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_ID'', v_error_message);',
'            END IF;',
'',
'            IF rec.inherent_loss_event IS NULL THEN',
'                v_error_message := ''Kolom INHERENT_LOSS_EVENT tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''INHERENT_LOSS_EVENT'', v_error_message);',
'            END IF;',
'',
'            IF rec.risk_category IS NULL THEN',
'                v_error_message := ''Kolom RISK_CATEGORY tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_CATEGORY'', v_error_message);',
'            END IF;',
'',
'            SELECT COUNT(*)',
'            INTO v_valid_dept_count',
'            FROM XTD_PRTDV_DEPTLIST',
'            WHERE UPPER(company) = UPPER(rec.company)',
'              AND UPPER(directorate) = UPPER(rec.directorate)',
'              AND UPPER(division) = UPPER(rec.division)',
'              AND UPPER(department) = UPPER(rec.risk_owner);',
'',
'            IF v_valid_dept_count = 0 THEN',
'                v_error_message := ''Kombinasi COMPANY, DIRECTORATE, DIVISION, dan RISK_OWNER tidak terdaftar di database.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''Semua Kolom'', v_error_message);',
'            END IF;',
'',
'        EXCEPTION',
'            WHEN OTHERS THEN',
'                NULL;',
'        END;',
'    END LOOP;',
'',
'    COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13774201783024752780)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>48744934310668952
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13774254214349122598)
,p_process_sequence=>90
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Validate Duplicates Data_1'
,p_static_id=>'validate-duplicates-data-2'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_error_message       VARCHAR2(4000);',
'    v_count               NUMBER;',
'    v_valid_company_count NUMBER;',
'    v_valid_directorate_count NUMBER;',
'    v_valid_division_count NUMBER;',
'    v_valid_risk_owner_count NUMBER;',
'    v_valid_dept_count    NUMBER;',
'    v_file_name           VARCHAR2(255);',
'    v_original_filename   VARCHAR2(255);',
'    ',
'BEGIN',
'    ',
'    SELECT filename',
'    INTO v_original_filename ',
'    FROM apex_application_temp_files',
'    WHERE name = :P7_FILE;',
'',
'    FOR rec IN (',
'        SELECT p.line_number - 1 AS line_number,',
'               p.col001 AS company,',
'               p.col002 AS period,',
'               p.col003 AS directorate,',
'               p.col004 AS division,',
'               p.col005 AS risk_owner,',
'               p.col006 AS risk_id,',
'               p.col010 AS inherent_loss_event,',
'               p.col014 AS risk_category',
'        FROM apex_application_temp_files f',
'        CROSS JOIN TABLE(APEX_DATA_PARSER.PARSE(',
'            p_content           => f.blob_content,',
'            p_file_name         => f.name,',
'            p_skip_rows         => 1',
'        )) p',
'        WHERE f.name = :P7_FILE',
'    ) LOOP',
'        BEGIN',
'            IF rec.company IS NULL THEN',
'                v_error_message := ''Kolom COMPANY tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''COMPANY'', v_error_message);',
'            END IF;',
'',
'            IF rec.period IS NULL THEN',
'                v_error_message := ''Kolom PERIOD tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''PERIOD'', v_error_message);',
'            END IF;',
'',
'            IF rec.directorate IS NULL THEN',
'                v_error_message := ''Kolom DIRECTORATE tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''DIRECTORATE'', v_error_message);',
'            END IF;',
'',
'            IF rec.risk_owner IS NULL THEN',
'                v_error_message := ''Kolom RISK_OWNER tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_OWNER'', v_error_message);',
'            END IF;',
'',
'            IF rec.risk_id IS NULL THEN',
'                v_error_message := ''Kolom RISK_ID tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_ID'', v_error_message);',
'            END IF;',
'',
'            IF rec.inherent_loss_event IS NULL THEN',
'                v_error_message := ''Kolom INHERENT_LOSS_EVENT tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''INHERENT_LOSS_EVENT'', v_error_message);',
'            END IF;',
'',
'            IF rec.risk_category IS NULL THEN',
'                v_error_message := ''Kolom RISK_CATEGORY tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_CATEGORY'', v_error_message);',
'            END IF;',
'',
'            -- Validasi COMPANY',
'            SELECT COUNT(*)',
'            INTO v_valid_company_count',
'            FROM XTD_PRTDV_COMPANY',
'            WHERE company_name = rec.company;',
'',
'            IF v_valid_company_count = 0 THEN',
'                v_error_message := ''COMPANY "'' || rec.company || ''" tidak terdaftar di tabel XTD_PRTDV_COMPANY.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''COMPANY'', v_error_message);',
'            END IF;',
'',
'            -- Validasi DIRECTORATE',
'            SELECT COUNT(*)',
'            INTO v_valid_directorate_count',
'            FROM XTD_PRTDV_DIRECTORATE',
'            WHERE directorate = rec.directorate;',
'',
'            IF v_valid_directorate_count = 0 THEN',
'                v_error_message := ''DIRECTORATE "'' || rec.directorate || ''" tidak terdaftar di tabel XTD_PRTDV_DIRECTORATE.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''DIRECTORATE'', v_error_message);',
'            END IF;',
'',
'            -- Validasi DIVISION',
'            SELECT COUNT(*)',
'            INTO v_valid_division_count',
'            FROM XTD_PRTDV_DIVISION',
'            WHERE division = rec.division;',
'',
'            IF v_valid_division_count = 0 THEN',
'                v_error_message := ''DIVISION "'' || rec.division || ''" tidak terdaftar di tabel XTD_PRTDV_DIVISION.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''DIVISION'', v_error_message);',
'            END IF;',
'',
'            -- Validasi RISK_OWNER (DEPARTMENT)',
'            SELECT COUNT(*)',
'            INTO v_valid_risk_owner_count',
'            FROM XTD_PRTDV_DEPARTMENT',
'            WHERE department = rec.risk_owner;',
'',
'            IF v_valid_risk_owner_count = 0 THEN',
'                v_error_message := ''RISK_OWNER "'' || rec.risk_owner || ''" tidak terdaftar di tabel XTD_PRTDV_DEPARTMENT.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_OWNER'', v_error_message);',
'            END IF;',
'',
'            -- Validasi Kombinasi nilai COMPANY, DIRECTORATE, DIVISION, dan RISK_OWNER',
'            SELECT COUNT(*)',
'            INTO v_valid_dept_count',
'            FROM XTD_PRTDV_DEPTLIST',
'            WHERE company = rec.company',
'              AND directorate = rec.directorate',
'              AND division = rec.division',
'              AND department = rec.risk_owner;',
'',
'            IF v_valid_dept_count = 0 THEN',
'                v_error_message := ''Kombinasi COMPANY, DIRECTORATE, DIVISION, dan RISK_OWNER tidak terdaftar di database.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''Semua Kolom'', v_error_message);',
'            END IF;',
'',
'        EXCEPTION',
'            WHEN OTHERS THEN',
'                NULL;',
'        END;',
'    END LOOP;',
'',
'    COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13774201783024752780)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>48710351621489129
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13774693903154072488)
,p_process_sequence=>100
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Validate Duplicates Data_2'
,p_static_id=>'validate-duplicates-data-3'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_error_message       VARCHAR2(4000);',
'    v_count               NUMBER;',
'    v_valid_company_count NUMBER;',
'    v_valid_directorate_count NUMBER;',
'    v_valid_division_count NUMBER;',
'    v_valid_risk_owner_count NUMBER;',
'    v_valid_dept_count    NUMBER;',
'    v_file_name           VARCHAR2(255);',
'    v_original_filename   VARCHAR2(255);',
'    v_valid_category_count NUMBER;',
'    ',
'BEGIN',
'    ',
'    SELECT filename',
'    INTO v_original_filename ',
'    FROM apex_application_temp_files',
'    WHERE name = :P7_FILE;',
'',
'    FOR rec IN (',
'        SELECT p.line_number - 1 AS line_number,',
'               p.col001 AS company,',
'               p.col002 AS period,',
'               p.col003 AS directorate,',
'               p.col004 AS division,',
'               p.col005 AS risk_owner,',
'               p.col006 AS risk_id,',
'               p.col010 AS inherent_loss_event,',
'               p.col014 AS risk_category',
'        FROM apex_application_temp_files f',
'        CROSS JOIN TABLE(APEX_DATA_PARSER.PARSE(',
'            p_content           => f.blob_content,',
'            p_file_name         => f.name,',
'            p_skip_rows         => 1',
'        )) p',
'        WHERE f.name = :P7_FILE',
'    ) LOOP',
'        BEGIN',
'            IF rec.company IS NULL THEN',
'                v_error_message := ''Kolom COMPANY tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''COMPANY'', v_error_message);',
'            END IF;',
'',
'            IF rec.period IS NULL THEN',
'                v_error_message := ''Kolom PERIOD tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''PERIOD'', v_error_message);',
'            END IF;',
'',
'            IF rec.directorate IS NULL THEN',
'                v_error_message := ''Kolom DIRECTORATE tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''DIRECTORATE'', v_error_message);',
'            END IF;',
'',
'            IF rec.risk_owner IS NULL THEN',
'                v_error_message := ''Kolom RISK_OWNER tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_OWNER'', v_error_message);',
'            END IF;',
'',
'            IF rec.risk_id IS NULL THEN',
'                v_error_message := ''Kolom RISK_ID tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_ID'', v_error_message);',
'            END IF;',
'',
'            IF rec.inherent_loss_event IS NULL THEN',
'                v_error_message := ''Kolom INHERENT_LOSS_EVENT tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''INHERENT_LOSS_EVENT'', v_error_message);',
'            END IF;',
'',
'            IF rec.risk_category IS NULL THEN',
'                v_error_message := ''Kolom RISK_CATEGORY tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_CATEGORY'', v_error_message);',
'            END IF;',
'',
'            -- Validasi COMPANY',
'            SELECT COUNT(*)',
'            INTO v_valid_company_count',
'            FROM XTD_PRTDV_COMPANY',
'            WHERE company_name = rec.company;',
'',
'            IF v_valid_company_count = 0 THEN',
'                v_error_message := ''COMPANY "'' || rec.company || ''" tidak terdaftar di tabel XTD_PRTDV_COMPANY.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''COMPANY'', v_error_message);',
'            END IF;',
'',
'            -- Validasi DIRECTORATE',
'            SELECT COUNT(*)',
'            INTO v_valid_directorate_count',
'            FROM XTD_PRTDV_DIRECTORATE',
'            WHERE directorate = rec.directorate;',
'',
'            IF v_valid_directorate_count = 0 THEN',
'                v_error_message := ''DIRECTORATE "'' || rec.directorate || ''" tidak terdaftar di tabel XTD_PRTDV_DIRECTORATE.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''DIRECTORATE'', v_error_message);',
'            END IF;',
'',
'            -- Validasi DIVISION',
'            SELECT COUNT(*)',
'            INTO v_valid_division_count',
'            FROM XTD_PRTDV_DIVISION',
'            WHERE division = rec.division;',
'',
'            IF v_valid_division_count = 0 THEN',
'                v_error_message := ''DIVISION "'' || rec.division || ''" tidak terdaftar di tabel XTD_PRTDV_DIVISION.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''DIVISION'', v_error_message);',
'            END IF;',
'',
'            -- Validasi RISK_OWNER (DEPARTMENT)',
'            SELECT COUNT(*)',
'            INTO v_valid_risk_owner_count',
'            FROM XTD_PRTDV_DEPARTMENT',
'            WHERE department = rec.risk_owner;',
'',
'            IF v_valid_risk_owner_count = 0 THEN',
'                v_error_message := ''RISK_OWNER "'' || rec.risk_owner || ''" tidak terdaftar di tabel XTD_PRTDV_DEPARTMENT.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_OWNER'', v_error_message);',
'            END IF;',
'',
'            -- Validasi Kombinasi nilai COMPANY, DIRECTORATE, DIVISION, dan RISK_OWNER',
'            IF rec.company IS NOT NULL AND rec.directorate IS NOT NULL AND rec.division IS NOT NULL AND rec.risk_owner IS NOT NULL THEN',
'                SELECT COUNT(*)',
'                INTO v_valid_dept_count',
'                FROM XTD_PRTDV_DEPTLIST',
'                WHERE company = rec.company',
'                  AND directorate = rec.directorate',
'                  AND division = rec.division',
'                  AND department = rec.risk_owner;',
'',
'                IF v_valid_dept_count = 0 THEN',
'                    v_error_message := ''Kombinasi COMPANY "'' || rec.company || ''", DIRECTORATE "'' || rec.directorate || ''", DIVISION "'' || rec.division || ''", dan RISK_OWNER "'' || rec.risk_owner || ''" tidak terdaftar di database.'';',
'                    INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                    VALUES (v_original_filename, rec.line_number, ''COMPANY / DIRECTORATE / DIVISION / RISK OWNER'', v_error_message);',
'                END IF;',
'            END IF;',
'            ',
'            -- Validasi RISK_ID, RISK_CATEGORY, dan INHERENT_LOSS_EVENT',
'            IF rec.risk_id IS NOT NULL AND rec.risk_category IS NOT NULL AND rec.inherent_loss_event IS NOT NULL THEN',
'                SELECT COUNT(*)',
'                INTO v_valid_category_count',
'                FROM XTD_PRTDV_CATEGORIES',
'                WHERE risk_id = rec.risk_id',
'                  AND category = rec.risk_category',
'                  AND inherent_loss_event = rec.inherent_loss_event',
'                --   AND PERIOD = ''2025''',
'                  AND PERIOD = NVL(',
'                    (SELECT MAX(PERIOD) ',
'                     FROM XTD_PRTDV_CATEGORIES ',
'                     WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'                    EXTRACT(YEAR FROM SYSDATE) - 1',
'                );',
'',
'                IF v_valid_category_count = 0 THEN',
'                    v_error_message := ''Kombinasi RISK_ID "'' || rec.risk_id || ''", RISK_CATEGORY "'' || rec.risk_category || ''", dan INHERENT_LOSS_EVENT "'' || rec.inherent_loss_event || ''" tidak terdaftar di tabel database.'';',
'                    INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                    VALUES (v_original_filename, rec.line_number, ''RISK_ID / RISK_CATEGORY / INHERENT_LOSS_EVENT'', v_error_message);',
'                END IF;',
'            END IF;',
'',
'        EXCEPTION',
'            WHEN OTHERS THEN',
'                NULL;',
'        END;',
'    END LOOP;',
'',
'    COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13774201783024752780)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>49150040426439019
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13774694178701072491)
,p_process_sequence=>110
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Validate Duplicates Data_3'
,p_static_id=>'validate-duplicates-data-4'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_error_message       VARCHAR2(4000);',
'    v_count               NUMBER;',
'    v_valid_company_count NUMBER;',
'    v_valid_directorate_count NUMBER;',
'    v_valid_division_count NUMBER;',
'    v_valid_risk_owner_count NUMBER;',
'    v_valid_dept_count    NUMBER;',
'    v_file_name           VARCHAR2(255);',
'    v_original_filename   VARCHAR2(255);',
'    v_valid_category_count NUMBER;',
'    ',
'BEGIN',
'    ',
'    SELECT filename',
'    INTO v_original_filename ',
'    FROM apex_application_temp_files',
'    WHERE name = :P7_FILE;',
'',
'    FOR rec IN (',
'        SELECT p.line_number - 1 AS line_number,',
'               -- Membersihkan hanya di awal dan akhir (kiri dan kanan) untuk setiap kolom',
'               -- Izinkan tanda buka kurung ''('' di awalan dan tanda tutup kurung '')'' di akhiran',
'               REGEXP_REPLACE(REGEXP_REPLACE(p.col001, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS company,',
'               REGEXP_REPLACE(REGEXP_REPLACE(p.col002, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS period,',
'               REGEXP_REPLACE(REGEXP_REPLACE(p.col003, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS directorate,',
'               REGEXP_REPLACE(REGEXP_REPLACE(p.col004, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS division,',
'               REGEXP_REPLACE(REGEXP_REPLACE(p.col005, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS risk_owner,',
'               REGEXP_REPLACE(REGEXP_REPLACE(p.col006, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS risk_id,',
'               REGEXP_REPLACE(REGEXP_REPLACE(p.col010, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS inherent_loss_event,',
'               REGEXP_REPLACE(REGEXP_REPLACE(p.col014, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS risk_category',
'        FROM apex_application_temp_files f',
'        CROSS JOIN TABLE(APEX_DATA_PARSER.PARSE(',
'            p_content           => f.blob_content,',
'            p_file_name         => f.name,',
'            p_skip_rows         => 1',
'        )) p',
'        WHERE f.name = :P7_FILE',
'    ) LOOP',
'        BEGIN',
'            IF rec.company IS NULL THEN',
'                v_error_message := ''Kolom COMPANY tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''COMPANY'', v_error_message);',
'            END IF;',
'',
'            IF rec.period IS NULL THEN',
'                v_error_message := ''Kolom PERIOD tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''PERIOD'', v_error_message);',
'            END IF;',
'',
'            IF rec.directorate IS NULL THEN',
'                v_error_message := ''Kolom DIRECTORATE tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''DIRECTORATE'', v_error_message);',
'            END IF;',
'',
'            IF rec.risk_owner IS NULL THEN',
'                v_error_message := ''Kolom RISK_OWNER tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_OWNER'', v_error_message);',
'            END IF;',
'',
'            IF rec.risk_id IS NULL THEN',
'                v_error_message := ''Kolom RISK_ID tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_ID'', v_error_message);',
'            END IF;',
'',
'            IF rec.inherent_loss_event IS NULL THEN',
'                v_error_message := ''Kolom INHERENT_LOSS_EVENT tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''INHERENT_LOSS_EVENT'', v_error_message);',
'            END IF;',
'',
'            IF rec.risk_category IS NULL THEN',
'                v_error_message := ''Kolom RISK_CATEGORY tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_CATEGORY'', v_error_message);',
'            END IF;',
'',
'            -- Validasi COMPANY',
'            SELECT COUNT(*)',
'            INTO v_valid_company_count',
'            FROM XTD_PRTDV_COMPANY',
'            WHERE company_name = rec.company;',
'',
'            IF v_valid_company_count = 0 THEN',
'                v_error_message := ''COMPANY "'' || rec.company || ''" tidak terdaftar di tabel XTD_PRTDV_COMPANY.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''COMPANY'', v_error_message);',
'            END IF;',
'',
'            -- Validasi DIRECTORATE',
'            SELECT COUNT(*)',
'            INTO v_valid_directorate_count',
'            FROM XTD_PRTDV_DIRECTORATE',
'            WHERE directorate = rec.directorate;',
'',
'            IF v_valid_directorate_count = 0 THEN',
'                v_error_message := ''DIRECTORATE "'' || rec.directorate || ''" tidak terdaftar di tabel XTD_PRTDV_DIRECTORATE.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''DIRECTORATE'', v_error_message);',
'            END IF;',
'',
'            -- Validasi DIVISION',
'            SELECT COUNT(*)',
'            INTO v_valid_division_count',
'            FROM XTD_PRTDV_DIVISION',
'            WHERE division = rec.division;',
'',
'            IF v_valid_division_count = 0 THEN',
'                v_error_message := ''DIVISION "'' || rec.division || ''" tidak terdaftar di tabel XTD_PRTDV_DIVISION.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''DIVISION'', v_error_message);',
'            END IF;',
'',
'            -- Validasi RISK_OWNER (DEPARTMENT)',
'            SELECT COUNT(*)',
'            INTO v_valid_risk_owner_count',
'            FROM XTD_PRTDV_DEPARTMENT',
'            WHERE department = rec.risk_owner;',
'',
'            IF v_valid_risk_owner_count = 0 THEN',
'                v_error_message := ''RISK_OWNER "'' || rec.risk_owner || ''" tidak terdaftar di tabel XTD_PRTDV_DEPARTMENT.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_OWNER'', v_error_message);',
'            END IF;',
'',
'            -- Validasi Kombinasi nilai COMPANY, DIRECTORATE, DIVISION, dan RISK_OWNER',
'            -- Hanya dilakukan jika semua kolom memiliki nilai (tidak NULL)',
'            IF rec.company IS NOT NULL AND rec.directorate IS NOT NULL AND rec.division IS NOT NULL AND rec.risk_owner IS NOT NULL THEN',
'                SELECT COUNT(*)',
'                INTO v_valid_dept_count',
'                FROM XTD_PRTDV_DEPTLIST',
'                WHERE company = rec.company',
'                  AND directorate = rec.directorate',
'                  AND division = rec.division',
'                  AND department = rec.risk_owner;',
'',
'                IF v_valid_dept_count = 0 THEN',
'                    v_error_message := ''Kombinasi COMPANY "'' || rec.company || ''", DIRECTORATE "'' || rec.directorate || ''", DIVISION "'' || rec.division || ''", dan RISK_OWNER "'' || rec.risk_owner || ''" tidak terdaftar di database.'';',
'                    INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                    VALUES (v_original_filename, rec.line_number, ''COMPANY / DIRECTORATE / DIVISION / RISK OWNER'', v_error_message);',
'                END IF;',
'            END IF;',
'            ',
'            -- Validasi RISK_ID, RISK_CATEGORY, dan INHERENT_LOSS_EVENT',
'            IF rec.risk_id IS NOT NULL AND rec.risk_category IS NOT NULL AND rec.inherent_loss_event IS NOT NULL THEN',
'                SELECT COUNT(*)',
'                INTO v_valid_category_count',
'                FROM XTD_PRTDV_CATEGORIES',
'                WHERE risk_id = rec.risk_id',
'                  AND category = rec.risk_category',
'                  AND inherent_loss_event = rec.inherent_loss_event',
'                  AND PERIOD = ''2025''',
'                  AND PERIOD = NVL(',
'                    (SELECT MAX(PERIOD) ',
'                     FROM XTD_PRTDV_CATEGORIES ',
'                     WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'                    EXTRACT(YEAR FROM SYSDATE) - 1',
'                );',
'',
'                IF v_valid_category_count = 0 THEN',
'                    v_error_message := ''Kombinasi RISK_ID "'' || rec.risk_id || ''", RISK_CATEGORY "'' || rec.risk_category || ''", dan INHERENT_LOSS_EVENT "'' || rec.inherent_loss_event || ''" tidak terdaftar di tabel database.'';',
'                    INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                    VALUES (v_original_filename, rec.line_number, ''RISK_ID / RISK_CATEGORY / INHERENT_LOSS_EVENT'', v_error_message);',
'                END IF;',
'            END IF;',
'',
'        EXCEPTION',
'            WHEN OTHERS THEN',
'                NULL;',
'        END;',
'    END LOOP;',
'',
'    COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13774201783024752780)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>49150315973439022
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13774694293581072492)
,p_process_sequence=>120
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Validate Duplicates Data (FINAL)'
,p_static_id=>'validate-duplicates-data-final'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_error_message       VARCHAR2(4000);',
'    v_count               NUMBER;',
'    v_valid_company_count NUMBER;',
'    v_valid_directorate_count NUMBER;',
'    v_valid_division_count NUMBER;',
'    v_valid_risk_owner_count NUMBER;',
'    v_valid_dept_count    NUMBER;',
'    v_file_name           VARCHAR2(255);',
'    v_original_filename   VARCHAR2(255);',
'    v_valid_category_count NUMBER;',
'    ',
'BEGIN',
'    ',
'    SELECT filename',
'    INTO v_original_filename ',
'    FROM apex_application_temp_files',
'    WHERE name = :P7_FILE;',
'',
'    FOR rec IN (',
'        SELECT p.line_number - 1 AS line_number,',
'               -- Membersihkan hanya di awal dan akhir (kiri dan kanan) untuk setiap kolom',
'               -- Izinkan tanda buka kurung ''('' di awalan dan tanda tutup kurung '')'' di akhiran',
'               REGEXP_REPLACE(REGEXP_REPLACE(p.col001, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS company,',
'               REGEXP_REPLACE(REGEXP_REPLACE(p.col002, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS period,',
'               REGEXP_REPLACE(REGEXP_REPLACE(p.col003, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS directorate,',
'               REGEXP_REPLACE(REGEXP_REPLACE(p.col004, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS division,',
'               REGEXP_REPLACE(REGEXP_REPLACE(p.col005, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS risk_owner,',
'               -- Ubah semua huruf pada Risk ID menjadi huruf besar (capitalized)',
'               UPPER(REGEXP_REPLACE(REGEXP_REPLACE(p.col006, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''')) AS risk_id,',
'               REGEXP_REPLACE(REGEXP_REPLACE(p.col010, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS inherent_loss_event,',
'               -- Ubah huruf pertama setiap kata pada Risk Category menjadi huruf besar (jika dipisahkan oleh spasi)',
'               CASE ',
'                   WHEN INSTR(p.col014, '' '') > 0 THEN INITCAP(p.col014) -- Jika ada spasi, gunakan INITCAP',
'                   ELSE p.col014 -- Jika tidak ada spasi, biarkan aslinya',
'               END AS risk_category',
'        FROM apex_application_temp_files f',
'        CROSS JOIN TABLE(APEX_DATA_PARSER.PARSE(',
'            p_content           => f.blob_content,',
'            p_file_name         => f.name,',
'            p_skip_rows         => 1',
'        )) p',
'        WHERE f.name = :P7_FILE',
'    ) LOOP',
'        BEGIN',
'            IF rec.company IS NULL THEN',
'                v_error_message := ''Kolom COMPANY tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''COMPANY'', v_error_message);',
'            END IF;',
'',
'            IF rec.period IS NULL THEN',
'                v_error_message := ''Kolom PERIOD tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''PERIOD'', v_error_message);',
'            END IF;',
'',
'            IF rec.directorate IS NULL THEN',
'                v_error_message := ''Kolom DIRECTORATE tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''DIRECTORATE'', v_error_message);',
'            END IF;',
'',
'            IF rec.risk_owner IS NULL THEN',
'                v_error_message := ''Kolom RISK_OWNER tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_OWNER'', v_error_message);',
'            END IF;',
'',
'            IF rec.risk_id IS NULL THEN',
'                v_error_message := ''Kolom RISK_ID tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_ID'', v_error_message);',
'            END IF;',
'',
'            IF rec.inherent_loss_event IS NULL THEN',
'                v_error_message := ''Kolom INHERENT_LOSS_EVENT tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''INHERENT_LOSS_EVENT'', v_error_message);',
'            END IF;',
'',
'            IF rec.risk_category IS NULL THEN',
'                v_error_message := ''Kolom RISK_CATEGORY tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_CATEGORY'', v_error_message);',
'            END IF;',
'',
'            -- Validasi COMPANY',
'            SELECT COUNT(*)',
'            INTO v_valid_company_count',
'            FROM XTD_PRTDV_COMPANY',
'            WHERE company_name = rec.company;',
'',
'            IF v_valid_company_count = 0 THEN',
'                v_error_message := ''COMPANY "'' || rec.company || ''" tidak terdaftar di tabel XTD_PRTDV_COMPANY.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''COMPANY'', v_error_message);',
'            END IF;',
'',
'            -- Validasi DIRECTORATE',
'            SELECT COUNT(*)',
'            INTO v_valid_directorate_count',
'            FROM XTD_PRTDV_DIRECTORATE',
'            WHERE directorate = rec.directorate;',
'',
'            IF v_valid_directorate_count = 0 THEN',
'                v_error_message := ''DIRECTORATE "'' || rec.directorate || ''" tidak terdaftar di tabel XTD_PRTDV_DIRECTORATE.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''DIRECTORATE'', v_error_message);',
'            END IF;',
'',
'            -- Validasi DIVISION',
'            SELECT COUNT(*)',
'            INTO v_valid_division_count',
'            FROM XTD_PRTDV_DIVISION',
'            WHERE division = rec.division;',
'',
'            IF v_valid_division_count = 0 THEN',
'                v_error_message := ''DIVISION "'' || rec.division || ''" tidak terdaftar di tabel XTD_PRTDV_DIVISION.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''DIVISION'', v_error_message);',
'            END IF;',
'',
'            -- Validasi RISK_OWNER (DEPARTMENT)',
'            SELECT COUNT(*)',
'            INTO v_valid_risk_owner_count',
'            FROM XTD_PRTDV_DEPARTMENT',
'            WHERE department = rec.risk_owner;',
'',
'            IF v_valid_risk_owner_count = 0 THEN',
'                v_error_message := ''RISK_OWNER "'' || rec.risk_owner || ''" tidak terdaftar di tabel XTD_PRTDV_DEPARTMENT.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_OWNER'', v_error_message);',
'            END IF;',
'',
'            -- Validasi Kombinasi nilai COMPANY, DIRECTORATE, DIVISION, dan RISK_OWNER',
'            -- Hanya dilakukan jika semua kolom memiliki nilai (tidak NULL)',
'            IF rec.company IS NOT NULL AND rec.directorate IS NOT NULL AND rec.division IS NOT NULL AND rec.risk_owner IS NOT NULL THEN',
'                SELECT COUNT(*)',
'                INTO v_valid_dept_count',
'                FROM XTD_PRTDV_DEPTLIST',
'                WHERE company = rec.company',
'                  AND directorate = rec.directorate',
'                  AND division = rec.division',
'                  AND department = rec.risk_owner;',
'',
'                IF v_valid_dept_count = 0 THEN',
'                    v_error_message := ''Kombinasi COMPANY "'' || rec.company || ''", DIRECTORATE "'' || rec.directorate || ''", DIVISION "'' || rec.division || ''", dan RISK_OWNER "'' || rec.risk_owner || ''" tidak terdaftar di database.'';',
'                    INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                    VALUES (v_original_filename, rec.line_number, ''COMPANY / DIRECTORATE / DIVISION / RISK OWNER'', v_error_message);',
'                END IF;',
'            END IF;',
'            ',
'            -- Validasi RISK_ID, RISK_CATEGORY, dan INHERENT_LOSS_EVENT',
'            IF rec.risk_id IS NOT NULL AND rec.risk_category IS NOT NULL AND rec.inherent_loss_event IS NOT NULL THEN',
'                SELECT COUNT(*)',
'                INTO v_valid_category_count',
'                FROM XTD_PRTDV_CATEGORIES',
'                WHERE risk_id = rec.risk_id',
'                  AND category = rec.risk_category',
'                  AND inherent_loss_event = rec.inherent_loss_event',
'                --   AND PERIOD = ''2025''',
'                  AND PERIOD = NVL(',
'                    (SELECT MAX(PERIOD) ',
'                     FROM XTD_PRTDV_CATEGORIES ',
'                     WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'                    EXTRACT(YEAR FROM SYSDATE) - 1',
'                );',
'',
'                IF v_valid_category_count = 0 THEN',
'                    v_error_message := ''Kombinasi RISK_ID "'' || rec.risk_id || ''", RISK_CATEGORY "'' || rec.risk_category || ''", dan INHERENT_LOSS_EVENT "'' || rec.inherent_loss_event || ''" tidak terdaftar di tabel database.'';',
'                    INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                    VALUES (v_original_filename, rec.line_number, ''RISK_ID / RISK_CATEGORY / INHERENT_LOSS_EVENT'', v_error_message);',
'                END IF;',
'            END IF;',
'',
'        EXCEPTION',
'            WHEN OTHERS THEN',
'                NULL;',
'        END;',
'    END LOOP;',
'',
'    COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13774201783024752780)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>49150430853439023
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13774694824372072497)
,p_process_sequence=>140
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Validate Duplicates Data (FINAL bgt)'
,p_static_id=>'validate-duplicates-data-final-bgt'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_error_message       VARCHAR2(4000);',
'    v_count               NUMBER;',
'    v_valid_company_count NUMBER;',
'    v_valid_directorate_count NUMBER;',
'    v_valid_division_count NUMBER;',
'    v_valid_risk_owner_count NUMBER;',
'    v_valid_dept_count    NUMBER;',
'    v_file_name           VARCHAR2(255);',
'    v_original_filename   VARCHAR2(255);',
'    v_valid_category_count NUMBER;',
'    v_period_year         VARCHAR2(4);  -- Variabel untuk menyimpan tahun dari period',
'    ',
'BEGIN',
'    ',
'    SELECT filename',
'    INTO v_original_filename ',
'    FROM apex_application_temp_files',
'    WHERE name = :P7_FILE;',
'',
'    FOR rec IN (',
'        SELECT p.line_number - 1 AS line_number,',
'               p.col001 AS company,',
'               p.col002 AS period,',
'               p.col003 AS directorate,',
'               p.col004 AS division,',
'               p.col005 AS risk_owner,',
'               UPPER(p.col006) AS risk_id,',
'               -- Ganti _x000D_ dengan karakter Enter (newline)',
'               REPLACE(p.col010, ''_x000D_'', CHR(10)) AS inherent_loss_event,',
'               -- Gunakan nilai asli dari col014 tanpa modifikasi apapun',
'               p.col014 AS risk_category',
'        FROM apex_application_temp_files f',
'        CROSS JOIN TABLE(APEX_DATA_PARSER.PARSE(',
'            p_content           => f.blob_content,',
'            p_file_name         => f.name,',
'            p_skip_rows         => 1',
'        )) p',
'        WHERE f.name = :P7_FILE',
'    ) LOOP',
'        BEGIN',
'            IF rec.company IS NULL THEN',
'                v_error_message := ''Kolom COMPANY tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''COMPANY'', v_error_message);',
'            END IF;',
'',
'            IF rec.period IS NULL THEN',
'                v_error_message := ''Kolom PERIOD tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''PERIOD'', v_error_message);',
'            END IF;',
'',
'            IF rec.directorate IS NULL THEN',
'                v_error_message := ''Kolom DIRECTORATE tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''DIRECTORATE'', v_error_message);',
'            END IF;',
'',
'            IF rec.risk_owner IS NULL THEN',
'                v_error_message := ''Kolom RISK_OWNER tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_OWNER'', v_error_message);',
'            END IF;',
'',
'            IF rec.risk_id IS NULL THEN',
'                v_error_message := ''Kolom RISK_ID tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_ID'', v_error_message);',
'            END IF;',
'',
'            IF rec.inherent_loss_event IS NULL THEN',
'                v_error_message := ''Kolom INHERENT_LOSS_EVENT tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''INHERENT_LOSS_EVENT'', v_error_message);',
'            END IF;',
'',
'            IF rec.risk_category IS NULL THEN',
'                v_error_message := ''Kolom RISK_CATEGORY tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_CATEGORY'', v_error_message);',
'            END IF;',
'',
'            -- Validasi COMPANY',
'            SELECT COUNT(*)',
'            INTO v_valid_company_count',
'            FROM XTD_PRTDV_COMPANY',
'            WHERE company_name = rec.company;',
'',
'            IF v_valid_company_count = 0 THEN',
'                v_error_message := ''COMPANY "'' || rec.company || ''" tidak terdaftar di tabel XTD_PRTDV_COMPANY.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''COMPANY'', v_error_message);',
'            END IF;',
'',
'            -- Validasi DIRECTORATE',
'            SELECT COUNT(*)',
'            INTO v_valid_directorate_count',
'            FROM XTD_PRTDV_DIRECTORATE',
'            WHERE directorate = rec.directorate;',
'',
'            IF v_valid_directorate_count = 0 THEN',
'                v_error_message := ''DIRECTORATE "'' || rec.directorate || ''" tidak terdaftar di tabel XTD_PRTDV_DIRECTORATE.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''DIRECTORATE'', v_error_message);',
'            END IF;',
'',
'            -- Validasi DIVISION',
'            SELECT COUNT(*)',
'            INTO v_valid_division_count',
'            FROM XTD_PRTDV_DIVISION',
'            WHERE division = rec.division;',
'',
'            IF v_valid_division_count = 0 THEN',
'                v_error_message := ''DIVISION "'' || rec.division || ''" tidak terdaftar di tabel XTD_PRTDV_DIVISION.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''DIVISION'', v_error_message);',
'            END IF;',
'',
'            -- Validasi RISK_OWNER (DEPARTMENT)',
'            SELECT COUNT(*)',
'            INTO v_valid_risk_owner_count',
'            FROM XTD_PRTDV_DEPTLIST',
'            WHERE department = rec.risk_owner;',
'',
'            IF v_valid_risk_owner_count = 0 THEN',
'                v_error_message := ''RISK_OWNER "'' || rec.risk_owner || ''" tidak terdaftar di tabel XTD_PRTDV_DEPARTMENT.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_OWNER'', v_error_message);',
'            END IF;',
'',
'            -- Validasi Kombinasi nilai COMPANY, DIRECTORATE, DIVISION, dan RISK_OWNER',
'            -- Hanya dilakukan jika semua kolom memiliki nilai (tidak NULL)',
'            IF rec.company IS NOT NULL AND rec.directorate IS NOT NULL AND rec.division IS NOT NULL AND rec.risk_owner IS NOT NULL THEN',
'                SELECT COUNT(*)',
'                INTO v_valid_dept_count',
'                FROM XTD_PRTDV_DEPTLIST',
'                WHERE company = rec.company',
'                  AND directorate = rec.directorate',
'                  AND division = rec.division',
'                  AND department = rec.risk_owner;',
'',
'                IF v_valid_dept_count = 0 THEN',
'                    v_error_message := ''Kombinasi COMPANY "'' || rec.company || ''", DIRECTORATE "'' || rec.directorate || ''", DIVISION "'' || rec.division || ''", dan RISK_OWNER "'' || rec.risk_owner || ''" tidak terdaftar di database.'';',
'                    INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                    VALUES (v_original_filename, rec.line_number, ''COMPANY / DIRECTORATE / DIVISION / RISK OWNER'', v_error_message);',
'                END IF;',
'            END IF;',
'            ',
'            -- Ekstraksi tahun dari kolom PERIOD (misal: ''Q4-2024'' -> ''2024'')',
'            v_period_year := REGEXP_SUBSTR(rec.period, ''[0-9]{4}'');',
'            ',
'            -- Validasi RISK_ID, RISK_CATEGORY, dan INHERENT_LOSS_EVENT',
'            IF rec.risk_id IS NOT NULL AND rec.risk_category IS NOT NULL AND rec.inherent_loss_event IS NOT NULL AND v_period_year IS NOT NULL THEN',
'                SELECT COUNT(*)',
'                INTO v_valid_category_count',
'                FROM XTD_PRTDV_CATEGORIES',
'                WHERE risk_id = rec.risk_id',
'                  AND category = rec.risk_category',
'                  AND inherent_loss_event = rec.inherent_loss_event',
'                  AND PERIOD = v_period_year;',
'',
'                IF v_valid_category_count = 0 THEN',
'                    v_error_message := ''Kombinasi RISK_ID "'' || rec.risk_id || ''", RISK_CATEGORY "'' || rec.risk_category || ''", dan INHERENT_LOSS_EVENT "'' || rec.inherent_loss_event || ''" tidak terdaftar di tabel database untuk PERIOD "'' || v_period_'
||'year || ''".'';',
'                    INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                    VALUES (v_original_filename, rec.line_number, ''RISK_ID / RISK_CATEGORY / INHERENT_LOSS_EVENT / PERIOD'', v_error_message);',
'                END IF;',
'            ELSIF rec.risk_id IS NOT NULL AND rec.risk_category IS NOT NULL AND rec.inherent_loss_event IS NOT NULL AND v_period_year IS NULL THEN',
'                v_error_message := ''Format PERIOD tidak valid (harus mengandung 4 digit tahun). Nilai PERIOD: "'' || rec.period || ''".'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''PERIOD'', v_error_message);',
'            END IF;',
'',
'        EXCEPTION',
'            WHEN OTHERS THEN',
'                NULL;',
'        END;',
'    END LOOP;',
'',
'    COMMIT;',
'END;',
'',
'-- DECLARE',
'--     v_error_message       VARCHAR2(4000);',
'--     v_count               NUMBER;',
'--     v_valid_company_count NUMBER;',
'--     v_valid_directorate_count NUMBER;',
'--     v_valid_division_count NUMBER;',
'--     v_valid_risk_owner_count NUMBER;',
'--     v_valid_dept_count    NUMBER;',
'--     v_file_name           VARCHAR2(255);',
'--     v_original_filename   VARCHAR2(255);',
'--     v_valid_category_count NUMBER;',
'    ',
'-- BEGIN',
'    ',
'--     SELECT filename',
'--     INTO v_original_filename ',
'--     FROM apex_application_temp_files',
'--     WHERE name = :P7_FILE;',
'',
'--     FOR rec IN (',
'--         SELECT p.line_number - 1 AS line_number,',
'--                -- Membersihkan hanya di awal dan akhir (kiri dan kanan) untuk setiap kolom',
'--                -- Izinkan tanda buka kurung ''('' di awalan, tanda tutup kurung '')'' di akhiran, dan garis miring ''/'' di manapun',
'--                REGEXP_REPLACE(REGEXP_REPLACE(p.col001, ''^[^a-zA-Z0-9(/]+'', ''''), ''[^a-zA-Z0-9/)]+$'', '''') AS company,',
'--                p.col002 AS period,',
'--                REGEXP_REPLACE(REGEXP_REPLACE(p.col003, ''^[^a-zA-Z0-9(/]+'', ''''), ''[^a-zA-Z0-9/)]+$'', '''') AS directorate,',
'--                REGEXP_REPLACE(REGEXP_REPLACE(p.col004, ''^[^a-zA-Z0-9(/]+'', ''''), ''[^a-zA-Z0-9/)]+$'', '''') AS division,',
'--                REGEXP_REPLACE(REGEXP_REPLACE(p.col005, ''^[^a-zA-Z0-9(/]+'', ''''), ''[^a-zA-Z0-9/)]+$'', '''') AS risk_owner,',
'--                -- Ubah semua huruf pada Risk ID menjadi huruf besar (capitalized)',
'--                UPPER(REGEXP_REPLACE(REGEXP_REPLACE(p.col006, ''^[^a-zA-Z0-9(/]+'', ''''), ''[^a-zA-Z0-9/)]+$'', '''')) AS risk_id,',
'--                -- Ganti _x000D_ dengan karakter Enter (newline)',
'--                REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col010, ''^[^a-zA-Z0-9(/]+'', ''''), ''[^a-zA-Z0-9/)]+$'', ''''), ''_x000D_'', CHR(10)) AS inherent_loss_event,',
'--                -- Ubah huruf pertama setiap kata pada Risk Category menjadi huruf besar (jika dipisahkan oleh spasi)',
'--                -- Standarisasi ''Pihak Ketiga'' atau variasi kapitalisasinya menjadi ''Pihak ketiga''',
'--                CASE ',
'--                    WHEN LOWER(p.col014) = ''pihak ketiga'' THEN ''Pihak ketiga''',
'--                    WHEN INSTR(p.col014, '' '') > 0 THEN INITCAP(p.col014) -- Jika ada spasi, gunakan INITCAP',
'--                    ELSE p.col014 -- Jika tidak ada spasi, biarkan aslinya',
'--                END AS risk_category',
'--         FROM apex_application_temp_files f',
'--         CROSS JOIN TABLE(APEX_DATA_PARSER.PARSE(',
'--             p_content           => f.blob_content,',
'--             p_file_name         => f.name,',
'--             p_skip_rows         => 1',
'--         )) p',
'--         WHERE f.name = :P7_FILE',
'--     ) LOOP',
'--         BEGIN',
'--             IF rec.company IS NULL THEN',
'--                 v_error_message := ''Kolom COMPANY tidak boleh kosong.'';',
'--                 INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'--                 VALUES (v_original_filename, rec.line_number, ''COMPANY'', v_error_message);',
'--             END IF;',
'',
'--             IF rec.period IS NULL THEN',
'--                 v_error_message := ''Kolom PERIOD tidak boleh kosong.'';',
'--                 INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'--                 VALUES (v_original_filename, rec.line_number, ''PERIOD'', v_error_message);',
'--             END IF;',
'',
'--             IF rec.directorate IS NULL THEN',
'--                 v_error_message := ''Kolom DIRECTORATE tidak boleh kosong.'';',
'--                 INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'--                 VALUES (v_original_filename, rec.line_number, ''DIRECTORATE'', v_error_message);',
'--             END IF;',
'',
'--             IF rec.risk_owner IS NULL THEN',
'--                 v_error_message := ''Kolom RISK_OWNER tidak boleh kosong.'';',
'--                 INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'--                 VALUES (v_original_filename, rec.line_number, ''RISK_OWNER'', v_error_message);',
'--             END IF;',
'',
'--             IF rec.risk_id IS NULL THEN',
'--                 v_error_message := ''Kolom RISK_ID tidak boleh kosong.'';',
'--                 INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'--                 VALUES (v_original_filename, rec.line_number, ''RISK_ID'', v_error_message);',
'--             END IF;',
'',
'--             IF rec.inherent_loss_event IS NULL THEN',
'--                 v_error_message := ''Kolom INHERENT_LOSS_EVENT tidak boleh kosong.'';',
'--                 INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'--                 VALUES (v_original_filename, rec.line_number, ''INHERENT_LOSS_EVENT'', v_error_message);',
'--             END IF;',
'',
'--             IF rec.risk_category IS NULL THEN',
'--                 v_error_message := ''Kolom RISK_CATEGORY tidak boleh kosong.'';',
'--                 INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'--                 VALUES (v_original_filename, rec.line_number, ''RISK_CATEGORY'', v_error_message);',
'--             END IF;',
'',
'--             -- Validasi COMPANY',
'--             SELECT COUNT(*)',
'--             INTO v_valid_company_count',
'--             FROM XTD_PRTDV_COMPANY',
'--             WHERE company_name = rec.company;',
'',
'--             IF v_valid_company_count = 0 THEN',
'--                 v_error_message := ''COMPANY "'' || rec.company || ''" tidak terdaftar di tabel XTD_PRTDV_COMPANY.'';',
'--                 INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'--                 VALUES (v_original_filename, rec.line_number, ''COMPANY'', v_error_message);',
'--             END IF;',
'',
'--             -- Validasi DIRECTORATE',
'--             SELECT COUNT(*)',
'--             INTO v_valid_directorate_count',
'--             FROM XTD_PRTDV_DIRECTORATE',
'--             WHERE directorate = rec.directorate;',
'',
'--             IF v_valid_directorate_count = 0 THEN',
'--                 v_error_message := ''DIRECTORATE "'' || rec.directorate || ''" tidak terdaftar di tabel XTD_PRTDV_DIRECTORATE.'';',
'--                 INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'--                 VALUES (v_original_filename, rec.line_number, ''DIRECTORATE'', v_error_message);',
'--             END IF;',
'',
'--             -- Validasi DIVISION',
'--             SELECT COUNT(*)',
'--             INTO v_valid_division_count',
'--             FROM XTD_PRTDV_DIVISION',
'--             WHERE division = rec.division;',
'',
'--             IF v_valid_division_count = 0 THEN',
'--                 v_error_message := ''DIVISION "'' || rec.division || ''" tidak terdaftar di tabel XTD_PRTDV_DIVISION.'';',
'--                 INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'--                 VALUES (v_original_filename, rec.line_number, ''DIVISION'', v_error_message);',
'--             END IF;',
'',
'--             -- Validasi RISK_OWNER (DEPARTMENT)',
'--             SELECT COUNT(*)',
'--             INTO v_valid_risk_owner_count',
'--             FROM XTD_PRTDV_DEPTLIST',
'--             WHERE department = rec.risk_owner;',
'',
'--             IF v_valid_risk_owner_count = 0 THEN',
'--                 v_error_message := ''RISK_OWNER "'' || rec.risk_owner || ''" tidak terdaftar di tabel XTD_PRTDV_DEPARTMENT.'';',
'--                 INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'--                 VALUES (v_original_filename, rec.line_number, ''RISK_OWNER'', v_error_message);',
'--             END IF;',
'',
'--             -- Validasi Kombinasi nilai COMPANY, DIRECTORATE, DIVISION, dan RISK_OWNER',
'--             -- Hanya dilakukan jika semua kolom memiliki nilai (tidak NULL)',
'--             IF rec.company IS NOT NULL AND rec.directorate IS NOT NULL AND rec.division IS NOT NULL AND rec.risk_owner IS NOT NULL THEN',
'--                 SELECT COUNT(*)',
'--                 INTO v_valid_dept_count',
'--                 FROM XTD_PRTDV_DEPTLIST',
'--                 WHERE company = rec.company',
'--                   AND directorate = rec.directorate',
'--                   AND division = rec.division',
'--                   AND department = rec.risk_owner;',
'',
'--                 IF v_valid_dept_count = 0 THEN',
'--                     v_error_message := ''Kombinasi COMPANY "'' || rec.company || ''", DIRECTORATE "'' || rec.directorate || ''", DIVISION "'' || rec.division || ''", dan RISK_OWNER "'' || rec.risk_owner || ''" tidak terdaftar di database.'';',
'--                     INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'--                     VALUES (v_original_filename, rec.line_number, ''COMPANY / DIRECTORATE / DIVISION / RISK OWNER'', v_error_message);',
'--                 END IF;',
'--             END IF;',
'            ',
'--             -- Validasi RISK_ID, RISK_CATEGORY, dan INHERENT_LOSS_EVENT',
'--             IF rec.risk_id IS NOT NULL AND rec.risk_category IS NOT NULL AND rec.inherent_loss_event IS NOT NULL THEN',
'--                 SELECT COUNT(*)',
'--                 INTO v_valid_category_count',
'--                 FROM XTD_PRTDV_CATEGORIES',
'--                 WHERE risk_id = rec.risk_id',
'--                   AND category = rec.risk_category',
'--                   AND inherent_loss_event = rec.inherent_loss_event',
'--                   AND PERIOD = rec.PERIOD;',
'',
'--                 IF v_valid_category_count = 0 THEN',
'--                     v_error_message := ''Kombinasi RISK_ID "'' || rec.risk_id || ''", RISK_CATEGORY "'' || rec.risk_category || ''", dan INHERENT_LOSS_EVENT "'' || rec.inherent_loss_event || ''" tidak terdaftar di tabel database.'';',
'--                     INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'--                     VALUES (v_original_filename, rec.line_number, ''RISK_ID / RISK_CATEGORY / INHERENT_LOSS_EVENT'', v_error_message);',
'--                 END IF;',
'--             END IF;',
'',
'--         EXCEPTION',
'--             WHEN OTHERS THEN',
'--                 NULL;',
'--         END;',
'--     END LOOP;',
'',
'--     COMMIT;',
'-- END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13774201783024752780)
,p_internal_uid=>49150961644439028
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13774694368604072493)
,p_process_sequence=>130
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Validate Duplicates Data (FINAL) rev.'
,p_static_id=>'validate-duplicates-data-final-rev'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_error_message       VARCHAR2(4000);',
'    v_count               NUMBER;',
'    v_valid_company_count NUMBER;',
'    v_valid_directorate_count NUMBER;',
'    v_valid_division_count NUMBER;',
'    v_valid_risk_owner_count NUMBER;',
'    v_valid_dept_count    NUMBER;',
'    v_file_name           VARCHAR2(255);',
'    v_original_filename   VARCHAR2(255);',
'    v_valid_category_count NUMBER;',
'    ',
'BEGIN',
'    ',
'    SELECT filename',
'    INTO v_original_filename ',
'    FROM apex_application_temp_files',
'    WHERE name = :P7_FILE;',
'',
'    FOR rec IN (',
'        SELECT p.line_number - 1 AS line_number,',
'               -- Membersihkan hanya di awal dan akhir (kiri dan kanan) untuk setiap kolom',
'               -- Izinkan tanda buka kurung ''('' di awalan dan tanda tutup kurung '')'' di akhiran',
'               REGEXP_REPLACE(REGEXP_REPLACE(p.col001, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS company,',
'               REGEXP_REPLACE(REGEXP_REPLACE(p.col002, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS period,',
'               REGEXP_REPLACE(REGEXP_REPLACE(p.col003, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS directorate,',
'               REGEXP_REPLACE(REGEXP_REPLACE(p.col004, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS division,',
'               REGEXP_REPLACE(REGEXP_REPLACE(p.col005, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''') AS risk_owner,',
'               -- Ubah semua huruf pada Risk ID menjadi huruf besar (capitalized)',
'               UPPER(REGEXP_REPLACE(REGEXP_REPLACE(p.col006, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', '''')) AS risk_id,',
'               -- Ganti _x000D_ dengan karakter Enter (newline)',
'               REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(p.col010, ''^[^a-zA-Z0-9(]+'', ''''), ''[^a-zA-Z0-9)]+$'', ''''), ''_x000D_'', CHR(10)) AS inherent_loss_event,',
'               -- Ubah huruf pertama setiap kata pada Risk Category menjadi huruf besar (jika dipisahkan oleh spasi)',
'               CASE ',
'                   WHEN INSTR(p.col014, '' '') > 0 THEN INITCAP(p.col014) -- Jika ada spasi, gunakan INITCAP',
'                   ELSE p.col014 -- Jika tidak ada spasi, biarkan aslinya',
'               END AS risk_category',
'        FROM apex_application_temp_files f',
'        CROSS JOIN TABLE(APEX_DATA_PARSER.PARSE(',
'            p_content           => f.blob_content,',
'            p_file_name         => f.name,',
'            p_skip_rows         => 1',
'        )) p',
'        WHERE f.name = :P7_FILE',
'    ) LOOP',
'        BEGIN',
'            IF rec.company IS NULL THEN',
'                v_error_message := ''Kolom COMPANY tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''COMPANY'', v_error_message);',
'            END IF;',
'',
'            IF rec.period IS NULL THEN',
'                v_error_message := ''Kolom PERIOD tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''PERIOD'', v_error_message);',
'            END IF;',
'',
'            IF rec.directorate IS NULL THEN',
'                v_error_message := ''Kolom DIRECTORATE tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''DIRECTORATE'', v_error_message);',
'            END IF;',
'',
'            IF rec.risk_owner IS NULL THEN',
'                v_error_message := ''Kolom RISK_OWNER tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_OWNER'', v_error_message);',
'            END IF;',
'',
'            IF rec.risk_id IS NULL THEN',
'                v_error_message := ''Kolom RISK_ID tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_ID'', v_error_message);',
'            END IF;',
'',
'            IF rec.inherent_loss_event IS NULL THEN',
'                v_error_message := ''Kolom INHERENT_LOSS_EVENT tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''INHERENT_LOSS_EVENT'', v_error_message);',
'            END IF;',
'',
'            IF rec.risk_category IS NULL THEN',
'                v_error_message := ''Kolom RISK_CATEGORY tidak boleh kosong.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_CATEGORY'', v_error_message);',
'            END IF;',
'',
'            -- Validasi COMPANY',
'            SELECT COUNT(*)',
'            INTO v_valid_company_count',
'            FROM XTD_PRTDV_COMPANY',
'            WHERE company_name = rec.company;',
'',
'            IF v_valid_company_count = 0 THEN',
'                v_error_message := ''COMPANY "'' || rec.company || ''" tidak terdaftar di tabel XTD_PRTDV_COMPANY.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''COMPANY'', v_error_message);',
'            END IF;',
'',
'            -- Validasi DIRECTORATE',
'            SELECT COUNT(*)',
'            INTO v_valid_directorate_count',
'            FROM XTD_PRTDV_DIRECTORATE',
'            WHERE directorate = rec.directorate;',
'',
'            IF v_valid_directorate_count = 0 THEN',
'                v_error_message := ''DIRECTORATE "'' || rec.directorate || ''" tidak terdaftar di tabel XTD_PRTDV_DIRECTORATE.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''DIRECTORATE'', v_error_message);',
'            END IF;',
'',
'            -- Validasi DIVISION',
'            SELECT COUNT(*)',
'            INTO v_valid_division_count',
'            FROM XTD_PRTDV_DIVISION',
'            WHERE division = rec.division;',
'',
'            IF v_valid_division_count = 0 THEN',
'                v_error_message := ''DIVISION "'' || rec.division || ''" tidak terdaftar di tabel XTD_PRTDV_DIVISION.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''DIVISION'', v_error_message);',
'            END IF;',
'',
'            -- Validasi RISK_OWNER (DEPARTMENT)',
'            SELECT COUNT(*)',
'            INTO v_valid_risk_owner_count',
'            FROM XTD_PRTDV_DEPARTMENT',
'            WHERE department = rec.risk_owner;',
'',
'            IF v_valid_risk_owner_count = 0 THEN',
'                v_error_message := ''RISK_OWNER "'' || rec.risk_owner || ''" tidak terdaftar di tabel XTD_PRTDV_DEPARTMENT.'';',
'                INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                VALUES (v_original_filename, rec.line_number, ''RISK_OWNER'', v_error_message);',
'            END IF;',
'',
'            -- Validasi Kombinasi nilai COMPANY, DIRECTORATE, DIVISION, dan RISK_OWNER',
'            -- Hanya dilakukan jika semua kolom memiliki nilai (tidak NULL)',
'            IF rec.company IS NOT NULL AND rec.directorate IS NOT NULL AND rec.division IS NOT NULL AND rec.risk_owner IS NOT NULL THEN',
'                SELECT COUNT(*)',
'                INTO v_valid_dept_count',
'                FROM XTD_PRTDV_DEPTLIST',
'                WHERE company = rec.company',
'                  AND directorate = rec.directorate',
'                  AND division = rec.division',
'                  AND department = rec.risk_owner;',
'',
'                IF v_valid_dept_count = 0 THEN',
'                    v_error_message := ''Kombinasi COMPANY "'' || rec.company || ''", DIRECTORATE "'' || rec.directorate || ''", DIVISION "'' || rec.division || ''", dan RISK_OWNER "'' || rec.risk_owner || ''" tidak terdaftar di database.'';',
'                    INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                    VALUES (v_original_filename, rec.line_number, ''COMPANY / DIRECTORATE / DIVISION / RISK OWNER'', v_error_message);',
'                END IF;',
'            END IF;',
'            ',
'            -- Validasi RISK_ID, RISK_CATEGORY, dan INHERENT_LOSS_EVENT',
'            IF rec.risk_id IS NOT NULL AND rec.risk_category IS NOT NULL AND rec.inherent_loss_event IS NOT NULL THEN',
'                SELECT COUNT(*)',
'                INTO v_valid_category_count',
'                FROM XTD_PRTDV_CATEGORIES',
'                WHERE risk_id = rec.risk_id',
'                  AND category = rec.risk_category',
'                  AND inherent_loss_event = rec.inherent_loss_event',
'                --   AND PERIOD = ''2025''',
'                  AND PERIOD = NVL(',
'                        (SELECT MAX(PERIOD) ',
'                         FROM XTD_PRTDV_CATEGORIES ',
'                         WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'                        EXTRACT(YEAR FROM SYSDATE) - 1',
'                    );',
'',
'                IF v_valid_category_count = 0 THEN',
'                    v_error_message := ''Kombinasi RISK_ID "'' || rec.risk_id || ''", RISK_CATEGORY "'' || rec.risk_category || ''", dan INHERENT_LOSS_EVENT "'' || rec.inherent_loss_event || ''" tidak terdaftar di tabel database.'';',
'                    INSERT INTO XTD_PRTDV_RR_FILE_PROCESSING_ERRORS (file_name, line_number, column_name, error_message)',
'                    VALUES (v_original_filename, rec.line_number, ''RISK_ID / RISK_CATEGORY / INHERENT_LOSS_EVENT'', v_error_message);',
'                END IF;',
'            END IF;',
'',
'        EXCEPTION',
'            WHEN OTHERS THEN',
'                NULL;',
'        END;',
'    END LOOP;',
'',
'    COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13774201783024752780)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>49150505876439024
);
wwv_flow_imp.component_end;
end;
/
