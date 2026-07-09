prompt --application/pages/page_00026
begin
--   Manifest
--     PAGE: 00026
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
 p_id=>26
,p_name=>'Loading to Risk Register'
,p_alias=>'LOADING-TO-RISK-REGISTER'
,p_step_title=>'Loading to Risk Register'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(119609025999713557955)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'21'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109372362021021249779)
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
 p_id=>wwv_flow_imp.id(109372362734364249780)
,p_plug_name=>'Risk Data Load'
,p_static_id=>'risk-data-load'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357839698895419778)
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ID,',
'       COMPANY,',
'       PERIOD,',
'       DIRECTORATE,',
'       DIVISION,',
'       RISK_OWNER,',
'       RISK_ID,',
'       KPI_ID,',
'       KPI,',
'       KPI_ACTIVITY,',
'       INHERENT_RISK,',
'       INHERENT_LOSS_EVENT,',
'       INHERENT_CAUSE,',
'       INHERENT_CONSEQUENCES,',
'       INHERENT_OPPORTUNITY,',
'       RISK_CATEGORY,',
'       INHERENT_IMPACT,',
'       INHERENT_LIKELIHOOD,',
'       INHERENT_OVERALL,',
'       INHERENT_IMPACT_REASON,',
'       INHERENT_LIKELIHOOD_REASON,',
'       INHERENT_EXISTING_CONTROL,',
'       RESIDUAL_IMPACT,',
'       RESIDUAL_LIKELIHOOD,',
'       RESIDUAL_OVERALL,',
'       RISK_ACCEPTED,',
'       RESIDUAL_IMPACT_REASON,',
'       RESIDUAL_LIKELIHOOD_REASON,',
'       RESIDUAL_TREATMENT_PLAN,',
'       RESIDUAL_DUE_DATE,',
'       RESIDUAL_TREATMENT_PIC,',
'       EXPECTED_RISK_IMPACT,',
'       EXPECTED_RISK_LIKELIHOOD,',
'       EXPECTED_RISK_OVERALL,',
'       COMPANY_ID,',
'       DIRECTORATE_ID,',
'       DIVISION_ID,',
'       DEPT_ID',
'  from XTD_PRTDV_DATA_LOAD'))
,p_plug_source_type=>'NATIVE_IG'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Risk Data Load'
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
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109389656538334277713)
,p_name=>'APEX$ROW_ACTION'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
,p_use_as_row_header=>false
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109389656652976277714)
,p_name=>'APEX$ROW_SELECTOR'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_multi_select', 'Y',
  'hide_control', 'N',
  'show_select_all', 'Y')).to_clob
