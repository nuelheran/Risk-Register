prompt --application/pages/page_00004
begin
--   Manifest
--     PAGE: 00004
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
 p_id=>4
,p_name=>'Risk Data Load'
,p_alias=>'RISK-DATA-LOAD'
,p_step_title=>'Risk Data Load'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(119609025999713557955)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(113577144086119603521)
,p_plug_name=>'About this page'
,p_static_id=>'about-this-page'
,p_region_template_options=>'#DEFAULT#:t-Alert--horizontal:t-Alert--defaultIcons:t-Alert--info'
,p_plug_template=>wwv_flow_imp.id(109357777768585419743)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This page allows uploading risks data in CSV, XLSX, XML or JSON file types.</p>',
''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(114381036653804187104)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357861984244419791)
,p_plug_display_sequence=>60
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_menu_id=>wwv_flow_imp.id(109357746248383419721)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>wwv_flow_imp.id(109357924295601419830)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(112707748104143248541)
,p_plug_name=>'Button Bar'
,p_static_id=>'button-bar'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--noUI'
,p_plug_template=>wwv_flow_imp.id(109357785782160419748)
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P4_FILE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(112707750118101248548)
,p_plug_name=>'Data Source'
,p_static_id=>'data-source'
,p_region_template_options=>'#DEFAULT#:t-Region--hideHeader:t-Region--noUI:t-Region--hiddenOverflow'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(112707752482920248553)
,p_plug_name=>'Loaded File'
,p_static_id=>'loaded-file'
,p_parent_plug_id=>wwv_flow_imp.id(112707750118101248548)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>40
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P4_FILE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(112707755423126248556)
,p_name=>'Preview'
,p_static_id=>'preview'
,p_template=>wwv_flow_imp.id(109357849561490419783)
,p_display_sequence=>40
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--staticRowColors:t-Report--rowHighlight:t-Report--horizontalBorders:t-Report--hideNoPagination'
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
'                  p_xlsx_sheet_name   => case when :P4_FILE_TYPE = 1 and :P4_XLSX_WORKSHEET is not null then :P4_XLSX_WORKSHEET end,',
'                  p_add_headers_row   => ''Y'',',
'                  p_csv_enclosed      => case when :P4_FILE_TYPE = 2 then ''"'' end,',
'                  p_file_charset      => case when :P4_FILE_TYPE = 2 then',
'                                             ''WE8ISO8859P1''',
'                                         else',
'                                             ''AL32UTF8''',
'                                         end,',
'                  p_max_rows          => 10 ) ) p',
' where f.name = :P4_FILE',
' and p.line_number > 1'))
,p_display_when_condition=>'P4_FILE'
,p_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P4_FILE'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(109357887728545419807)
,p_query_headings=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_col_headers varchar2(32000);',
'begin',
'    select p.line_number || '':'' || p.col001 || '':'' || p.col002 || '':'' || p.col003 || '':'' || p.col004 || '':'' || p.col005 || '':'' || ',
'           p.col006 || '':'' || p.col007 || '':'' || p.col008 || '':'' || p.col009 || '':'' || p.col010',
'      into l_col_headers',
'      from apex_application_temp_files f, ',
'           table( apex_data_parser.parse(',
'                      p_content           => f.blob_content,',
'                      p_file_name         => f.filename,',
'                      p_xlsx_sheet_name   => case when :P16_FILE_TYPE = 1 and :P16_XLSX_WORKSHEET is not null then :P16_XLSX_WORKSHEET end,',
'                      p_add_headers_row   => ''Y'',',
'                      p_csv_enclosed      => case when :P16_FILE_TYPE = 2 then ''"'' end,',
'                      p_file_charset      => case when :P16_FILE_TYPE = 2 then',
'                                                 ''WE8ISO8859P1''',
'                                             else',
'                                                 ''AL32UTF8''',
'                                             end,',
'                      p_max_rows          => 10 ) ) p',
'     where f.name = :P16_FILE',
'     and p.line_number = 1;',
'',
'    return l_col_headers;',
'end;'))
,p_query_headings_type=>'FUNCTION_BODY_RETURNING_COLON_DELIMITED_LIST'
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
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364223490465007552)
,p_query_column_id=>2
,p_column_alias=>'COL001'
,p_column_display_sequence=>2
,p_column_heading=>'Col001'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364223911652007552)
,p_query_column_id=>3
,p_column_alias=>'COL002'
,p_column_display_sequence=>3
,p_column_heading=>'Col002'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364224337659007553)
,p_query_column_id=>4
,p_column_alias=>'COL003'
,p_column_display_sequence=>4
,p_column_heading=>'Col003'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364224739662007553)
,p_query_column_id=>5
,p_column_alias=>'COL004'
,p_column_display_sequence=>5
,p_column_heading=>'Col004'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364225124684007553)
,p_query_column_id=>6
,p_column_alias=>'COL005'
,p_column_display_sequence=>6
,p_column_heading=>'Col005'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364225556540007554)
,p_query_column_id=>7
,p_column_alias=>'COL006'
,p_column_display_sequence=>7
,p_column_heading=>'Col006'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364225906173007554)
,p_query_column_id=>8
,p_column_alias=>'COL007'
,p_column_display_sequence=>8
,p_column_heading=>'Col007'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364226372938007554)
,p_query_column_id=>9
,p_column_alias=>'COL008'
,p_column_display_sequence=>9
,p_column_heading=>'Col008'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364226749261007554)
,p_query_column_id=>10
,p_column_alias=>'COL009'
,p_column_display_sequence=>10
,p_column_heading=>'Col009'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364227171838007555)
,p_query_column_id=>11
,p_column_alias=>'COL010'
,p_column_display_sequence=>11
,p_column_heading=>'Col010'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364223157282007552)
,p_query_column_id=>1
,p_column_alias=>'LINE_NUMBER'
,p_column_display_sequence=>1
,p_column_heading=>'Line Number'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(113577168734777708089)
,p_name=>'Risk Register'
,p_static_id=>'risk-register'
,p_template=>wwv_flow_imp.id(109357801811297419757)
,p_display_sequence=>50
,p_include_in_reg_disp_sel_yn=>'Y'
,p_region_template_options=>'#DEFAULT#:is-collapsed:t-Region--noBorder:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--staticRowColors:t-Report--rowHighlightOff:t-Report--horizontalBorders'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'TABLE'
,p_query_table=>'XTD_PRTDV_DEPT_KPI'
,p_include_rowid_column=>false
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(109357887728545419807)
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364013467831062699)
,p_query_column_id=>34
,p_column_alias=>'COMPANY'
,p_column_display_sequence=>50
,p_column_heading=>'Company'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364014054699062705)
,p_query_column_id=>40
,p_column_alias=>'COMPANY_ID'
,p_column_display_sequence=>410
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364012987592062695)
,p_query_column_id=>30
,p_column_alias=>'CREATED_BY'
,p_column_display_sequence=>380
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364012937341062694)
,p_query_column_id=>29
,p_column_alias=>'CREATED_DATE'
,p_column_display_sequence=>370
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364014310098062708)
,p_query_column_id=>43
,p_column_alias=>'DEPARTMENT_ID'
,p_column_display_sequence=>440
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364013948523062704)
,p_query_column_id=>39
,p_column_alias=>'DIRECTORATE'
,p_column_display_sequence=>60
,p_column_heading=>'Directorate'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364014143192062706)
,p_query_column_id=>41
,p_column_alias=>'DIRECTORATE_ID'
,p_column_display_sequence=>420
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364013644225062701)
,p_query_column_id=>36
,p_column_alias=>'DIVISION'
,p_column_display_sequence=>80
,p_column_heading=>'Division'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364014275417062707)
,p_query_column_id=>42
,p_column_alias=>'DIVISION_ID'
,p_column_display_sequence=>430
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364012617850062691)
,p_query_column_id=>26
,p_column_alias=>'EXPECTED_RISK_IMPACT'
,p_column_display_sequence=>340
,p_column_heading=>'Expected Risk Impact'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364012784306062692)
,p_query_column_id=>27
,p_column_alias=>'EXPECTED_RISK_LIKELIHOOD'
,p_column_display_sequence=>350
,p_column_heading=>'Expected Risk Likelihood'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364012852044062693)
,p_query_column_id=>28
,p_column_alias=>'EXPECTED_RISK_OVERALL'
,p_column_display_sequence=>360
,p_column_heading=>'Expected Risk Overall'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364010089137062666)
,p_query_column_id=>1
,p_column_alias=>'ID'
,p_column_display_sequence=>10
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364010784592062672)
,p_query_column_id=>7
,p_column_alias=>'INHERENT_CAUSE'
,p_column_display_sequence=>150
,p_column_heading=>'Cause'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364010802574062673)
,p_query_column_id=>8
,p_column_alias=>'INHERENT_CONSEQUENCES'
,p_column_display_sequence=>160
,p_column_heading=>'Consequences'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364011598222062681)
,p_query_column_id=>16
,p_column_alias=>'INHERENT_EXISTING_CONTROL'
,p_column_display_sequence=>240
,p_column_heading=>'Inherent Existing Control'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364011112539062676)
,p_query_column_id=>11
,p_column_alias=>'INHERENT_IMPACT'
,p_column_display_sequence=>190
,p_column_heading=>'Inherent Impact'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364011477278062679)
,p_query_column_id=>14
,p_column_alias=>'INHERENT_IMPACT_REASON'
,p_column_display_sequence=>220
,p_column_heading=>'Inherent Impact Reason'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364011211198062677)
,p_query_column_id=>12
,p_column_alias=>'INHERENT_LIKELIHOOD'
,p_column_display_sequence=>200
,p_column_heading=>'Inherent Likelihood'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364011581653062680)
,p_query_column_id=>15
,p_column_alias=>'INHERENT_LIKELIHOOD_REASON'
,p_column_display_sequence=>230
,p_column_heading=>'Inherent Likelihood Reason'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364010614927062671)
,p_query_column_id=>6
,p_column_alias=>'INHERENT_LOSS_EVENT'
,p_column_display_sequence=>140
,p_column_heading=>'Risk/Loss Event/ Issue'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364010963043062674)
,p_query_column_id=>9
,p_column_alias=>'INHERENT_OPPORTUNITY'
,p_column_display_sequence=>170
,p_column_heading=>'Opportunity'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364011301146062678)
,p_query_column_id=>13
,p_column_alias=>'INHERENT_OVERALL'
,p_column_display_sequence=>210
,p_column_heading=>'Inherent Overall'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364010584018062670)
,p_query_column_id=>5
,p_column_alias=>'INHERENT_RISK'
,p_column_display_sequence=>130
,p_column_heading=>'What Could Go Wrong?'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364010376890062668)
,p_query_column_id=>3
,p_column_alias=>'KPI'
,p_column_display_sequence=>110
,p_column_heading=>'KPI'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364010426101062669)
,p_query_column_id=>4
,p_column_alias=>'KPI_ACTIVITY'
,p_column_display_sequence=>120
,p_column_heading=>'Activity'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364010236502062667)
,p_query_column_id=>2
,p_column_alias=>'KPI_ID'
,p_column_display_sequence=>20
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364013522562062700)
,p_query_column_id=>35
,p_column_alias=>'PERIOD'
,p_column_display_sequence=>40
,p_column_heading=>'Periode'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364012405304062689)
,p_query_column_id=>24
,p_column_alias=>'RESIDUAL_DUE_DATE'
,p_column_display_sequence=>320
,p_column_heading=>'Due Date'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364011781371062682)
,p_query_column_id=>17
,p_column_alias=>'RESIDUAL_IMPACT'
,p_column_display_sequence=>250
,p_column_heading=>'Residual Impact'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364012099591062686)
,p_query_column_id=>21
,p_column_alias=>'RESIDUAL_IMPACT_REASON'
,p_column_display_sequence=>290
,p_column_heading=>'Residual Impact Reason'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364011812354062683)
,p_query_column_id=>18
,p_column_alias=>'RESIDUAL_LIKELIHOOD'
,p_column_display_sequence=>260
,p_column_heading=>'Residual Likelihood'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364012214535062687)
,p_query_column_id=>22
,p_column_alias=>'RESIDUAL_LIKELIHOOD_REASON'
,p_column_display_sequence=>300
,p_column_heading=>'Residual Likelihood Reason'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364011890445062684)
,p_query_column_id=>19
,p_column_alias=>'RESIDUAL_OVERALL'
,p_column_display_sequence=>270
,p_column_heading=>'Residual Overall'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364012525371062690)
,p_query_column_id=>25
,p_column_alias=>'RESIDUAL_TREATMENT_PIC'
,p_column_display_sequence=>330
,p_column_heading=>'PIC'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364012339595062688)
,p_query_column_id=>23
,p_column_alias=>'RESIDUAL_TREATMENT_PLAN'
,p_column_display_sequence=>310
,p_column_heading=>'Treatment Plan'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364012083035062685)
,p_query_column_id=>20
,p_column_alias=>'RISK_ACCEPTED'
,p_column_display_sequence=>280
,p_column_heading=>'Risk Accepted?'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364011000567062675)
,p_query_column_id=>10
,p_column_alias=>'RISK_CATEGORY'
,p_column_display_sequence=>180
,p_column_heading=>'Risk Category'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364013878947062703)
,p_query_column_id=>38
,p_column_alias=>'RISK_DESCRIPTION'
,p_column_display_sequence=>100
,p_column_heading=>'Risk Description'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364013340179062698)
,p_query_column_id=>33
,p_column_alias=>'RISK_ID'
,p_column_display_sequence=>30
,p_column_heading=>'Risk ID'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364013774751062702)
,p_query_column_id=>37
,p_column_alias=>'RISK_OWNER'
,p_column_display_sequence=>90
,p_column_heading=>'Risk Owner'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364013234665062697)
,p_query_column_id=>32
,p_column_alias=>'UPDATED_BY'
,p_column_display_sequence=>400
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109364013173941062696)
,p_query_column_id=>31
,p_column_alias=>'UPDATED_DATE'
,p_column_display_sequence=>390
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(112707750476190248548)
,p_plug_name=>'Upload a File'
,p_static_id=>'upload-a-file'
,p_parent_plug_id=>wwv_flow_imp.id(112707750118101248548)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>30
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NULL'
,p_plug_display_when_condition=>'P4_FILE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109364218895418007538)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(112707748104143248541)
,p_button_name=>'CLEAR'
,p_static_id=>'clear'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_image_alt=>'Clear'
,p_button_position=>'NEXT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109364219369421007539)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(112707748104143248541)
,p_button_name=>'LOAD'
,p_static_id=>'load'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Load Data'
,p_button_position=>'NEXT'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(112707753874698248567)
,p_name=>'P4_ERROR_ROW_COUNT'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(112707750476190248548)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(112707753485603248564)
,p_name=>'P4_FILE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(112707750476190248548)
,p_prompt=>'Upload a File'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_FILE'
,p_grid_label_column_span=>0
,p_field_template=>wwv_flow_imp.id(109357919985797419827)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--stretchInputs'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'allow_copy_paste', 'N',
  'allow_multiple_files', 'N',
  'display_as', 'DROPZONE_BLOCK',
  'dropzone_description', 'Supported formats CSV, TXT, XLSX, XML, JSON',
  'max_file_size', '5000',
  'purge_file_at', 'SESSION',
  'storage_type', 'APEX_APPLICATION_TEMP_FILES')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(112707756750582248570)
