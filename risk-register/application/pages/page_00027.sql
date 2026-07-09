prompt --application/pages/page_00027
begin
--   Manifest
--     PAGE: 00027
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
 p_id=>27
,p_name=>'Risk Profile'
,p_alias=>'RISK-PROFILE'
,p_page_mode=>'MODAL'
,p_step_title=>'Risk Profile'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(109357767591938419737)
,p_page_template_options=>'#DEFAULT#'
,p_overwrite_navigation_list=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109366786097257736699)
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
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(109435343605045546234)
,p_name=>'Risk Profile'
,p_static_id=>'risk-profile'
,p_region_name=>'Risk_Profile'
,p_template=>wwv_flow_imp.id(109357849561490419783)
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-AVPList--leftAligned'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- select p.ID,',
'--        p.RISK_ID,',
'--        c.COMPANY_NAME as COMPANY,',
'--        p.PERIOD,',
'--        a.DIVISION as DIVISION,',
'--        b.DEPARTMENT as RISK_OWNER,',
'--        p.CREATED_DATE,',
'--        p.CREATED_BY,',
'--        p.UPDATED_DATE,',
'--        p.UPDATED_BY,',
'--        p.RISK_CATEGORY,',
'--        p.RISK_DESCRIPTION',
'--   from XTD_PRTDV_DEPT_KPI p',
'--   left join',
'--     xtd_prtdv_company c on p.company = c.id',
'--   left join',
'--     xtd_prtdv_division a on p.division = a.id',
'--   left join',
'--     xtd_prtdv_department b on p.risk_owner = b.id',
'--   where p.id = :P27_RISK_ID;',
'',
'  select p.ID, ',
'       p.KPI,',
'       p.KPI_ACTIVITY,',
'       p.RISK_ID,',
'       p.COMPANY,',
'       p.PERIOD,',
'       p.DIVISION,',
'       p.RISK_OWNER,',
'       p.RISK_CATEGORY,',
'       p.RISK_DESCRIPTION,',
'       p.CREATED_DATE,',
'       p.CREATED_BY,',
'       p.UPDATED_DATE,',
'       p.UPDATED_BY',
'  from XTD_PRTDV_DEPT_KPI p',
'  where p.ID = :P27_RISK_ID;'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(109357890764207419808)
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No data found.'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109366789865256746137)
,p_query_column_id=>5
,p_column_alias=>'COMPANY'
,p_column_display_sequence=>60
,p_column_heading=>'Company'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109366788207795746136)
,p_query_column_id=>12
,p_column_alias=>'CREATED_BY'
,p_column_display_sequence=>130
,p_column_heading=>'Created By'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109366787823159746135)
,p_query_column_id=>11
,p_column_alias=>'CREATED_DATE'
,p_column_display_sequence=>120
,p_column_heading=>'Created Date'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109366790680531746137)
,p_query_column_id=>7
,p_column_alias=>'DIVISION'
,p_column_display_sequence=>80
,p_column_heading=>'Division'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109366787413303746135)
,p_query_column_id=>1
,p_column_alias=>'ID'
,p_column_display_sequence=>10
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109366792233208746139)
,p_query_column_id=>2
,p_column_alias=>'KPI'
,p_column_display_sequence=>30
,p_column_heading=>'KPI'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109366792635576746139)
,p_query_column_id=>3
,p_column_alias=>'KPI_ACTIVITY'
,p_column_display_sequence=>40
,p_column_heading=>'Activity'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109366790273951746137)
,p_query_column_id=>6
,p_column_alias=>'PERIOD'
,p_column_display_sequence=>20
,p_column_heading=>'Period'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109366791437031746138)
,p_query_column_id=>9
,p_column_alias=>'RISK_CATEGORY'
,p_column_display_sequence=>100
,p_column_heading=>'Risk Category'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109366791848823746138)
,p_query_column_id=>10
,p_column_alias=>'RISK_DESCRIPTION'
,p_column_display_sequence=>110
,p_column_heading=>'Risk Description'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109366789419722746137)
,p_query_column_id=>4
,p_column_alias=>'RISK_ID'
,p_column_display_sequence=>50
,p_column_heading=>'Risk ID'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109366791039238746138)
,p_query_column_id=>8
,p_column_alias=>'RISK_OWNER'
,p_column_display_sequence=>90
,p_column_heading=>'Risk Owner'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109366788986659746136)
,p_query_column_id=>14
,p_column_alias=>'UPDATED_BY'
,p_column_display_sequence=>150
,p_column_heading=>'Updated By'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109366788643957746136)
,p_query_column_id=>13
,p_column_alias=>'UPDATED_DATE'
,p_column_display_sequence=>140
,p_column_heading=>'Updated Date'
,p_column_format=>'SINCE'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109366792989950746140)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109435343605045546234)
,p_button_name=>'Edit'
,p_static_id=>'edit'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Edit'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:9:&SESSION.::&DEBUG.::P9_ID:&P27_RISK_ID.#ID#'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109366793433693746141)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109435343605045546234)
,p_button_name=>'Refresh'
,p_static_id=>'refresh'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Refresh'
,p_button_position=>'NEXT'
,p_icon_css_classes=>'fa-refresh'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109385194302168251989)
,p_name=>'P27_RISK_ID'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(109435343605045546234)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp.component_end;
end;
/