,p_use_as_row_header=>false
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364474189938640761)
,p_name=>'COMPANY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'COMPANY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Company'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>50
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109369231732842649168)
,p_name=>'COMPANY_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'COMPANY_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>40
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>false
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109369232002980649171)
,p_name=>'DEPT_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'DEPT_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>110
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>false
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364474446992640763)
,p_name=>'DIRECTORATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'DIRECTORATE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Directorate'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>80
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109369231790604649169)
,p_name=>'DIRECTORATE_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'DIRECTORATE_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>70
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>false
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364474524910640764)
,p_name=>'DIVISION'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'DIVISION'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Division'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>100
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109369231945082649170)
,p_name=>'DIVISION_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'DIVISION_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>90
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>false
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364477228736640791)
,p_name=>'EXPECTED_RISK_IMPACT'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'EXPECTED_RISK_IMPACT'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Expected Risk Impact'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>400
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364477383493640792)
,p_name=>'EXPECTED_RISK_LIKELIHOOD'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'EXPECTED_RISK_LIKELIHOOD'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Expected Risk Likelihood'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>410
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364477482327640793)
,p_name=>'EXPECTED_RISK_OVERALL'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'EXPECTED_RISK_OVERALL'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Expected Risk Overall'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>420
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109388698511043864951)
,p_name=>'ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>true
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_include_in_export=>false
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364475385457640772)
,p_name=>'INHERENT_CAUSE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INHERENT_CAUSE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Inherent Cause'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>210
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364475481513640773)
,p_name=>'INHERENT_CONSEQUENCES'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INHERENT_CONSEQUENCES'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Inherent Consequences'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>220
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364476225694640781)
,p_name=>'INHERENT_EXISTING_CONTROL'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INHERENT_EXISTING_CONTROL'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Inherent Existing Control'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>300
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364475772548640776)
,p_name=>'INHERENT_IMPACT'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INHERENT_IMPACT'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Inherent Impact'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>250
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364476016966640779)
,p_name=>'INHERENT_IMPACT_REASON'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INHERENT_IMPACT_REASON'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Inherent Impact Reason'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>280
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364475818359640777)
,p_name=>'INHERENT_LIKELIHOOD'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INHERENT_LIKELIHOOD'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Inherent Likelihood'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>260
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364476182287640780)
,p_name=>'INHERENT_LIKELIHOOD_REASON'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INHERENT_LIKELIHOOD_REASON'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Inherent Likelihood Reason'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>290
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364475265342640771)
,p_name=>'INHERENT_LOSS_EVENT'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INHERENT_LOSS_EVENT'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Risk/Loss Event/Issue'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>200
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364475558963640774)
,p_name=>'INHERENT_OPPORTUNITY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INHERENT_OPPORTUNITY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Inherent Opportunity'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>230
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364475966986640778)
,p_name=>'INHERENT_OVERALL'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INHERENT_OVERALL'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Inherent Overall'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>270
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364475148312640770)
,p_name=>'INHERENT_RISK'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INHERENT_RISK'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'What Could Go Wrong?'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>180
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364474919874640768)
,p_name=>'KPI'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'KPI'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'KPI'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>160
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364475060017640769)
,p_name=>'KPI_ACTIVITY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'KPI_ACTIVITY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Activity'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>170
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364474807477640767)
,p_name=>'KPI_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'KPI_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>150
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>false
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364474348541640762)
,p_name=>'PERIOD'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PERIOD'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Periode'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>60
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364477053553640789)
,p_name=>'RESIDUAL_DUE_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RESIDUAL_DUE_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Residual Due Date'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>380
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_format_mask=>'DD/MM/YYYY'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364476337591640782)
,p_name=>'RESIDUAL_IMPACT'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RESIDUAL_IMPACT'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Residual Impact'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>310
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364476737687640786)
,p_name=>'RESIDUAL_IMPACT_REASON'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RESIDUAL_IMPACT_REASON'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Residual Impact Reason'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>350
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364476474242640783)
,p_name=>'RESIDUAL_LIKELIHOOD'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RESIDUAL_LIKELIHOOD'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Residual Likelihood'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>320
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364476835776640787)
,p_name=>'RESIDUAL_LIKELIHOOD_REASON'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RESIDUAL_LIKELIHOOD_REASON'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Residual Likelihood Reason'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>360
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364476511219640784)
,p_name=>'RESIDUAL_OVERALL'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RESIDUAL_OVERALL'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Residual Overall'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>330
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364477122775640790)
,p_name=>'RESIDUAL_TREATMENT_PIC'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RESIDUAL_TREATMENT_PIC'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Residual Treatment Pic'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>390
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364476960799640788)
,p_name=>'RESIDUAL_TREATMENT_PLAN'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RESIDUAL_TREATMENT_PLAN'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Residual Treatment Plan'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>370
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364476605117640785)
,p_name=>'RISK_ACCEPTED'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RISK_ACCEPTED'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Risk Accepted?'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>340
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364475683934640775)
,p_name=>'RISK_CATEGORY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RISK_CATEGORY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Risk Category'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>240
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364474729697640766)
,p_name=>'RISK_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RISK_ID'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Risk ID'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>140
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>12
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109364474620035640765)
,p_name=>'RISK_OWNER'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RISK_OWNER'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Risk Owner'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>120
,p_value_alignment=>'CENTER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(109388698387741864950)
,p_internal_uid=>49706601166527590
,p_is_editable=>true
,p_edit_operations=>'u:d'
,p_lost_update_check_type=>'VALUES'
,p_lazy_loading=>false
,p_requires_filter=>false
,p_show_nulls_as=>'-'
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(109389662910912278152)
,p_interactive_grid_id=>wwv_flow_imp.id(109388698387741864950)
,p_static_id=>'252020'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(109389663101028278153)
,p_report_id=>wwv_flow_imp.id(109389662910912278152)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364480990292642520)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(109364474189938640761)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>83
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364481901032642523)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(109364474348541640762)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>66
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364482835894642525)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(109364474446992640763)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364483755494642528)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(109364474524910640764)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364484679060642531)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(109364474620035640765)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364485577379642534)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(109364474729697640766)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364486410319642537)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>9
,p_column_id=>wwv_flow_imp.id(109364474807477640767)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364487306575642540)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>10
,p_column_id=>wwv_flow_imp.id(109364474919874640768)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364488231761642543)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>11
,p_column_id=>wwv_flow_imp.id(109364475060017640769)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364489097847642546)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>12
,p_column_id=>wwv_flow_imp.id(109364475148312640770)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364490001019642548)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>13
,p_column_id=>wwv_flow_imp.id(109364475265342640771)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364490977114642551)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>14
,p_column_id=>wwv_flow_imp.id(109364475385457640772)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364491882145642554)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>15
,p_column_id=>wwv_flow_imp.id(109364475481513640773)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>84
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364492734305642556)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>16
,p_column_id=>wwv_flow_imp.id(109364475558963640774)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364493639095642559)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>17
,p_column_id=>wwv_flow_imp.id(109364475683934640775)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364494498677642561)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>18
,p_column_id=>wwv_flow_imp.id(109364475772548640776)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364495440542642564)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>19
,p_column_id=>wwv_flow_imp.id(109364475818359640777)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364496367844642566)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>20
,p_column_id=>wwv_flow_imp.id(109364475966986640778)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364497251793642569)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>21
,p_column_id=>wwv_flow_imp.id(109364476016966640779)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364498102883642571)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>22
,p_column_id=>wwv_flow_imp.id(109364476182287640780)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364499009242642574)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>23
,p_column_id=>wwv_flow_imp.id(109364476225694640781)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364499899138642576)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>24
,p_column_id=>wwv_flow_imp.id(109364476337591640782)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364500804263642579)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>25
,p_column_id=>wwv_flow_imp.id(109364476474242640783)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364501687642642582)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>26
,p_column_id=>wwv_flow_imp.id(109364476511219640784)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364502619177642584)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>27
,p_column_id=>wwv_flow_imp.id(109364476605117640785)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364503580210642587)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>28
,p_column_id=>wwv_flow_imp.id(109364476737687640786)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364504400994642590)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>29
,p_column_id=>wwv_flow_imp.id(109364476835776640787)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364505332887642593)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>30
,p_column_id=>wwv_flow_imp.id(109364476960799640788)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364506246184642596)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>31
,p_column_id=>wwv_flow_imp.id(109364477053553640789)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364507129972642598)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>32
,p_column_id=>wwv_flow_imp.id(109364477122775640790)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364508014650642601)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>33
,p_column_id=>wwv_flow_imp.id(109364477228736640791)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364508944203642604)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>34
,p_column_id=>wwv_flow_imp.id(109364477383493640792)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109364509761584642607)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>35
,p_column_id=>wwv_flow_imp.id(109364477482327640793)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109369280565399141961)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>36
,p_column_id=>wwv_flow_imp.id(109369231732842649168)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109369281395180141968)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>37
,p_column_id=>wwv_flow_imp.id(109369231790604649169)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109369282372421141971)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>38
,p_column_id=>wwv_flow_imp.id(109369231945082649170)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109369283206754141973)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>39
,p_column_id=>wwv_flow_imp.id(109369232002980649171)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109389663472743278159)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(109388698511043864951)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109389674272844278196)
,p_view_id=>wwv_flow_imp.id(109389663101028278153)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(109389656538334277713)
,p_is_visible=>true
,p_is_frozen=>true
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109364468592376633332)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109372362734364249780)
,p_button_name=>'CLEAR'
,p_static_id=>'clear'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Clear'
,p_button_position=>'TOP'
,p_button_alignment=>'RIGHT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109364469000803633332)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109372362734364249780)
,p_button_name=>'Update'
,p_static_id=>'update'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Update'
,p_button_position=>'TOP'
,p_button_alignment=>'RIGHT'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109364471470114633336)
,p_name=>'Update'
,p_static_id=>'update'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(109364469000803633332)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109364471940645633337)
,p_event_id=>wwv_flow_imp.id(109364471470114633336)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-execute-plsql-code'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'language', 'PLSQL',
  'plsql_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'UPDATE xtd_prtdv_dept_kpi q',
    'SET q.company = (',
    '    SELECT p.company',
    '    FROM xtd_prtdv_data_load p',
    '    WHERE q.risk_id = p.risk_id',
    ')',
    'WHERE q.company IS NULL;',
    '',
    'UPDATE xtd_prtdv_dept_kpi q',
    'SET q.directorate = (',
    '    SELECT p.directorate',
    '    FROM xtd_prtdv_data_load p',
    '    WHERE q.risk_id = p.risk_id',
    ')',
    'WHERE q.directorate IS NULL;',
    '',
    'UPDATE xtd_prtdv_dept_kpi q',
    'SET q.division = (',
    '    SELECT p.division',
    '    FROM xtd_prtdv_data_load p',
    '    WHERE q.risk_id = p.risk_id',
    ')',
    'WHERE q.division IS NULL;',
    '',
    'UPDATE xtd_prtdv_dept_kpi q',
    'SET q.risk_owner = (',
    '    SELECT p.risk_owner',
    '    FROM xtd_prtdv_data_load p',
    '    WHERE q.risk_id = p.risk_id',
    ')',
    'WHERE q.risk_owner IS NULL;',
    '',
    'UPDATE xtd_prtdv_dept_kpi q',
    'SET q.period = (',
    '    SELECT p.period',
    '    FROM xtd_prtdv_data_load p',
    '    WHERE q.risk_id = p.risk_id',
    ')',
    'WHERE q.period IS NULL;',
    '',
    'UPDATE xtd_prtdv_dept_kpi q',
    'SET q.kpi = (',
    '    SELECT p.kpi',
    '    FROM xtd_prtdv_data_load p',
    '    WHERE q.risk_id = p.risk_id',
    ')',
    'WHERE q.kpi IS NULL;',
    '',
    'UPDATE xtd_prtdv_dept_kpi q',
    'SET q.kpi_activity = (',
    '    SELECT p.kpi_activity',
    '    FROM xtd_prtdv_data_load p',
    '    WHERE q.risk_id = p.risk_id',
    ')',
    'WHERE q.kpi_activity IS NULL;',
    '',
    'UPDATE xtd_prtdv_dept_kpi q',
    'SET q.inherent_risk = (',
    '    SELECT p.inherent_risk',
    '    FROM xtd_prtdv_data_load p',
    '    WHERE q.risk_id = p.risk_id',
    ')',
    'WHERE q.inherent_risk IS NULL;',
    '',
    'UPDATE xtd_prtdv_dept_kpi q',
    'SET q.inherent_loss_event = (',
    '    SELECT p.inherent_loss_event',
    '    FROM xtd_prtdv_data_load p',
    '    WHERE q.risk_id = p.risk_id',
    ')',
    'WHERE q.inherent_loss_event IS NULL;',
    '',
    'UPDATE xtd_prtdv_dept_kpi q',
    'SET q.inherent_cause = (',
    '    SELECT p.inherent_cause',
    '    FROM xtd_prtdv_data_load p',
    '    WHERE q.risk_id = p.risk_id',
    ')',
    'WHERE q.inherent_cause IS NULL;',
    '',
    'UPDATE xtd_prtdv_dept_kpi q',
    'SET q.inherent_consequences = (',
    '    SELECT p.inherent_consequences',
    '    FROM xtd_prtdv_data_load p',
    '    WHERE q.risk_id = p.risk_id',
    ')',
    'WHERE q.inherent_consequences IS NULL;',
    '',
    'UPDATE xtd_prtdv_dept_kpi q',
    'SET q.inherent_opportunity = (',
    '    SELECT p.inherent_opportunity',
    '    FROM xtd_prtdv_data_load p',
    '    WHERE q.risk_id = p.risk_id',
    ')',
    'WHERE q.inherent_opportunity IS NULL;',
    '',
    'UPDATE xtd_prtdv_dept_kpi q',
    'SET q.risk_category = (',
    '    SELECT p.risk_category',
    '    FROM xtd_prtdv_data_load p',
    '    WHERE q.risk_id = p.risk_id',
    ')',
    'WHERE q.risk_category IS NULL;',
    '',
    'UPDATE xtd_prtdv_dept_kpi q',
    'SET q.inherent_impact = (',
    '    SELECT p.inherent_impact',
    '    FROM xtd_prtdv_data_load p',
    '    WHERE q.risk_id = p.risk_id',
    ')',
    'WHERE q.inherent_impact IS NULL;',
    '',
    'UPDATE xtd_prtdv_dept_kpi q',
    'SET q.inherent_likelihood = (',
    '    SELECT p.inherent_likelihood',
    '    FROM xtd_prtdv_data_load p',
    '    WHERE q.risk_id = p.risk_id',
    ')',
    'WHERE q.inherent_likelihood IS NULL;',
    '',
    'UPDATE xtd_prtdv_dept_kpi q',
    'SET q.inherent_overall = (',
    '    SELECT p.inherent_overall',
    '    FROM xtd_prtdv_data_load p',
    '    WHERE q.risk_id = p.risk_id',
    ')',
    'WHERE q.inherent_overall IS NULL;',
    '',
    'UPDATE xtd_prtdv_dept_kpi q',
    'SET q.inherent_impact_reason = (',
    '    SELECT p.inherent_impact_reason',
    '    FROM xtd_prtdv_data_load p',
    '    WHERE q.risk_id = p.risk_id',
    ')',
    'WHERE q.inherent_impact_reason IS NULL;',
    '',
    'UPDATE xtd_prtdv_dept_kpi q',
    'SET q.inherent_likelihood_reason = (',
    '    SELECT p.inherent_likelihood_reason',
    '    FROM xtd_prtdv_data_load p',
    '    WHERE q.risk_id = p.risk_id',
    ')',
    'WHERE q.inherent_likelihood_reason IS NULL;',
    '',
    'UPDATE xtd_prtdv_dept_kpi q',
    'SET q.inherent_existing_control = (',
    '    SELECT p.inherent_existing_control',
    '    FROM xtd_prtdv_data_load p',
    '    WHERE q.risk_id = p.risk_id',
    ')',
    'WHERE q.inherent_existing_control IS NULL;',
    '',
    'UPDATE xtd_prtdv_dept_kpi q',
    'SET q.residual_impact = (',
    '    SELECT p.residual_impact',
    '    FROM xtd_prtdv_data_load p',
    '    WHERE q.risk_id = p.risk_id',
    ')',
    'WHERE q.residual_impact IS NULL;',
    '',
    'UPDATE xtd_prtdv_dept_kpi q',
    'SET q.residual_likelihood = (',
    '    SELECT p.residual_likelihood',
    '    FROM xtd_prtdv_data_load p',
    '    WHERE q.risk_id = p.risk_id',
    ')',
    'WHERE q.residual_likelihood IS NULL;',
    '')),
  'show_processing', 'N')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109364470610948633335)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Clear Button'