,p_name=>'P4_FILE_NAME'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(112707752482920248553)
,p_item_default=>'Pasted Data'
,p_prompt=>'Loaded File'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920083196419827)
,p_item_template_options=>'#DEFAULT#'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(112707768081650289449)
,p_name=>'P4_FILE_TYPE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(112707752482920248553)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(112707767144995289450)
,p_name=>'P4_PROCESSED_ROW_COUNT'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(112707750476190248548)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(112707758044798248571)
,p_name=>'P4_XLSX_WORKSHEET'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(112707752482920248553)
,p_prompt=>'XLSX Worksheet'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.sheet_display_name,',
'       p.sheet_file_name',
'  from apex_application_temp_files f,',
'       table( apex_data_parser.get_xlsx_worksheets( p_content => f.blob_content ) ) p',
' where f.name = :P4_FILE'))
,p_cHeight=>1
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_sheet_count number;',
'begin',
'    if :P4_FILE_TYPE != apex_data_parser.c_file_type_xlsx then',
'        return false;',
'    end if;',
'',
'    select count(*)',
'      into l_sheet_count',
'      from apex_application_temp_files f,',
'           table( apex_data_parser.get_xlsx_worksheets( p_content => f.blob_content ) ) p',
'     where f.name = :P4_FILE;',
'    ',
'     -- display if the XSLX file contains multiple worksheets',
'    return ( l_sheet_count > 1 );',
'exception',
'    when others then ',
'        return false;',
'end;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>wwv_flow_imp.id(109357920083196419827)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_computation(
 p_id=>wwv_flow_imp.id(109364233633629007563)
,p_computation_sequence=>10
,p_computation_item=>'P4_FILE_NAME'
,p_static_id=>'p4-file-name'
,p_computation_type=>'QUERY'
,p_computation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select filename',
'  from apex_application_temp_files ',
' where name = :P4_FILE'))
,p_compute_when=>'P4_FILE'
,p_compute_when_type=>'ITEM_IS_NOT_NULL'
);
wwv_flow_imp_page.create_page_computation(
 p_id=>wwv_flow_imp.id(109364234062855007563)
,p_computation_sequence=>10
,p_computation_item=>'P4_FILE_TYPE'
,p_static_id=>'p4-file-type'
,p_computation_type=>'EXPRESSION'
,p_computation_language=>'PLSQL'
,p_computation=>'apex_data_parser.get_file_type( p_file_name => :P4_FILE )'
,p_compute_when=>'P4_FILE'
,p_compute_when_type=>'ITEM_IS_NOT_NULL'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(109364234481814007564)
,p_validation_name=>'Is valid file type'
,p_static_id=>'is-valid-file-type'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'if :P4_FILE_TYPE in (',
'    apex_data_parser.c_file_type_csv,',
'    apex_data_parser.c_file_type_xlsx,',
'    apex_data_parser.c_file_type_xml,',
'    apex_data_parser.c_file_type_json )',
'then',
'    return true;',
'else',
'    :P4_FILE := null;',
'    return false;',
'end if;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'Invalid file type. Supported file types are CSV, TXT, XLSX, XML, JSON.'
,p_associated_item=>wwv_flow_imp.id(112707753485603248564)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109364236411516007567)
,p_name=>'Submit worksheet on change'
,p_static_id=>'submit-worksheet-on-change'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P4_XLSX_WORKSHEET'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109364236942013007567)
,p_event_id=>wwv_flow_imp.id(109364236411516007567)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_processing', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109364235566372007565)
,p_name=>'Upload a File'
,p_static_id=>'upload-a-file'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P4_FILE'
,p_condition_element=>'P4_FILE'
,p_triggering_condition_type=>'NOT_NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109364236020585007567)
,p_event_id=>wwv_flow_imp.id(109364235566372007565)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_processing', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109364234728545007564)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Cache'
,p_static_id=>'clear-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>':REQUEST = ''CLEAR'' or :P4_ERROR_ROW_COUNT = 0'
,p_process_when_type=>'EXPRESSION'
,p_process_when2=>'PLSQL'
,p_internal_uid=>25242941969670204
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109364235103093007564)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Load Data'
,p_static_id=>'load-data'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_file blob;',
'    l_load_result apex_data_loading.t_data_load_result;',
'BEGIN',
'    SELECT blob_content',
'      INTO l_file',
'      FROM apex_application_temp_files',
'     WHERE name = :P4_FILE;',
'    ',
'    if :P4_FILE_TYPE = apex_data_parser.c_file_type_csv then',
'        l_load_result := apex_data_loading.load_data (',
'                             p_static_id    => ''CSV_Load'',',
'                             p_data_to_load => l_file );',
'    elsif :P4_FILE_TYPE = apex_data_parser.c_file_type_xlsx then',
'        l_load_result := apex_data_loading.load_data (',
'                             p_static_id       => ''XLSX_Load'',',
'                             p_data_to_load    => l_file,',
'                             p_xlsx_sheet_name => :P4_XLSX_WORKSHEET );',
'    elsif :P4_FILE_TYPE = apex_data_parser.c_file_type_xml then',
'        l_load_result := apex_data_loading.load_data (',
'                             p_static_id    => ''XML_Load'',',
'                             p_data_to_load => l_file );',
'    elsif :P4_FILE_TYPE = apex_data_parser.c_file_type_json then',
'        l_load_result := apex_data_loading.load_data (',
'                             p_static_id    => ''JSON_Load'',',
'                             p_data_to_load => l_file );',
'    end if;',
'',
'    :P4_ERROR_ROW_COUNT := l_load_result.error_rows;',
'    :P4_PROCESSED_ROW_COUNT := l_load_result.processed_rows;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Failed to load &P4_ERROR_ROW_COUNT!HTML. rows.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109364219369421007539)
,p_process_success_message=>'Loaded &P4_PROCESSED_ROW_COUNT!HTML. rows.'
,p_internal_uid=>25243316517670204
);
wwv_flow_imp.component_end;
end;
/