,p_static_id=>'clear-button'
,p_process_sql_clob=>'DELETE FROM XTD_PRTDV_DATA_LOAD;'
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109364468592376633332)
,p_internal_uid=>25478824373295975
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109364477542683640794)
,p_process_sequence=>200
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Clear Loading Stage'
,p_static_id=>'clear-loading-stage'
,p_process_sql_clob=>'DELETE FROM  XTD_PRTDV_DATA_LOAD;'
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109364469000803633332)
,p_internal_uid=>25485756108303434
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109364469498524633333)
,p_process_sequence=>190
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(109372362734364249780)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'Data Loading - Save Interactive Grid Data'
,p_static_id=>'data-loading-save-interactive-grid-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>25477711949295973
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109369234098009649192)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Comp ID'
,p_static_id=>'get-comp-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE XTD_PRTDV_DATA_LOAD XPDL',
'SET XPDL.COMPANY_ID = (SELECT ID ',
'                    FROM XTD_PRTDV_COMPANY XPD',
'                    WHERE 1=1',
'                    AND XPD.COMPANY_NAME = XPDL.COMPANY  ',
'                    )',
'; '))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109364469000803633332)
,p_internal_uid=>30242311434311832
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109369234415905649195)
,p_process_sequence=>70
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Dept ID'
,p_static_id=>'get-dept-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE XTD_PRTDV_DATA_LOAD XPDL',
'SET XPDL.DEPT_ID = (SELECT ID',
'                    FROM XTD_PRTDV_DEPTLIST XPD',
'                    WHERE 1=1',
'                    AND XPD.DEPARTMENT = XPDL.RISK_OWNER',
'                    AND XPD.DIVISION = XPDL.DIVISION',
'                    AND XPD.DIRECTORATE = XPDL.DIRECTORATE',
'                    AND XPD.COMPANY = XPDL.COMPANY',
'                    )',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109364469000803633332)
,p_internal_uid=>30242629330311835
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109369234275736649193)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Dir ID'
,p_static_id=>'get-dir-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE XTD_PRTDV_DATA_LOAD XPDL',
'SET XPDL.DIRECTORATE_ID = (SELECT ID',
'                    FROM XTD_PRTDV_DIRECTORATE XPD',
'                    WHERE 1=1',
'                    AND XPD.DIRECTORATE = XPDL.DIRECTORATE',
'                    AND XPD.COMPANY = XPDL.COMPANY',
'                    )',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109364469000803633332)
,p_internal_uid=>30242489161311833
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109369234314037649194)
,p_process_sequence=>60
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Div ID'
,p_static_id=>'get-div-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE XTD_PRTDV_DATA_LOAD XPDL',
'SET XPDL.DIVISION_ID = (SELECT ID',
'                    FROM XTD_PRTDV_DIVISION XPD',
'                    WHERE 1=1',
'                    AND XPD.DIVISION = XPDL.DIVISION',
'                    AND XPD.DIRECTORATE = XPDL.DIRECTORATE',
'                    AND XPD.COMPANY = XPDL.COMPANY',
'                    )',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109364469000803633332)
,p_internal_uid=>30242527462311834
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109377115575948262382)
,p_process_sequence=>180
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Expected Ovr'
,p_static_id=>'get-expected-ovr'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE XTD_PRTDV_DEPT_KPI dt',
'SET dt.EXPECTED_RISK_OVERALL = (SELECT ID',
'                    FROM XTD_PRTDV_OVERALL OVR',
'                    WHERE 1=1',
'                    AND OVR.IMPACT = dt.EXPECTED_RISK_IMPACT',
'                    AND OVR.LIKELIHOOD = dt.EXPECTED_RISK_LIKELIHOOD',
'                    )',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>38123789372925022
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109371407274387084299)
,p_process_sequence=>170
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Expected Ovr ID'
,p_static_id=>'get-expected-ovr-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE XTD_PRTDV_DEPT_KPI dt',
'SET dt.EXPECTED_RISK_OVERALL_ID = (SELECT ID',
'                    FROM XTD_PRTDV_OVERALL OVR',
'                    WHERE 1=1',
'                    AND OVR.IMPACT = dt.EXPECTED_RISK_IMPACT',
'                    AND OVR.LIKELIHOOD = dt.EXPECTED_RISK_LIKELIHOOD',
'                    )',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>32415487811746939
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109377115288459262380)
,p_process_sequence=>140
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Inherent Ovr '
,p_static_id=>'get-inherent-ovr'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE XTD_PRTDV_DEPT_KPI dt',
'SET dt.INHERENT_OVERALL = (SELECT ID',
'                    FROM XTD_PRTDV_OVERALL OVR',
'                    WHERE 1=1',
'                    AND OVR.IMPACT = dt.INHERENT_IMPACT',
'                    AND OVR.LIKELIHOOD = dt.INHERENT_LIKELIHOOD',
'                    )',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>38123501883925020
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109371406108912084288)
,p_process_sequence=>120
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Inherent Ovr ID'
,p_static_id=>'get-inherent-ovr-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE XTD_PRTDV_DEPT_KPI dt',
'SET dt.INHERENT_OVERALL_ID = (SELECT ID',
'                    FROM XTD_PRTDV_OVERALL OVR',
'                    WHERE 1=1',
'                    AND OVR.IMPACT = dt.INHERENT_IMPACT',
'                    AND OVR.LIKELIHOOD = dt.INHERENT_LIKELIHOOD',
'                    )',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>32414322336746928
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109377115392911262381)
,p_process_sequence=>160
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Residual Ovr'
,p_static_id=>'get-residual-ovr'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE XTD_PRTDV_DEPT_KPI dt',
'SET dt.RESIDUAL_OVERALL = (SELECT ID',
'                    FROM XTD_PRTDV_OVERALL OVR',
'                    WHERE 1=1',
'                    AND OVR.IMPACT = dt.RESIDUAL_IMPACT',
'                    AND OVR.LIKELIHOOD = dt.RESIDUAL_LIKELIHOOD',
'                    )',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>38123606335925021
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109371407169236084298)
,p_process_sequence=>150
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Residual Ovr ID'
,p_static_id=>'get-residual-ovr-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE XTD_PRTDV_DEPT_KPI dt',
'SET dt.RESIDUAL_OVERALL_ID = (SELECT ID',
'                    FROM XTD_PRTDV_OVERALL OVR',
'                    WHERE 1=1',
'                    AND OVR.IMPACT = dt.RESIDUAL_IMPACT',
'                    AND OVR.LIKELIHOOD = dt.RESIDUAL_LIKELIHOOD',
'                    )',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>32415382660746938
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(114690052000799850998)
,p_process_sequence=>90
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET SOURCE'
,p_static_id=>'get-source'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE XTD_PRTDV_DATA_LOAD XPDL',
'SET XPDL.SOURCE = ''DATA_LOAD''',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109364469000803633332)
,p_internal_uid=>100955637778940866829
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(114690051570027850994)
,p_process_sequence=>130
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get STATUS'
,p_static_id=>'get-status'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE XTD_PRTDV_DEPT_KPI p',
'SET p.STATUS = ''OPEN''',
'WHERE p.risk_id = (SELECT q.risk_id FROM xtd_prtdv_data_load q)',
'AND   p.company = (SELECT q.company FROM xtd_prtdv_data_load q)',
'AND   p.directorate = (SELECT q.directorate FROM xtd_prtdv_data_load q)',
'AND   p.division = (SELECT q.division FROM xtd_prtdv_data_load q)',
'AND   p.risk_owner = (SELECT q.risk_owner FROM xtd_prtdv_data_load q)',
'AND   p.period = (SELECT q.period FROM xtd_prtdv_data_load q)',
'AND   p.kpi = (SELECT q.kpi FROM xtd_prtdv_data_load q)',
'AND   p.kpi_activity = (SELECT q.kpi_activity FROM xtd_prtdv_data_load q)',
'AND   p.inherent_risk = (SELECT q.inherent_risk FROM xtd_prtdv_data_load q)',
'AND   p.inherent_loss_event = (SELECT q.inherent_loss_event FROM xtd_prtdv_data_load q)',
'AND   p.inherent_cause = (SELECT q.inherent_cause FROM xtd_prtdv_data_load q)',
'AND   p.inherent_consequences = (SELECT q.inherent_consequences FROM xtd_prtdv_data_load q)',
'AND   p.inherent_opportunity = (SELECT q.inherent_opportunity FROM xtd_prtdv_data_load q)',
'AND   p.risk_category = (SELECT q.risk_category FROM xtd_prtdv_data_load q)',
'AND   p.inherent_impact = (SELECT q.inherent_impact FROM xtd_prtdv_data_load q)',
'AND   p.inherent_likelihood = (SELECT q.inherent_likelihood FROM xtd_prtdv_data_load q)',
'AND   p.inherent_overall = (SELECT q.inherent_overall FROM xtd_prtdv_data_load q)',
'AND   p.inherent_impact_reason = (SELECT q.inherent_impact_reason FROM xtd_prtdv_data_load q)',
'AND   p.inherent_likelihood_reason = (SELECT q.inherent_likelihood_reason FROM xtd_prtdv_data_load q)',
'AND   p.inherent_existing_control = (SELECT q.inherent_existing_control FROM xtd_prtdv_data_load q)',
'AND   p.residual_impact = (SELECT q.residual_impact FROM xtd_prtdv_data_load q)',
'AND   p.residual_likelihood = (SELECT q.residual_likelihood FROM xtd_prtdv_data_load q)',
'AND   p.residual_overall = (SELECT q.residual_overall FROM xtd_prtdv_data_load q)',
'AND   p.risk_accepted = (SELECT q.risk_accepted FROM xtd_prtdv_data_load q)',
'AND   p.residual_impact_reason = (SELECT q.residual_impact_reason FROM xtd_prtdv_data_load q)',
'AND   p.residual_likelihood_reason = (SELECT q.residual_likelihood_reason FROM xtd_prtdv_data_load q)',
'AND   p.residual_treatment_plan = (SELECT q.residual_treatment_plan FROM xtd_prtdv_data_load q)',
'AND   p.residual_due_date = (SELECT q.residual_due_date FROM xtd_prtdv_data_load q)',
'AND   p.residual_treatment_pic = (SELECT q.residual_treatment_pic FROM xtd_prtdv_data_load q)',
'AND   p.expected_risk_impact = (SELECT q.expected_risk_impact FROM xtd_prtdv_data_load q)',
'AND   p.expected_risk_likelihood = (SELECT q.expected_risk_likelihood FROM xtd_prtdv_data_load q)',
'AND   p.expected_risk_overall = (SELECT q.expected_risk_overall FROM xtd_prtdv_data_load q)',
'AND   p.company_id = (SELECT q.company_id FROM xtd_prtdv_data_load q)',
'AND   p.directorate_id = (SELECT q.directorate_id FROM xtd_prtdv_data_load q)',
'AND   p.division_id = (SELECT q.division_id FROM xtd_prtdv_data_load q)',
'AND   p.department_id = (SELECT q.dept_id FROM xtd_prtdv_data_load q)',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>100955637348168866825
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109369233329912649184)
,p_process_sequence=>100
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Insert into PRTDV_DEPT_KPI'
,p_static_id=>'insert-into-prtdv-dept-kpi'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'INSERT INTO XTD_PRTDV_DEPT_KPI (',
'    risk_id, ',
'    company, ',
'    directorate, ',
'    division, risk_owner, ',
'    period, ',
'    kpi, ',
'    kpi_activity, ',
'    inherent_risk, ',
'    inherent_loss_event, ',
'    inherent_cause, ',
'    inherent_consequences, ',
'    inherent_opportunity,',
'    risk_category, ',
'    inherent_impact, ',
'    inherent_likelihood, ',
'    inherent_overall, ',
'    inherent_impact_reason, ',
'    inherent_likelihood_reason, ',
'    inherent_existing_control, ',
'    residual_impact, ',
'    residual_likelihood, ',
'    residual_overall,',
'    risk_accepted,',
'    residual_impact_reason,',
'    residual_likelihood_reason,',
'    residual_treatment_plan,',
'    residual_due_date,',
'    residual_treatment_pic,',
'    expected_risk_impact,',
'    expected_risk_likelihood,',
'    expected_risk_overall,',
'    company_id, ',
'    directorate_id, ',
'    division_id, ',
'    department_id,',
'    status,',
'    source)',
'SELECT ',
'    p.risk_id,',
'    p.company,',
'    p.directorate,',
'    p.division,',
'    p.risk_owner,',
'    p.period,',
'    p.kpi,',
'    p.kpi_activity,',
'    p.inherent_risk,',
'    p.inherent_loss_event,',
'    p.inherent_cause,',
'    p.inherent_consequences,',
'    p.inherent_opportunity,',
'    p.risk_category,',
'    p.inherent_impact,',
'    p.inherent_likelihood,',
'    p.inherent_overall,',
'    p.inherent_impact_reason,',
'    p.inherent_likelihood_reason,',
'    p.inherent_existing_control,',
'    p.residual_impact,',
'    p.residual_likelihood,',
'    residual_overall,',
'    risk_accepted,',
'    residual_impact_reason,',
'    residual_likelihood_reason,',
'    residual_treatment_plan,',
'    residual_due_date,',
'    residual_treatment_pic,',
'    expected_risk_impact,',
'    expected_risk_likelihood,',
'    expected_risk_overall,',
'    p.company_id,',
'    p.directorate_id,',
'    p.division_id,',
'    p.dept_id,',
'    p.status,',
'    p.source',
'FROM xtd_prtdv_data_load p',
'-- WHERE p.risk_id IS NOT NULL',
'WHERE 1=1',
'AND p.risk_owner IS NOT NULL',
'--   AND NOT EXISTS (',
'--     SELECT 1',
'--     FROM XTD_PRTDV_DEPT_KPI q',
'--     WHERE q.risk_id = p.risk_id',
'-- )',
';',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109364469000803633332)
,p_process_success_message=>'Loaded Successfully to Risk Register.'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>30241543337311824
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13773258028675238013)
,p_process_sequence=>110
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Insert into PRTDV_DEPT_KPI_1'
,p_static_id=>'insert-into-prtdv-dept-kpi-2'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    CURSOR cur_risk IS',
'        SELECT RISK_ID, CATEGORY',
'        FROM XTD_PRTDV_CATEGORIES',
'        WHERE inherent_loss_event IN (',
'            SELECT inherent_loss_event ',
'            FROM xtd_prtdv_data_load ',
'            WHERE risk_owner IS NOT NULL',
'        )',
'        -- AND PERIOD = ''2025''',
'        AND PERIOD = NVL(',
'            (SELECT MAX(PERIOD) ',
'             FROM XTD_PRTDV_CATEGORIES ',
'             WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'            EXTRACT(YEAR FROM SYSDATE) - 1',
'        );',
'BEGIN',
'    FOR rec IN cur_risk LOOP',
'        -- Lakukan operasi INSERT untuk setiap baris yang ditemukan',
'        INSERT INTO XTD_PRTDV_DEPT_KPI (',
'            risk_id, ',
'            company, ',
'            directorate, ',
'            division, ',
'            risk_owner, ',
'            period, ',
'            kpi, ',
'            kpi_activity, ',
'            inherent_risk, ',
'            inherent_loss_event, ',
'            inherent_cause, ',
'            inherent_consequences, ',
'            inherent_opportunity,',
'            risk_category, ',
'            inherent_impact, ',
'            inherent_likelihood, ',
'            inherent_overall, ',
'            inherent_impact_reason, ',
'            inherent_likelihood_reason, ',
'            inherent_existing_control, ',
'            residual_impact, ',
'            residual_likelihood, ',
'            residual_overall,',
'            risk_accepted,',
'            residual_impact_reason,',
'            residual_likelihood_reason,',
'            residual_treatment_plan,',
'            residual_due_date,',
'            residual_treatment_pic,',
'            expected_risk_impact,',
'            expected_risk_likelihood,',
'            expected_risk_overall,',
'            company_id, ',
'            directorate_id, ',
'            division_id, ',
'            department_id,',
'            status,',
'            source)',
'        SELECT ',
'            rec.RISK_ID,',
'            p.company,',
'            p.directorate,',
'            p.division,',
'            p.risk_owner,',
'            p.period,',
'            p.kpi,',
'            p.kpi_activity,',
'            p.inherent_risk,',
'            p.inherent_loss_event,',
'            p.inherent_cause,',
'            p.inherent_consequences,',
'            p.inherent_opportunity,',
'            rec.CATEGORY,',
'            p.inherent_impact,',
'            p.inherent_likelihood,',
'            p.inherent_overall,',
'            p.inherent_impact_reason,',
'            p.inherent_likelihood_reason,',
'            p.inherent_existing_control,',
'            p.residual_impact,',
'            p.residual_likelihood,',
'            p.residual_overall,',
'            p.risk_accepted,',
'            p.residual_impact_reason,',
'            p.residual_likelihood_reason,',
'            p.residual_treatment_plan,',
'            p.residual_due_date,',
'            p.residual_treatment_pic,',
'            p.expected_risk_impact,',
'            p.expected_risk_likelihood,',
'            p.expected_risk_overall,',
'            p.company_id,',
'            p.directorate_id,',
'            p.division_id,',
'            p.dept_id,',
'            p.status,',
'            p.source',
'        FROM xtd_prtdv_data_load p',
'        WHERE p.risk_owner IS NOT NULL',
'        AND p.COMPANY IS NOT NULL;',
'    END LOOP;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109364469000803633332)
,p_process_success_message=>'Loaded Successfully to Risk Register.'
,p_internal_uid=>47714165947604544
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(114690051724696850996)
,p_process_sequence=>80
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'SET STATUS'
,p_static_id=>'set-status'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE XTD_PRTDV_DATA_LOAD XPDL',
'SET XPDL.STATUS = ''OPEN''',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109364469000803633332)
,p_internal_uid=>100955637502837866827
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109364471032654633335)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Update'
,p_static_id=>'update'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- INSERT INTO XTD_PRTDV_DEPT_KPI (risk_id) ',
'-- SELECT risk_id',
'-- FROM xtd_prtdv_data_load p',
'-- WHERE p.risk_id IS NOT NULL; ',
'',
'',
'UPDATE xtd_prtdv_dept_kpi q',
'SET q.risk_id = (',
'    SELECT p.risk_id',
'    FROM xtd_prtdv_data_load p',
'    WHERE q.risk_id = p.risk_id',
')',
'WHERE q.risk_id IS NULL;',
'',
'UPDATE xtd_prtdv_dept_kpi q',
'SET q.company = (',
'    SELECT p.company',
'    FROM xtd_prtdv_data_load p',
'    WHERE q.risk_id = p.risk_id',
')',
'WHERE q.company IS NULL;',
'',
'UPDATE xtd_prtdv_dept_kpi q',
'SET q.directorate = (',
'    SELECT p.directorate',
'    FROM xtd_prtdv_data_load p',
'    WHERE q.risk_id = p.risk_id',
')',
'WHERE q.directorate IS NULL;',
'',
'UPDATE xtd_prtdv_dept_kpi q',
'SET q.division = (',
'    SELECT p.division',
'    FROM xtd_prtdv_data_load p',
'    WHERE q.risk_id = p.risk_id',
')',
'WHERE q.division IS NULL;',
'',
'UPDATE xtd_prtdv_dept_kpi q',
'SET q.risk_owner = (',
'    SELECT p.risk_owner',
'    FROM xtd_prtdv_data_load p',
'    WHERE q.risk_id = p.risk_id',
')',
'WHERE q.risk_owner IS NULL;',
'',
'UPDATE xtd_prtdv_dept_kpi q',
'SET q.period = (',
'    SELECT p.period',
'    FROM xtd_prtdv_data_load p',
'    WHERE q.risk_id = p.risk_id',
')',
'WHERE q.period IS NULL;',
'',
'UPDATE xtd_prtdv_dept_kpi q',
'SET q.kpi = (',
'    SELECT p.kpi',
'    FROM xtd_prtdv_data_load p',
'    WHERE q.risk_id = p.risk_id',
')',
'WHERE q.kpi IS NULL;',
'',
'UPDATE xtd_prtdv_dept_kpi q',
'SET q.kpi_activity = (',
'    SELECT p.kpi_activity',
'    FROM xtd_prtdv_data_load p',
'    WHERE q.risk_id = p.risk_id',
')',
'WHERE q.kpi_activity IS NULL;',
'',
'UPDATE xtd_prtdv_dept_kpi q',
'SET q.inherent_risk = (',
'    SELECT p.inherent_risk',
'    FROM xtd_prtdv_data_load p',
'    WHERE q.risk_id = p.risk_id',
')',
'WHERE q.inherent_risk IS NULL;',
'',
'UPDATE xtd_prtdv_dept_kpi q',
'SET q.inherent_loss_event = (',
'    SELECT p.inherent_loss_event',
'    FROM xtd_prtdv_data_load p',
'    WHERE q.risk_id = p.risk_id',
')',
'WHERE q.inherent_loss_event IS NULL;',
'',
'UPDATE xtd_prtdv_dept_kpi q',
'SET q.inherent_cause = (',
'    SELECT p.inherent_cause',
'    FROM xtd_prtdv_data_load p',
'    WHERE q.risk_id = p.risk_id',
')',
'WHERE q.inherent_cause IS NULL;',
'',
'UPDATE xtd_prtdv_dept_kpi q',
'SET q.inherent_consequences = (',
'    SELECT p.inherent_consequences',
'    FROM xtd_prtdv_data_load p',
'    WHERE q.risk_id = p.risk_id',
')',
'WHERE q.inherent_consequences IS NULL;',
'',
'UPDATE xtd_prtdv_dept_kpi q',
'SET q.inherent_opportunity = (',
'    SELECT p.inherent_opportunity',
'    FROM xtd_prtdv_data_load p',
'    WHERE q.risk_id = p.risk_id',
')',
'WHERE q.inherent_opportunity IS NULL;',
'',
'UPDATE xtd_prtdv_dept_kpi q',
'SET q.risk_category = (',
'    SELECT p.risk_category',
'    FROM xtd_prtdv_data_load p',
'    WHERE q.risk_id = p.risk_id',
')',
'WHERE q.risk_category IS NULL;',
'',
'UPDATE xtd_prtdv_dept_kpi q',
'SET q.inherent_impact = (',
'    SELECT p.inherent_impact',
'    FROM xtd_prtdv_data_load p',
'    WHERE q.risk_id = p.risk_id',
')',
'WHERE q.inherent_impact IS NULL;',
'',
'UPDATE xtd_prtdv_dept_kpi q',
'SET q.inherent_likelihood = (',
'    SELECT p.inherent_likelihood',
'    FROM xtd_prtdv_data_load p',
'    WHERE q.risk_id = p.risk_id',
')',
'WHERE q.inherent_likelihood IS NULL;',
'',
'UPDATE xtd_prtdv_dept_kpi q',
'SET q.inherent_overall = (',
'    SELECT p.inherent_overall',
'    FROM xtd_prtdv_data_load p',
'    WHERE q.risk_id = p.risk_id',
')',
'WHERE q.inherent_overall IS NULL;',
'',
'UPDATE xtd_prtdv_dept_kpi q',
'SET q.inherent_impact_reason = (',
'    SELECT p.inherent_impact_reason',
'    FROM xtd_prtdv_data_load p',
'    WHERE q.risk_id = p.risk_id',
')',
'WHERE q.inherent_impact_reason IS NULL;',
'',
'UPDATE xtd_prtdv_dept_kpi q',
'SET q.inherent_likelihood_reason = (',
'    SELECT p.inherent_likelihood_reason',
'    FROM xtd_prtdv_data_load p',
'    WHERE q.risk_id = p.risk_id',
')',
'WHERE q.inherent_likelihood_reason IS NULL;',
'',
'UPDATE xtd_prtdv_dept_kpi q',
'SET q.inherent_existing_control = (',
'    SELECT p.inherent_existing_control',
'    FROM xtd_prtdv_data_load p',
'    WHERE q.risk_id = p.risk_id',
')',
'WHERE q.inherent_existing_control IS NULL;',
'',
'UPDATE xtd_prtdv_dept_kpi q',
'SET q.residual_impact = (',
'    SELECT p.residual_impact',
'    FROM xtd_prtdv_data_load p',
'    WHERE q.risk_id = p.risk_id',
')',
'WHERE q.residual_impact IS NULL;',
'',
'UPDATE xtd_prtdv_dept_kpi q',
'SET q.residual_likelihood = (',
'    SELECT p.residual_likelihood',
'    FROM xtd_prtdv_data_load p',
'    WHERE q.risk_id = p.risk_id',
')',
'WHERE q.residual_likelihood IS NULL;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>25479246079295975
);
wwv_flow_imp.component_end;
end;
/
