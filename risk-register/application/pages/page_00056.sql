prompt --application/pages/page_00056
begin
--   Manifest
--     PAGE: 00056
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
 p_id=>56
,p_name=>'Risk Details'
,p_alias=>'RISK-DETAILS2'
,p_step_title=>'Risk Details'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'// function highlightIgCell(){',
'// // loop throw the cells ',
'//     $(''.COLOR'').each(function(index) {',
'//             //get current element',
'//             var td_ele = $(this);',
'//             //get the value ',
'//             var val = $(this).text(); ',
'',
'//             // color the corresponding cell based on the value          ',
'//             if(val == ''Low'')',
'//             {',
'//             td_ele.attr(''style'',''background-color:GREEN;color:#FFFFFF;font-weight:bold;'')',
'//             }  ',
'//             else if(val == ''High''){',
'                ',
'//                 td_ele.attr(''style'',''background-color:RED;color:#FFFFFF;font-weight:bold;'') ',
'//             }',
'            ',
'//     });',
'// }'))
,p_javascript_code_onload=>wwv_flow_string.join(wwv_flow_t_varchar2(
'// $(''td>div.colorContainer'').each(function() {',
'//     // find the parent td element and add the same class as the child div element',
'//     $(this).closest(''td'').addClass( $(this).attr("class") ) ;',
'// });',
'',
'// highlightIgCell();',
'',
'// var Node_v = document.getElementById(''IG_ID'');',
'',
'',
'// var children_v= {childList: true, subtree: true};',
'',
'',
'// var callback = function(mutationsList) {',
'//     for(var mutation of mutationsList) {',
'//         if (mutation.type == ''childList'') {               ',
'//             highlightIgCell();',
'//         }',
'//     }',
'// };',
'',
'// var observer = new c(callback);',
'',
'',
'// observer.observe(Node_v, children_v);'))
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
'#Need_Revision_button {',
'    color: #b81313;',
'}',
'',
'#Need_Revision_button:hover {',
'    color: #ffffff;',
'    background-color: #b81313;',
'}',
'',
'button#Sent_for_Revision{',
'    pointer-events: none;',
'    opacity: 0.5;',
'    color: #b81313;',
'}',
'',
'#claim_button:hover {',
'    background-color: green;',
'}',
'button#claimed_button {',
'    pointer-events: none; ',
'    opacity: 0.5; ',
'    color: green;',
'}',
'',
'button#Submitted_for_Approval_button {',
'    pointer-events: none; ',
'    opacity: 0.5; ',
'    color: green;',
'}',
'',
'button#Approved_button {',
'    pointer-events: none; ',
'    opacity: 0.5; ',
'}',
'',
'tr.highlight_row1 {',
'   border: 2px dotted #ffffff;',
'   background-color: #7CFC00;',
'   color: #000000;',
'   font-style: italic;',
'}',
'tr.highlight_row1:hover {',
'   color: #777777;',
'   font-style: italic;',
'}',
'',
'tr.highlight_row2 {',
'   border: 2px dotted #ffffff;',
'   background-color: #4CBB17;',
'   color: #000000;',
'   font-style: italic;',
'}',
'tr.highlight_row2:hover {',
'   color: #777777;',
'   font-style: italic;',
'}',
'',
'tr.highlight_row3 {',
'   border: 2px dotted #ffffff;',
'   background-color: #FFFF00;',
'   color: #000000;',
'   font-style: italic;',
'}',
'tr.highlight_row3:hover {',
'   color: #777777;',
'   font-style: italic;',
'}',
'',
'tr.highlight_row4 {',
'   border: 2px dotted #ffffff;',
'   background-color: #FF0000;',
'   color: #ffffff;',
'   font-style: italic;',
'}',
'tr.highlight_row4:hover {',
'   color: #777777;',
'   font-style: italic;',
'}',
' ',
'tr.highlight_row5 {',
'   border: 2px dotted #ffffff;',
'   background-color: #FF0000;',
'   color: #ffffff;',
'   font-style: italic;',
'}',
'tr.highlight_row5:hover {',
'   color: #777777;',
'   font-style: italic;',
'}',
''))
,p_step_template=>wwv_flow_imp.id(109357760254052419732)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(121995401717033591662)
,p_plug_name=>'After Revision'
,p_static_id=>'after-revision'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--hideHeader:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>60
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'WITH ranked_categories AS (',
'    SELECT c.*,',
'           ROW_NUMBER() OVER (',
'               PARTITION BY c.RISK_ID, c.CATEGORY, c.INHERENT_LOSS_EVENT ',
'               ORDER BY c.PERIOD DESC',
'           ) AS rn',
'    FROM XTD_PRTDV_CATEGORIES c',
'    WHERE c.PERIOD IN (EXTRACT(YEAR FROM SYSDATE), EXTRACT(YEAR FROM SYSDATE) - 1)',
')',
'select p.ID,',
'       p.KPI_ID,',
'       p.KPI,',
'       p.KPI_ACTIVITY,',
'       p.INHERENT_RISK,',
'       p.INHERENT_LOSS_EVENT,',
'       p.INHERENT_CAUSE,',
'       p.INHERENT_CONSEQUENCES,',
'       p.INHERENT_OPPORTUNITY,',
'       p.RISK_CATEGORY,',
'       p.INHERENT_IMPACT,',
'       p.INHERENT_LIKELIHOOD,',
'       p.INHERENT_OVERALL,',
'       p.INHERENT_IMPACT_REASON,',
'       p.INHERENT_LIKELIHOOD_REASON,',
'       p.INHERENT_EXISTING_CONTROL,',
'       p.RESIDUAL_IMPACT,',
'       p.RESIDUAL_LIKELIHOOD,',
'       p.RESIDUAL_OVERALL,',
'       p.RISK_ACCEPTED,',
'       p.RESIDUAL_IMPACT_REASON,',
'       p.RESIDUAL_LIKELIHOOD_REASON,',
'       p.RESIDUAL_TREATMENT_PLAN,',
'       p.RESIDUAL_DUE_DATE,',
'       p.RESIDUAL_TREATMENT_PIC,',
'       p.EXPECTED_RISK_IMPACT,',
'       p.EXPECTED_RISK_LIKELIHOOD,',
'       p.EXPECTED_RISK_OVERALL,',
'       p.CREATED_DATE,',
'       p.CREATED_BY,',
'       p.UPDATED_DATE,',
'       p.UPDATED_BY,',
'       p.RISK_ID,',
'       p.COMPANY,',
'       p.PERIOD,',
'       p.DIVISION,',
'       p.RISK_OWNER,',
'       p.DIRECTORATE,',
'       p.COMPANY_ID,',
'       p.DIRECTORATE_ID,',
'       p.DIVISION_ID,',
'       p.DEPARTMENT_ID,',
'       p.INHERENT_OVERALL_ID,',
'       p.RESIDUAL_OVERALL_ID,',
'       p.EXPECTED_RISK_OVERALL_ID,',
'       p.INHERENT_IMPACT_ID,',
'       p.INHERENT_LIKELIHOOD_ID,',
'       p.STATUS,',
'       p.SOURCE,',
'       p.DEPT_KPI_MASTER_ID,',
'       case ',
'        when p.INHERENT_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when p.INHERENT_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when p.INHERENT_OVERALL = ''Medium'' then ''#FFFF00''',
'        when p.INHERENT_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when p.INHERENT_OVERALL = ''High'' then ''#FF0000''',
'       end as INHERENT_bg_color,',
'       case ',
'        when p.RESIDUAL_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when p.RESIDUAL_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when p.RESIDUAL_OVERALL = ''Medium'' then ''#FFFF00''',
'        when p.RESIDUAL_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when p.RESIDUAL_OVERALL = ''High'' then ''#FF0000''',
'       end as RESIDUAL_bg_color,',
'       case ',
'        when p.EXPECTED_RISK_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when p.EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when p.EXPECTED_RISK_OVERALL = ''Medium'' then ''#FFFF00''',
'        when p.EXPECTED_RISK_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when p.EXPECTED_RISK_OVERALL = ''High'' then ''#FF0000''',
'       end as EXPECTED_RISK_bg_color,',
'       case',
'        when p.INHERENT_OVERALL = ''Low'' then ''#000000'' ',
'        when p.INHERENT_OVERALL = ''Low to Medium'' then ''#000000''',
'        when p.INHERENT_OVERALL = ''Medium'' then ''#000000''',
'        when p.INHERENT_OVERALL = ''Medium to High'' then ''#000000''',
'        when p.INHERENT_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as INHERENT_color,',
'       case',
'        when p.RESIDUAL_OVERALL = ''Low'' then ''#000000'' ',
'        when p.RESIDUAL_OVERALL = ''Low to Medium'' then ''#000000''',
'        when p.RESIDUAL_OVERALL = ''Medium'' then ''#000000''',
'        when p.RESIDUAL_OVERALL = ''Medium to High'' then ''#000000''',
'        when p.RESIDUAL_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as RESIDUAL_color,',
'       case',
'        when p.EXPECTED_RISK_OVERALL = ''Low'' then ''#000000'' ',
'        when p.EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#000000''',
'        when p.EXPECTED_RISK_OVERALL = ''Medium'' then ''#000000''',
'        when p.EXPECTED_RISK_OVERALL = ''Medium to High'' then ''#000000''',
'        when p.EXPECTED_RISK_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as EXPECTED_RISK_color,',
'       -- Column FRAUD_FLAG',
'       CASE ',
'           WHEN c.FRAUD_FLAG = ''Y'' THEN ''Fraud''',
'           WHEN c.FRAUD_FLAG = ''N'' THEN ''Non Fraud''',
'           ELSE NULL',
'       END AS FRAUD_FLAG',
'  from XTD_PRTDV_DEPT_KPI_AFTER p',
'  left join ranked_categories c ON ',
'      c.RISK_ID = p.RISK_ID',
'      AND c.CATEGORY = p.RISK_CATEGORY',
'      AND c.INHERENT_LOSS_EVENT = p.INHERENT_LOSS_EVENT',
'      AND c.rn = 1',
'  where p.id = :P56_RISK_ID;'))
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
,p_prn_page_header=>'After Revision'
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
,p_plug_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- BACKUP (260408) --',
'',
'select ID,',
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
'       CREATED_DATE,',
'       CREATED_BY,',
'       UPDATED_DATE,',
'       UPDATED_BY,',
'       RISK_ID,',
'       COMPANY,',
'       PERIOD,',
'       DIVISION,',
'       RISK_OWNER,',
'       DIRECTORATE,',
'       COMPANY_ID,',
'       DIRECTORATE_ID,',
'       DIVISION_ID,',
'       DEPARTMENT_ID,',
'       INHERENT_OVERALL_ID,',
'       RESIDUAL_OVERALL_ID,',
'       EXPECTED_RISK_OVERALL_ID,',
'       INHERENT_IMPACT_ID,',
'       INHERENT_LIKELIHOOD_ID,',
'       STATUS,',
'       SOURCE,',
'       DEPT_KPI_MASTER_ID,',
'       case ',
'        when INHERENT_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when INHERENT_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when INHERENT_OVERALL = ''Medium'' then ''#FFFF00''',
'        when INHERENT_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when INHERENT_OVERALL = ''High'' then ''#FF0000''',
'       end as INHERENT_bg_color,',
'       case ',
'        when RESIDUAL_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when RESIDUAL_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when RESIDUAL_OVERALL = ''Medium'' then ''#FFFF00''',
'        when RESIDUAL_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when RESIDUAL_OVERALL = ''High'' then ''#FF0000''',
'       end as RESIDUAL_bg_color,',
'       case ',
'        when EXPECTED_RISK_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#4CBB17''',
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
'       end as EXPECTED_RISK_color',
'  from XTD_PRTDV_DEPT_KPI_AFTER p',
'  where p.id = :P56_RISK_ID;'))
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(121995401835450591663)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_show_nulls_as=>'-'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>108269857972722958194
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121995402318496591668)
,p_db_column_name=>'COMPANY'
,p_display_order=>50
,p_column_identifier=>'E'
,p_column_label=>'Company'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121995402238263591667)
,p_db_column_name=>'COMPANY_ID'
,p_display_order=>40
,p_column_identifier=>'D'
,p_column_label=>'Company ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005404292079044654)
,p_db_column_name=>'CREATED_BY'
,p_display_order=>420
,p_column_identifier=>'AO'
,p_column_label=>'Created By'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005404257561044653)
,p_db_column_name=>'CREATED_DATE'
,p_display_order=>410
,p_column_identifier=>'AN'
,p_column_label=>'Created Date'
,p_column_type=>'DATE'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121995402863300591673)
,p_db_column_name=>'DEPARTMENT_ID'
,p_display_order=>100
,p_column_identifier=>'J'
,p_column_label=>'Department Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122190101223682820665)
,p_db_column_name=>'DEPT_KPI_MASTER_ID'
,p_display_order=>580
,p_column_identifier=>'BE'
,p_column_label=>'Dept Kpi Master Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121995402491834591670)
,p_db_column_name=>'DIRECTORATE'
,p_display_order=>70
,p_column_identifier=>'G'
,p_column_label=>'Directorate'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121995402401146591669)
,p_db_column_name=>'DIRECTORATE_ID'
,p_display_order=>60
,p_column_identifier=>'F'
,p_column_label=>'Directorate Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121995402722038591672)
,p_db_column_name=>'DIVISION'
,p_display_order=>90
,p_column_identifier=>'I'
,p_column_label=>'Division'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121995402590285591671)
,p_db_column_name=>'DIVISION_ID'
,p_display_order=>80
,p_column_identifier=>'H'
,p_column_label=>'Division Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005404822564044659)
,p_db_column_name=>'EXPECTED_RISK_BG_COLOR'
,p_display_order=>470
,p_column_identifier=>'AT'
,p_column_label=>'Expected Risk Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005405125371044662)
,p_db_column_name=>'EXPECTED_RISK_COLOR'
,p_display_order=>500
,p_column_identifier=>'AW'
,p_column_label=>'Expected Risk Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005403947554044650)
,p_db_column_name=>'EXPECTED_RISK_IMPACT'
,p_display_order=>380
,p_column_identifier=>'AK'
,p_column_label=>'Expected Risk Impact'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005404060846044651)
,p_db_column_name=>'EXPECTED_RISK_LIKELIHOOD'
,p_display_order=>390
,p_column_identifier=>'AL'
,p_column_label=>'Expected Risk Likelihood'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005404135094044652)
,p_db_column_name=>'EXPECTED_RISK_OVERALL'
,p_display_order=>400
,p_column_identifier=>'AM'
,p_column_label=>'Expected Risk Overall'
,p_column_html_expression=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!-- <div class="#CSS_COLOR#">#RESIDUAL_OVERALL#</div> -->',
'',
'<div style="background-color:#EXPECTED_RISK_BG_COLOR#; text-align: center; color:#EXPECTED_RISK_COLOR#;">#EXPECTED_RISK_OVERALL#</div>'))
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122190100760831820660)
,p_db_column_name=>'EXPECTED_RISK_OVERALL_ID'
,p_display_order=>530
,p_column_identifier=>'AZ'
,p_column_label=>'Expected Risk Overall Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812902952139147615)
,p_db_column_name=>'FRAUD_FLAG'
,p_display_order=>220
,p_column_identifier=>'BF'
,p_column_label=>'Fraud Risk'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121995402009911591665)
,p_db_column_name=>'ID'
,p_display_order=>20
,p_is_primary_key=>'Y'
,p_column_identifier=>'B'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005404592052044657)
,p_db_column_name=>'INHERENT_BG_COLOR'
,p_display_order=>450
,p_column_identifier=>'AR'
,p_column_label=>'Inherent Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121995403653394591681)
,p_db_column_name=>'INHERENT_CAUSE'
,p_display_order=>180
,p_column_identifier=>'R'
,p_column_label=>'Cause'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005404905773044660)
,p_db_column_name=>'INHERENT_COLOR'
,p_display_order=>480
,p_column_identifier=>'AU'
,p_column_label=>'Inherent Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121995403742347591682)
,p_db_column_name=>'INHERENT_CONSEQUENCES'
,p_display_order=>190
,p_column_identifier=>'S'
,p_column_label=>'Consequences'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005402934210044640)
,p_db_column_name=>'INHERENT_EXISTING_CONTROL'
,p_display_order=>280
,p_column_identifier=>'AA'
,p_column_label=>'Existing Control'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121995403974018591685)
,p_db_column_name=>'INHERENT_IMPACT'
,p_display_order=>230
,p_column_identifier=>'V'
,p_column_label=>'Inherent Impact'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122190100847171820661)
,p_db_column_name=>'INHERENT_IMPACT_ID'
,p_display_order=>540
,p_column_identifier=>'BA'
,p_column_label=>'Inherent Impact Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005402731246044638)
,p_db_column_name=>'INHERENT_IMPACT_REASON'
,p_display_order=>260
,p_column_identifier=>'Y'
,p_column_label=>'Inherent Impact Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121995404129026591686)
,p_db_column_name=>'INHERENT_LIKELIHOOD'
,p_display_order=>240
,p_column_identifier=>'W'
,p_column_label=>'Inherent Likelihood'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122190100949245820662)
,p_db_column_name=>'INHERENT_LIKELIHOOD_ID'
,p_display_order=>550
,p_column_identifier=>'BB'
,p_column_label=>'Inherent Likelihood Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005402869631044639)
,p_db_column_name=>'INHERENT_LIKELIHOOD_REASON'
,p_display_order=>270
,p_column_identifier=>'Z'
,p_column_label=>'Inherent Likelihood Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121995403542088591680)
,p_db_column_name=>'INHERENT_LOSS_EVENT'
,p_display_order=>170
,p_column_identifier=>'Q'
,p_column_label=>'Risk/Loss Event/Issue'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121995403846107591683)
,p_db_column_name=>'INHERENT_OPPORTUNITY'
,p_display_order=>200
,p_column_identifier=>'T'
,p_column_label=>'Opportunity'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121995404210447591687)
,p_db_column_name=>'INHERENT_OVERALL'
,p_display_order=>250
,p_column_identifier=>'X'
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
 p_id=>wwv_flow_imp.id(122190100501274820658)
,p_db_column_name=>'INHERENT_OVERALL_ID'
,p_display_order=>510
,p_column_identifier=>'AX'
,p_column_label=>'Inherent Overall Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121995403406812591679)
,p_db_column_name=>'INHERENT_RISK'
,p_display_order=>160
,p_column_identifier=>'P'
,p_column_label=>'What Could Go Wrong?'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121995403264459591677)
,p_db_column_name=>'KPI'
,p_display_order=>140
,p_column_identifier=>'N'
,p_column_label=>'KPI'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121995403283612591678)
,p_db_column_name=>'KPI_ACTIVITY'
,p_display_order=>150
,p_column_identifier=>'O'
,p_column_label=>'Activity'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121995403107695591676)
,p_db_column_name=>'KPI_ID'
,p_display_order=>130
,p_column_identifier=>'M'
,p_column_label=>'KPI ID'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121995402095789591666)
,p_db_column_name=>'PERIOD'
,p_display_order=>30
,p_column_identifier=>'C'
,p_column_label=>'Period'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005404721543044658)
,p_db_column_name=>'RESIDUAL_BG_COLOR'
,p_display_order=>460
,p_column_identifier=>'AS'
,p_column_label=>'Residual Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005405044215044661)
,p_db_column_name=>'RESIDUAL_COLOR'
,p_display_order=>490
,p_column_identifier=>'AV'
,p_column_label=>'Residual Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005403675846044648)
,p_db_column_name=>'RESIDUAL_DUE_DATE'
,p_display_order=>360
,p_column_identifier=>'AI'
,p_column_label=>'Due Date'
,p_column_type=>'DATE'
,p_format_mask=>'DD/MM/YYYY'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005402996334044641)
,p_db_column_name=>'RESIDUAL_IMPACT'
,p_display_order=>290
,p_column_identifier=>'AB'
,p_column_label=>'Residual Impact'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005403433989044645)
,p_db_column_name=>'RESIDUAL_IMPACT_REASON'
,p_display_order=>330
,p_column_identifier=>'AF'
,p_column_label=>'Residual Impact Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005403109771044642)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD'
,p_display_order=>300
,p_column_identifier=>'AC'
,p_column_label=>'Residual Likelihood'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005403559496044646)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD_REASON'
,p_display_order=>340
,p_column_identifier=>'AG'
,p_column_label=>'Residual Likelihood Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005403175791044643)
,p_db_column_name=>'RESIDUAL_OVERALL'
,p_display_order=>310
,p_column_identifier=>'AD'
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
 p_id=>wwv_flow_imp.id(122190100608157820659)
,p_db_column_name=>'RESIDUAL_OVERALL_ID'
,p_display_order=>520
,p_column_identifier=>'AY'
,p_column_label=>'Residual Overall Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005403860247044649)
,p_db_column_name=>'RESIDUAL_TREATMENT_PIC'
,p_display_order=>370
,p_column_identifier=>'AJ'
,p_column_label=>'PIC'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005403584668044647)
,p_db_column_name=>'RESIDUAL_TREATMENT_PLAN'
,p_display_order=>350
,p_column_identifier=>'AH'
,p_column_label=>'Treatment Plan'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005403305805044644)
,p_db_column_name=>'RISK_ACCEPTED'
,p_display_order=>320
,p_column_identifier=>'AE'
,p_column_label=>'Risk Accepted?'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121995403873648591684)
,p_db_column_name=>'RISK_CATEGORY'
,p_display_order=>210
,p_column_identifier=>'U'
,p_column_label=>'Risk Category'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121995403029667591675)
,p_db_column_name=>'RISK_ID'
,p_display_order=>120
,p_column_identifier=>'L'
,p_column_label=>'Risk ID'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121995402936598591674)
,p_db_column_name=>'RISK_OWNER'
,p_display_order=>110
,p_column_identifier=>'K'
,p_column_label=>'Risk Owner'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122190101170578820664)
,p_db_column_name=>'SOURCE'
,p_display_order=>570
,p_column_identifier=>'BD'
,p_column_label=>'Source'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122190101026991820663)
,p_db_column_name=>'STATUS'
,p_display_order=>560
,p_column_identifier=>'BC'
,p_column_label=>'Status'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005404510318044656)
,p_db_column_name=>'UPDATED_BY'
,p_display_order=>440
,p_column_identifier=>'AQ'
,p_column_label=>'Updated By'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005404419890044655)
,p_db_column_name=>'UPDATED_DATE'
,p_display_order=>430
,p_column_identifier=>'AP'
,p_column_label=>'Updated Date'
,p_column_type=>'DATE'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(122005942454449046727)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1082633638'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID:PERIOD:COMPANY_ID:COMPANY:DIRECTORATE_ID:DIRECTORATE:DIVISION_ID:DIVISION:DEPARTMENT_ID:RISK_OWNER:RISK_ID:KPI_ID:KPI:KPI_ACTIVITY:INHERENT_RISK:INHERENT_LOSS_EVENT:INHERENT_CAUSE:INHERENT_CONSEQUENCES:INHERENT_OPPORTUNITY:RISK_CATEGORY:INHERENT_I'
||'MPACT:INHERENT_LIKELIHOOD:INHERENT_OVERALL:INHERENT_IMPACT_REASON:INHERENT_LIKELIHOOD_REASON:INHERENT_EXISTING_CONTROL:RESIDUAL_IMPACT:RESIDUAL_LIKELIHOOD:RESIDUAL_OVERALL:RISK_ACCEPTED:RESIDUAL_IMPACT_REASON:RESIDUAL_LIKELIHOOD_REASON:RESIDUAL_TREAT'
||'MENT_PLAN:RESIDUAL_DUE_DATE:RESIDUAL_TREATMENT_PIC:EXPECTED_RISK_IMPACT:EXPECTED_RISK_LIKELIHOOD:EXPECTED_RISK_OVERALL:CREATED_DATE:CREATED_BY:UPDATED_DATE:UPDATED_BY:INHERENT_BG_COLOR:RESIDUAL_BG_COLOR:EXPECTED_RISK_BG_COLOR:INHERENT_COLOR:RESIDUAL_'
||'COLOR:EXPECTED_RISK_COLOR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109371719623529282783)
,p_plug_name=>'Before Revision'
,p_static_id=>'before-revision'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--hideHeader:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>40
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'WITH ranked_categories AS (',
'    SELECT c.*,',
'           ROW_NUMBER() OVER (',
'               PARTITION BY c.RISK_ID, c.CATEGORY, c.INHERENT_LOSS_EVENT ',
'               ORDER BY c.PERIOD DESC',
'           ) AS rn',
'    FROM XTD_PRTDV_CATEGORIES c',
'    WHERE c.PERIOD IN (EXTRACT(YEAR FROM SYSDATE), EXTRACT(YEAR FROM SYSDATE) - 1)',
')',
'select p.ID,',
'       p.KPI_ID,',
'       p.KPI,',
'       p.KPI_ACTIVITY,',
'       p.INHERENT_RISK,',
'       p.INHERENT_LOSS_EVENT,',
'       p.INHERENT_CAUSE,',
'       p.INHERENT_CONSEQUENCES,',
'       p.INHERENT_OPPORTUNITY,',
'       p.RISK_CATEGORY,',
'       p.INHERENT_IMPACT,',
'       p.INHERENT_LIKELIHOOD,',
'       p.INHERENT_OVERALL,',
'       p.INHERENT_IMPACT_REASON,',
'       p.INHERENT_LIKELIHOOD_REASON,',
'       p.INHERENT_EXISTING_CONTROL,',
'       p.RESIDUAL_IMPACT,',
'       p.RESIDUAL_LIKELIHOOD,',
'       p.RESIDUAL_OVERALL,',
'       p.RISK_ACCEPTED,',
'       p.RESIDUAL_IMPACT_REASON,',
'       p.RESIDUAL_LIKELIHOOD_REASON,',
'       p.RESIDUAL_TREATMENT_PLAN,',
'       p.RESIDUAL_DUE_DATE,',
'       p.RESIDUAL_TREATMENT_PIC,',
'       p.EXPECTED_RISK_IMPACT,',
'       p.EXPECTED_RISK_LIKELIHOOD,',
'       p.EXPECTED_RISK_OVERALL,',
'       p.CREATED_DATE,',
'       p.CREATED_BY,',
'       p.UPDATED_DATE,',
'       p.UPDATED_BY,',
'       p.RISK_ID,',
'       p.COMPANY,',
'       p.PERIOD,',
'       p.DIVISION,',
'       p.RISK_OWNER,',
'       p.DIRECTORATE,',
'       p.COMPANY_ID,',
'       p.DIRECTORATE_ID,',
'       p.DIVISION_ID,',
'       p.DEPARTMENT_ID,',
'       p.INHERENT_OVERALL_ID,',
'       p.RESIDUAL_OVERALL_ID,',
'       p.EXPECTED_RISK_OVERALL_ID,',
'       p.INHERENT_IMPACT_ID,',
'       p.INHERENT_LIKELIHOOD_ID,',
'       p.STATUS,',
'       p.SOURCE,',
'       p.DEPT_KPI_MASTER_ID,',
'       case ',
'        when p.INHERENT_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when p.INHERENT_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when p.INHERENT_OVERALL = ''Medium'' then ''#FFFF00''',
'        when p.INHERENT_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when p.INHERENT_OVERALL = ''High'' then ''#FF0000''',
'       end as INHERENT_bg_color,',
'       case ',
'        when p.RESIDUAL_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when p.RESIDUAL_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when p.RESIDUAL_OVERALL = ''Medium'' then ''#FFFF00''',
'        when p.RESIDUAL_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when p.RESIDUAL_OVERALL = ''High'' then ''#FF0000''',
'       end as RESIDUAL_bg_color,',
'       case ',
'        when p.EXPECTED_RISK_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when p.EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when p.EXPECTED_RISK_OVERALL = ''Medium'' then ''#FFFF00''',
'        when p.EXPECTED_RISK_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when p.EXPECTED_RISK_OVERALL = ''High'' then ''#FF0000''',
'       end as EXPECTED_RISK_bg_color,',
'       case',
'        when p.INHERENT_OVERALL = ''Low'' then ''#000000'' ',
'        when p.INHERENT_OVERALL = ''Low to Medium'' then ''#000000''',
'        when p.INHERENT_OVERALL = ''Medium'' then ''#000000''',
'        when p.INHERENT_OVERALL = ''Medium to High'' then ''#000000''',
'        when p.INHERENT_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as INHERENT_color,',
'       case',
'        when p.RESIDUAL_OVERALL = ''Low'' then ''#000000'' ',
'        when p.RESIDUAL_OVERALL = ''Low to Medium'' then ''#000000''',
'        when p.RESIDUAL_OVERALL = ''Medium'' then ''#000000''',
'        when p.RESIDUAL_OVERALL = ''Medium to High'' then ''#000000''',
'        when p.RESIDUAL_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as RESIDUAL_color,',
'       case',
'        when p.EXPECTED_RISK_OVERALL = ''Low'' then ''#000000'' ',
'        when p.EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#000000''',
'        when p.EXPECTED_RISK_OVERALL = ''Medium'' then ''#000000''',
'        when p.EXPECTED_RISK_OVERALL = ''Medium to High'' then ''#000000''',
'        when p.EXPECTED_RISK_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as EXPECTED_RISK_color,',
'       -- Column FRAUD_FLAG',
'       CASE ',
'           WHEN c.FRAUD_FLAG = ''Y'' THEN ''Fraud''',
'           WHEN c.FRAUD_FLAG = ''N'' THEN ''Non Fraud''',
'           ELSE NULL',
'       END AS FRAUD_FLAG',
'  from XTD_PRTDV_DEPT_KPI_BEFORE p',
'  left join ranked_categories c ON ',
'      c.RISK_ID = p.RISK_ID',
'      AND c.CATEGORY = p.RISK_CATEGORY',
'      AND c.INHERENT_LOSS_EVENT = p.INHERENT_LOSS_EVENT',
'      AND c.rn = 1',
'  where p.id = :P56_RISK_ID;'))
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
,p_prn_page_header=>'Before Revision'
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
,p_plug_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- BACKUP (260408) --',
'',
'select ID,',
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
'       CREATED_DATE,',
'       CREATED_BY,',
'       UPDATED_DATE,',
'       UPDATED_BY,',
'       RISK_ID,',
'       COMPANY,',
'       PERIOD,',
'       DIVISION,',
'       RISK_OWNER,',
'       DIRECTORATE,',
'       COMPANY_ID,',
'       DIRECTORATE_ID,',
'       DIVISION_ID,',
'       DEPARTMENT_ID,',
'       INHERENT_OVERALL_ID,',
'       RESIDUAL_OVERALL_ID,',
'       EXPECTED_RISK_OVERALL_ID,',
'       INHERENT_IMPACT_ID,',
'       INHERENT_LIKELIHOOD_ID,',
'       STATUS,',
'       SOURCE,',
'       DEPT_KPI_MASTER_ID,',
'       case ',
'        when INHERENT_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when INHERENT_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when INHERENT_OVERALL = ''Medium'' then ''#FFFF00''',
'        when INHERENT_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when INHERENT_OVERALL = ''High'' then ''#FF0000''',
'       end as INHERENT_bg_color,',
'       case ',
'        when RESIDUAL_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when RESIDUAL_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when RESIDUAL_OVERALL = ''Medium'' then ''#FFFF00''',
'        when RESIDUAL_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when RESIDUAL_OVERALL = ''High'' then ''#FF0000''',
'       end as RESIDUAL_bg_color,',
'       case ',
'        when EXPECTED_RISK_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#4CBB17''',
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
'       end as EXPECTED_RISK_color',
'  from XTD_PRTDV_DEPT_KPI_BEFORE p',
'  where p.id = :P56_RISK_ID;'))
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(109371719713668282784)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_show_nulls_as=>'-'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>95646175850940649315
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005351576067989909)
,p_db_column_name=>'COMPANY'
,p_display_order=>560
,p_column_identifier=>'AZ'
,p_column_label=>'Company'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005352100232989914)
,p_db_column_name=>'COMPANY_ID'
,p_display_order=>600
,p_column_identifier=>'BD'
,p_column_label=>'Company Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109371720788152282794)
,p_db_column_name=>'CREATED_BY'
,p_display_order=>460
,p_column_identifier=>'J'
,p_column_label=>'Created By'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109371720630196282793)
,p_db_column_name=>'CREATED_DATE'
,p_display_order=>450
,p_column_identifier=>'I'
,p_column_label=>'Created Date'
,p_column_type=>'DATE'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122190043157331765867)
,p_db_column_name=>'DEPARTMENT_ID'
,p_display_order=>630
,p_column_identifier=>'BG'
,p_column_label=>'Department Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122190043959133765875)
,p_db_column_name=>'DEPT_KPI_MASTER_ID'
,p_display_order=>710
,p_column_identifier=>'BO'
,p_column_label=>'Dept Kpi Master Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005351955180989913)
,p_db_column_name=>'DIRECTORATE'
,p_display_order=>590
,p_column_identifier=>'BC'
,p_column_label=>'Directorate'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122190043005868765865)
,p_db_column_name=>'DIRECTORATE_ID'
,p_display_order=>610
,p_column_identifier=>'BE'
,p_column_label=>'Directorate Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005351654365989910)
,p_db_column_name=>'DIVISION'
,p_display_order=>570
,p_column_identifier=>'BA'
,p_column_label=>'Division'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122190043035165765866)
,p_db_column_name=>'DIVISION_ID'
,p_display_order=>620
,p_column_identifier=>'BF'
,p_column_label=>'Division Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109373044122675326458)
,p_db_column_name=>'EXPECTED_RISK_BG_COLOR'
,p_display_order=>510
,p_column_identifier=>'AC'
,p_column_label=>'Expected Risk Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109373044448978326461)
,p_db_column_name=>'EXPECTED_RISK_COLOR'
,p_display_order=>540
,p_column_identifier=>'AF'
,p_column_label=>'Expected Risk Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109371977997075108576)
,p_db_column_name=>'EXPECTED_RISK_IMPACT'
,p_display_order=>420
,p_column_identifier=>'X'
,p_column_label=>'Expected Risk Impact'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109371978173144108577)
,p_db_column_name=>'EXPECTED_RISK_LIKELIHOOD'
,p_display_order=>430
,p_column_identifier=>'Y'
,p_column_label=>'Expected Risk Likelihood'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109371978266852108578)
,p_db_column_name=>'EXPECTED_RISK_OVERALL'
,p_display_order=>440
,p_column_identifier=>'Z'
,p_column_label=>'Expected Risk Overall'
,p_column_html_expression=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!-- <div class="#CSS_COLOR#">#RESIDUAL_OVERALL#</div> -->',
'',
'<div style="background-color:#EXPECTED_RISK_BG_COLOR#; text-align: center; color:#EXPECTED_RISK_COLOR#;">#EXPECTED_RISK_OVERALL#</div>'))
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122190043499422765870)
,p_db_column_name=>'EXPECTED_RISK_OVERALL_ID'
,p_display_order=>660
,p_column_identifier=>'BJ'
,p_column_label=>'Expected Risk Overall Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812902632225147612)
,p_db_column_name=>'FRAUD_FLAG'
,p_display_order=>260
,p_column_identifier=>'BP'
,p_column_label=>'Fraud Risk'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109371719880886282785)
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
 p_id=>wwv_flow_imp.id(109373043943690326456)
,p_db_column_name=>'INHERENT_BG_COLOR'
,p_display_order=>490
,p_column_identifier=>'AA'
,p_column_label=>'Inherent Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109382557547273313677)
,p_db_column_name=>'INHERENT_CAUSE'
,p_display_order=>220
,p_column_identifier=>'AU'
,p_column_label=>'Cause'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109373044198285326459)
,p_db_column_name=>'INHERENT_COLOR'
,p_display_order=>520
,p_column_identifier=>'AD'
,p_column_label=>'Inherent Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109382557679361313678)
,p_db_column_name=>'INHERENT_CONSEQUENCES'
,p_display_order=>230
,p_column_identifier=>'AV'
,p_column_label=>'Consequences'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109371720573427282792)
,p_db_column_name=>'INHERENT_EXISTING_CONTROL'
,p_display_order=>320
,p_column_identifier=>'H'
,p_column_label=>'Existing Control'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109371720030808282787)
,p_db_column_name=>'INHERENT_IMPACT'
,p_display_order=>270
,p_column_identifier=>'C'
,p_column_label=>'Inherent Impact'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122190043613891765871)
,p_db_column_name=>'INHERENT_IMPACT_ID'
,p_display_order=>670
,p_column_identifier=>'BK'
,p_column_label=>'Inherent Impact Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109371720364506282790)
,p_db_column_name=>'INHERENT_IMPACT_REASON'
,p_display_order=>300
,p_column_identifier=>'F'
,p_column_label=>'Inherent Impact Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109371720159478282788)
,p_db_column_name=>'INHERENT_LIKELIHOOD'
,p_display_order=>280
,p_column_identifier=>'D'
,p_column_label=>'Inherent Likelihood'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122190043650562765872)
,p_db_column_name=>'INHERENT_LIKELIHOOD_ID'
,p_display_order=>680
,p_column_identifier=>'BL'
,p_column_label=>'Inherent Likelihood Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109371720397653282791)
,p_db_column_name=>'INHERENT_LIKELIHOOD_REASON'
,p_display_order=>310
,p_column_identifier=>'G'
,p_column_label=>'Inherent Likelihood Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109382557429509313676)
,p_db_column_name=>'INHERENT_LOSS_EVENT'
,p_display_order=>210
,p_column_identifier=>'AT'
,p_column_label=>'Risk/Loss Event/Issue'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109382557731580313679)
,p_db_column_name=>'INHERENT_OPPORTUNITY'
,p_display_order=>240
,p_column_identifier=>'AW'
,p_column_label=>'Opportunity'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109371720241605282789)
,p_db_column_name=>'INHERENT_OVERALL'
,p_display_order=>290
,p_column_identifier=>'E'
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
 p_id=>wwv_flow_imp.id(122190043261492765868)
,p_db_column_name=>'INHERENT_OVERALL_ID'
,p_display_order=>640
,p_column_identifier=>'BH'
,p_column_label=>'Inherent Overall Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109382557331782313675)
,p_db_column_name=>'INHERENT_RISK'
,p_display_order=>200
,p_column_identifier=>'AS'
,p_column_label=>'What Could Go Wrong?'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109382557098976313673)
,p_db_column_name=>'KPI'
,p_display_order=>180
,p_column_identifier=>'AQ'
,p_column_label=>'KPI'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109382557277834313674)
,p_db_column_name=>'KPI_ACTIVITY'
,p_display_order=>190
,p_column_identifier=>'AR'
,p_column_label=>'Activity'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005349728092989891)
,p_db_column_name=>'KPI_ID'
,p_display_order=>550
,p_column_identifier=>'AY'
,p_column_label=>'Kpi Id'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109382556267106313664)
,p_db_column_name=>'PERIOD'
,p_display_order=>70
,p_column_identifier=>'AH'
,p_column_label=>'Period'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109373044023945326457)
,p_db_column_name=>'RESIDUAL_BG_COLOR'
,p_display_order=>500
,p_column_identifier=>'AB'
,p_column_label=>'Residual Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109373044306378326460)
,p_db_column_name=>'RESIDUAL_COLOR'
,p_display_order=>530
,p_column_identifier=>'AE'
,p_column_label=>'Residual Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109371976151356108557)
,p_db_column_name=>'RESIDUAL_DUE_DATE'
,p_display_order=>400
,p_column_identifier=>'W'
,p_column_label=>'Due Date'
,p_column_type=>'DATE'
,p_format_mask=>'DD/MM/YYYY'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109371721225294282799)
,p_db_column_name=>'RESIDUAL_IMPACT'
,p_display_order=>330
,p_column_identifier=>'O'
,p_column_label=>'Residual Impact'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109371721634259282803)
,p_db_column_name=>'RESIDUAL_IMPACT_REASON'
,p_display_order=>370
,p_column_identifier=>'S'
,p_column_label=>'Residual Impact Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109371721291445282800)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD'
,p_display_order=>340
,p_column_identifier=>'P'
,p_column_label=>'Residual Likelihood'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109371721736836282804)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD_REASON'
,p_display_order=>380
,p_column_identifier=>'T'
,p_column_label=>'Residual Likelihood Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109371721446459282801)
,p_db_column_name=>'RESIDUAL_OVERALL'
,p_display_order=>350
,p_column_identifier=>'Q'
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
 p_id=>wwv_flow_imp.id(122190043412189765869)
,p_db_column_name=>'RESIDUAL_OVERALL_ID'
,p_display_order=>650
,p_column_identifier=>'BI'
,p_column_label=>'Residual Overall Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109371976026595108556)
,p_db_column_name=>'RESIDUAL_TREATMENT_PIC'
,p_display_order=>410
,p_column_identifier=>'V'
,p_column_label=>'PIC'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109371721845502282805)
,p_db_column_name=>'RESIDUAL_TREATMENT_PLAN'
,p_display_order=>390
,p_column_identifier=>'U'
,p_column_label=>'Treatment Plan'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109371721547947282802)
,p_db_column_name=>'RISK_ACCEPTED'
,p_display_order=>360
,p_column_identifier=>'R'
,p_column_label=>'Risk Accepted?'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109382557886417313680)
,p_db_column_name=>'RISK_CATEGORY'
,p_display_order=>250
,p_column_identifier=>'AX'
,p_column_label=>'Risk Category'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109371719973373282786)
,p_db_column_name=>'RISK_ID'
,p_display_order=>160
,p_column_identifier=>'B'
,p_column_label=>'Risk ID'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122005351753140989911)
,p_db_column_name=>'RISK_OWNER'
,p_display_order=>580
,p_column_identifier=>'BB'
,p_column_label=>'Risk Owner'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122190043864766765874)
,p_db_column_name=>'SOURCE'
,p_display_order=>700
,p_column_identifier=>'BN'
,p_column_label=>'Source'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122190043810359765873)
,p_db_column_name=>'STATUS'
,p_display_order=>690
,p_column_identifier=>'BM'
,p_column_label=>'Status'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109371720957363282796)
,p_db_column_name=>'UPDATED_BY'
,p_display_order=>480
,p_column_identifier=>'L'
,p_column_label=>'Updated By'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109371720875199282795)
,p_db_column_name=>'UPDATED_DATE'
,p_display_order=>470
,p_column_identifier=>'K'
,p_column_label=>'Updated Date'
,p_column_type=>'DATE'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(109371974009376058491)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'248734'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'PERIOD:RISK_ID:KPI:KPI_ACTIVITY:INHERENT_RISK:INHERENT_LOSS_EVENT:INHERENT_CAUSE:INHERENT_CONSEQUENCES:INHERENT_OPPORTUNITY:FRAUD_FLAG:INHERENT_IMPACT:INHERENT_LIKELIHOOD:INHERENT_OVERALL:INHERENT_IMPACT_REASON:INHERENT_LIKELIHOOD_REASON:INHERENT_EXI'
||'STING_CONTROL:RESIDUAL_IMPACT:RESIDUAL_LIKELIHOOD:RESIDUAL_OVERALL:RISK_ACCEPTED:RESIDUAL_IMPACT_REASON:RESIDUAL_LIKELIHOOD_REASON:RESIDUAL_TREATMENT_PLAN:RESIDUAL_DUE_DATE:RESIDUAL_TREATMENT_PIC:EXPECTED_RISK_IMPACT:EXPECTED_RISK_LIKELIHOOD:EXPECTED'
||'_RISK_OVERALL'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(214195273692348426512)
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
 p_id=>wwv_flow_imp.id(13986966494747150328)
,p_plug_name=>'Buttons Container'
,p_static_id=>'buttons-container'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--noUI'
,p_plug_template=>wwv_flow_imp.id(109357785782160419748)
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_02'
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
 p_id=>wwv_flow_imp.id(214204647823159674314)
,p_plug_name=>'Region Display Selector'
,p_static_id=>'region-display-selector'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>80
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'REGION_POSITION_02'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_DISPLAY_SELECTOR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_region_icons', 'N',
  'include_show_all', 'N',
  'rds_mode', 'STANDARD',
  'remember_selection', 'SESSION')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(120485366251970166893)
,p_name=>'Risk Assessment'
,p_static_id=>'risk-assessment'
,p_template=>wwv_flow_imp.id(109357849561490419783)
,p_display_sequence=>50
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-AVPList--leftAligned'
,p_display_point=>'REGION_POSITION_02'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'  select p.ID, ',
'       '': '' || NVL(p.INHERENT_IMPACT, ''-'') as INHERENT_IMPACT,',
'       '': '' || NVL(p.INHERENT_LIKELIHOOD, ''-'') as INHERENT_LIKELIHOOD,',
'       NVL(p.INHERENT_OVERALL, ''-'') as INHERENT_OVERALL,',
'       '': '' || NVL(p.INHERENT_IMPACT_REASON, ''-'') as INHERENT_IMPACT_REASON,',
'       '': '' || NVL(p.INHERENT_LIKELIHOOD_REASON, ''-'') as INHERENT_LIKELIHOOD_REASON,',
'       '': '' || NVL(p.INHERENT_EXISTING_CONTROL, ''-'') as INHERENT_EXISTING_CONTROL,',
'       '': '' || NVL(p.RESIDUAL_IMPACT, ''-'') as RESIDUAL_IMPACT,',
'       '': '' || NVL(p.RESIDUAL_LIKELIHOOD, ''-'') as RESIDUAL_LIKELIHOOD,',
'       NVL(p.RESIDUAL_OVERALL, ''-'') as RESIDUAL_OVERALL,',
'       '': '' || NVL(p.RISK_ACCEPTED, ''-'') as RISK_ACCEPTED,',
'       '': '' || NVL(p.RESIDUAL_IMPACT_REASON, ''-'') as RESIDUAL_IMPACT_REASON,',
'       '': '' || NVL(p.RESIDUAL_LIKELIHOOD_REASON, ''-'') as RESIDUAL_LIKELIHOOD_REASON,',
'       '': '' || NVL(p.RESIDUAL_TREATMENT_PLAN, ''-'') as RESIDUAL_TREATMENT_PLAN,',
'       '': '' || TO_CHAR(p.RESIDUAL_DUE_DATE, ''DD/MM/YYYY'') as RESIDUAL_DUE_DATE,',
'       '': '' || NVL(p.RESIDUAL_TREATMENT_PIC, ''-'') as RESIDUAL_TREATMENT_PIC,',
'       '': '' || NVL(p.EXPECTED_RISK_IMPACT, ''-'') as EXPECTED_RISK_IMPACT,',
'       '': '' || NVL(p.EXPECTED_RISK_LIKELIHOOD, ''-'') as EXPECTED_RISK_LIKELIHOOD,',
'       NVL(p.EXPECTED_RISK_OVERALL, ''-'') as EXPECTED_RISK_OVERALL,',
'',
'       '': '' || p.CREATED_DATE as CREATED_DATE,',
'       '': '' || p.CREATED_BY as CREATED_BY,',
'       '': '' || p.UPDATED_DATE as UPDATED_DATE,',
'       '': '' || p.UPDATED_BY as UPDATED_BY,',
'',
'       case ',
'        when INHERENT_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when INHERENT_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when INHERENT_OVERALL = ''Medium'' then ''#FFFF00''',
'        when INHERENT_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when INHERENT_OVERALL = ''High'' then ''#FF0000''',
'       end as INHERENT_bg_color,',
'       case ',
'        when RESIDUAL_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when RESIDUAL_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when RESIDUAL_OVERALL = ''Medium'' then ''#FFFF00''',
'        when RESIDUAL_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when RESIDUAL_OVERALL = ''High'' then ''#FF0000''',
'       end as RESIDUAL_bg_color,',
'       case ',
'        when EXPECTED_RISK_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#4CBB17''',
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
'       end as EXPECTED_RISK_color',
'  from XTD_PRTDV_DEPT_KPI p',
'  where p.ID = :P56_RISK_ID;'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(109357890764207419808)
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_show_nulls_as=>'-'
,p_query_no_data_found=>'No data found.'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734620663856697687)
,p_query_column_id=>21
,p_column_alias=>'CREATED_BY'
,p_column_display_sequence=>360
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734620289501697687)
,p_query_column_id=>20
,p_column_alias=>'CREATED_DATE'
,p_column_display_sequence=>350
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734622745331697688)
,p_query_column_id=>26
,p_column_alias=>'EXPECTED_RISK_BG_COLOR'
,p_column_display_sequence=>410
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734623953444697689)
,p_query_column_id=>29
,p_column_alias=>'EXPECTED_RISK_COLOR'
,p_column_display_sequence=>440
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734619152463697686)
,p_query_column_id=>17
,p_column_alias=>'EXPECTED_RISK_IMPACT'
,p_column_display_sequence=>310
,p_column_heading=>'Expected Risk Impact'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734619534637697686)
,p_query_column_id=>18
,p_column_alias=>'EXPECTED_RISK_LIKELIHOOD'
,p_column_display_sequence=>320
,p_column_heading=>'Expected Risk Likelihood'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734619943890697687)
,p_query_column_id=>19
,p_column_alias=>'EXPECTED_RISK_OVERALL'
,p_column_display_sequence=>330
,p_column_heading=>'Expected Risk Overall'
,p_column_html_expression=>'<span>: </span><span style="background-color:#EXPECTED_RISK_BG_COLOR#; display: inline-flex; min-width: fit-content; width: 42px; justify-content: center; align-items: center; color: #EXPECTED_RISK_COLOR#;">#EXPECTED_RISK_OVERALL#</span>'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734612756341697682)
,p_query_column_id=>1
,p_column_alias=>'ID'
,p_column_display_sequence=>10
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734621959001697688)
,p_query_column_id=>24
,p_column_alias=>'INHERENT_BG_COLOR'
,p_column_display_sequence=>390
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734623103392697689)
,p_query_column_id=>27
,p_column_alias=>'INHERENT_COLOR'
,p_column_display_sequence=>420
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734615110461697684)
,p_query_column_id=>7
,p_column_alias=>'INHERENT_EXISTING_CONTROL'
,p_column_display_sequence=>210
,p_column_heading=>'Inherent Existing Control'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734613154477697682)
,p_query_column_id=>2
,p_column_alias=>'INHERENT_IMPACT'
,p_column_display_sequence=>160
,p_column_heading=>'Inherent Impact'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734614324137697683)
,p_query_column_id=>5
,p_column_alias=>'INHERENT_IMPACT_REASON'
,p_column_display_sequence=>190
,p_column_heading=>'Inherent Impact Reason'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734613495443697682)
,p_query_column_id=>3
,p_column_alias=>'INHERENT_LIKELIHOOD'
,p_column_display_sequence=>170
,p_column_heading=>'Inherent Likelihood'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734614683649697683)
,p_query_column_id=>6
,p_column_alias=>'INHERENT_LIKELIHOOD_REASON'
,p_column_display_sequence=>200
,p_column_heading=>'Inherent Likelihood Reason'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734613916048697683)
,p_query_column_id=>4
,p_column_alias=>'INHERENT_OVERALL'
,p_column_display_sequence=>180
,p_column_heading=>'Inherent Overall'
,p_column_html_expression=>'<span>: </span><span style="background-color:#INHERENT_BG_COLOR#; display: inline-flex; min-width: fit-content; width: 42px; justify-content: center; align-items: center; color: #INHERENT_COLOR#;">#INHERENT_OVERALL#</span>'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734622313928697688)
,p_query_column_id=>25
,p_column_alias=>'RESIDUAL_BG_COLOR'
,p_column_display_sequence=>400
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734623492104697689)
,p_query_column_id=>28
,p_column_alias=>'RESIDUAL_COLOR'
,p_column_display_sequence=>430
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734618290981697686)
,p_query_column_id=>15
,p_column_alias=>'RESIDUAL_DUE_DATE'
,p_column_display_sequence=>290
,p_column_heading=>'Due Date'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734615534488697684)
,p_query_column_id=>8
,p_column_alias=>'RESIDUAL_IMPACT'
,p_column_display_sequence=>220
,p_column_heading=>'Residual Impact'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734617080047697685)
,p_query_column_id=>12
,p_column_alias=>'RESIDUAL_IMPACT_REASON'
,p_column_display_sequence=>260
,p_column_heading=>'Residual Impact Reason'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734615954961697684)
,p_query_column_id=>9
,p_column_alias=>'RESIDUAL_LIKELIHOOD'
,p_column_display_sequence=>230
,p_column_heading=>'Residual Likelihood'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734617507277697685)
,p_query_column_id=>13
,p_column_alias=>'RESIDUAL_LIKELIHOOD_REASON'
,p_column_display_sequence=>270
,p_column_heading=>'Residual Likelihood Reason'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734616345961697684)
,p_query_column_id=>10
,p_column_alias=>'RESIDUAL_OVERALL'
,p_column_display_sequence=>240
,p_column_heading=>'Residual Overall'
,p_column_html_expression=>'<span>: </span><span style="background-color:#RESIDUAL_BG_COLOR#; display: inline-flex; min-width: fit-content; width: 42px; justify-content: center; align-items: center; color: #RESIDUAL_COLOR#;">#RESIDUAL_OVERALL#</span>'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734618757184697686)
,p_query_column_id=>16
,p_column_alias=>'RESIDUAL_TREATMENT_PIC'
,p_column_display_sequence=>300
,p_column_heading=>'PIC'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734617884335697685)
,p_query_column_id=>14
,p_column_alias=>'RESIDUAL_TREATMENT_PLAN'
,p_column_display_sequence=>280
,p_column_heading=>'Treatment Plan'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734616758126697685)
,p_query_column_id=>11
,p_column_alias=>'RISK_ACCEPTED'
,p_column_display_sequence=>250
,p_column_heading=>'Risk Accepted?'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734621462965697688)
,p_query_column_id=>23
,p_column_alias=>'UPDATED_BY'
,p_column_display_sequence=>380
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734621122520697687)
,p_query_column_id=>22
,p_column_alias=>'UPDATED_DATE'
,p_column_display_sequence=>370
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(214173772649782192529)
,p_name=>'Risk Description'
,p_static_id=>'risk-description'
,p_template=>wwv_flow_imp.id(109357849561490419783)
,p_display_sequence=>40
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-AVPList--leftAligned'
,p_display_point=>'REGION_POSITION_02'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'WITH ranked_categories AS (',
'    SELECT c.*,',
'           ROW_NUMBER() OVER (',
'               PARTITION BY c.RISK_ID, c.CATEGORY, c.INHERENT_LOSS_EVENT ',
'               ORDER BY c.PERIOD DESC',
'           ) AS rn',
'    FROM XTD_PRTDV_CATEGORIES c',
'    WHERE c.PERIOD IN (EXTRACT(YEAR FROM SYSDATE), EXTRACT(YEAR FROM SYSDATE) - 1)',
')',
'select p.ID,',
'       '': '' || NVL(p.INHERENT_RISK, ''-'') as INHERENT_RISK,',
'       '': '' || NVL(p.INHERENT_CAUSE, ''-'') as INHERENT_CAUSE,',
'       '': '' || NVL(p.INHERENT_CONSEQUENCES, ''-'') as INHERENT_CONSEQUENCES,',
'       '': '' || NVL(p.INHERENT_OPPORTUNITY, ''-'') as INHERENT_OPPORTUNITY,',
'       '': '' || p.KPI as KPI,',
'       '': '' || p.KPI_ACTIVITY as KPI_ACTIVITY,',
'       '': '' || p.RISK_ID as RISK_ID,',
'       '': '' || p.COMPANY as COMPANY,',
'       '': '' || p.DIRECTORATE as DIRECTORATE,',
'       '': '' || p.PERIOD as PERIOD,',
'       '': '' || p.DIVISION as DIVISION,',
'       '': '' || p.RISK_OWNER as RISK_OWNER,',
'       '': '' || p.RISK_CATEGORY as RISK_CATEGORY,',
'       '': '' || CASE ',
'           WHEN c.FRAUD_FLAG = ''Y'' THEN ''Fraud''',
'           WHEN c.FRAUD_FLAG = ''N'' THEN ''Non Fraud''',
'           ELSE NULL',
'       END AS FRAUD_FLAG,',
'       '': '' || p.INHERENT_LOSS_EVENT as INHERENT_LOSS_EVENT,',
'       '': '' || p.CREATED_DATE as CREATED_DATE,',
'       '': '' || p.CREATED_BY as CREATED_BY,',
'       '': '' || p.UPDATED_DATE as UPDATED_DATE,',
'       '': '' || p.UPDATED_BY as UPDATED_BY',
'  from XTD_PRTDV_DEPT_KPI p',
'  left join ranked_categories c ON ',
'      c.RISK_ID = p.RISK_ID',
'      AND c.CATEGORY = p.RISK_CATEGORY',
'      AND c.INHERENT_LOSS_EVENT = p.INHERENT_LOSS_EVENT',
'      AND c.rn = 1',
'  where p.ID = :P56_RISK_ID;'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(109357890764207419808)
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_show_nulls_as=>'-'
,p_query_no_data_found=>'No data found.'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'Y'
,p_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- BACKUP (260402)',
'',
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
'--   where p.id = :P56_RISK_ID;',
'',
'  select p.ID,',
'       '': '' || NVL(p.INHERENT_RISK, ''-'') as INHERENT_RISK,',
'       '': '' || NVL(p.INHERENT_CAUSE, ''-'') as INHERENT_CAUSE,',
'       '': '' || NVL(p.INHERENT_CONSEQUENCES, ''-'') as INHERENT_CONSEQUENCES,',
'       '': '' || NVL(p.INHERENT_OPPORTUNITY, ''-'') as INHERENT_OPPORTUNITY,',
'       '': '' || p.KPI as KPI,',
'       '': '' || p.KPI_ACTIVITY as KPI_ACTIVITY,',
'       '': '' || p.RISK_ID as RISK_ID,',
'       '': '' || p.COMPANY as COMPANY,',
'       '': '' || p.DIRECTORATE as DIRECTORATE,',
'       '': '' || p.PERIOD as PERIOD,',
'       '': '' || p.DIVISION as DIVISION,',
'       '': '' || p.RISK_OWNER as RISK_OWNER,',
'       '': '' || p.RISK_CATEGORY as RISK_CATEGORY,',
'       '': '' || CASE ',
'           WHEN c.FRAUD_FLAG = ''Y'' THEN ''Fraud''',
'           WHEN c.FRAUD_FLAG = ''N'' THEN ''Non Fraud''',
'       ELSE NULL',
'       END AS FRAUD_FLAG,',
'       '': '' || p.INHERENT_LOSS_EVENT as INHERENT_LOSS_EVENT,',
'       '': '' || p.CREATED_DATE as CREATED_DATE,',
'       '': '' || p.CREATED_BY as CREATED_BY,',
'       '': '' || p.UPDATED_DATE as UPDATED_DATE,',
'       '': '' || p.UPDATED_BY as UPDATED_BY',
'  from XTD_PRTDV_DEPT_KPI p',
'  left join XTD_PRTDV_CATEGORIES c ON ',
'      c.RISK_ID = p.RISK_ID',
'  AND c.CATEGORY = p.RISK_CATEGORY',
'  AND c.INHERENT_LOSS_EVENT = p.INHERENT_LOSS_EVENT',
'  AND c.PERIOD = NVL(',
'                        (SELECT MAX(PERIOD) ',
'                         FROM XTD_PRTDV_CATEGORIES ',
'                         WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'                        EXTRACT(YEAR FROM SYSDATE) - 1',
'                    )',
'  where p.ID = :P56_RISK_ID;'))
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537384419021394167)
,p_query_column_id=>9
,p_column_alias=>'COMPANY'
,p_column_display_sequence=>20
,p_column_heading=>'Company'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537387562558394169)
,p_query_column_id=>18
,p_column_alias=>'CREATED_BY'
,p_column_display_sequence=>190
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537387194585394169)
,p_query_column_id=>17
,p_column_alias=>'CREATED_DATE'
,p_column_display_sequence=>180
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537384814263394167)
,p_query_column_id=>10
,p_column_alias=>'DIRECTORATE'
,p_column_display_sequence=>30
,p_column_heading=>'Directorate'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537385607808394168)
,p_query_column_id=>12
,p_column_alias=>'DIVISION'
,p_column_display_sequence=>40
,p_column_heading=>'Division'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13812901679074147603)
,p_query_column_id=>15
,p_column_alias=>'FRAUD_FLAG'
,p_column_display_sequence=>170
,p_column_heading=>'Fraud Risk'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537381176193394164)
,p_query_column_id=>1
,p_column_alias=>'ID'
,p_column_display_sequence=>10
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537381955782394165)
,p_query_column_id=>3
,p_column_alias=>'INHERENT_CAUSE'
,p_column_display_sequence=>130
,p_column_heading=>'Cause'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537382419811394165)
,p_query_column_id=>4
,p_column_alias=>'INHERENT_CONSEQUENCES'
,p_column_display_sequence=>140
,p_column_heading=>'Consequences'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537386815022394168)
,p_query_column_id=>16
,p_column_alias=>'INHERENT_LOSS_EVENT'
,p_column_display_sequence=>120
,p_column_heading=>'Risk/Loss Event/Issue'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537382775236394166)
,p_query_column_id=>5
,p_column_alias=>'INHERENT_OPPORTUNITY'
,p_column_display_sequence=>150
,p_column_heading=>'Opportunity'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537381604173394165)
,p_query_column_id=>2
,p_column_alias=>'INHERENT_RISK'
,p_column_display_sequence=>110
,p_column_heading=>'What Could Go Wrong?'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537383206283394166)
,p_query_column_id=>6
,p_column_alias=>'KPI'
,p_column_display_sequence=>80
,p_column_heading=>'KPI'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537383601620394166)
,p_query_column_id=>7
,p_column_alias=>'KPI_ACTIVITY'
,p_column_display_sequence=>90
,p_column_heading=>'Activity'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537385149165394167)
,p_query_column_id=>11
,p_column_alias=>'PERIOD'
,p_column_display_sequence=>70
,p_column_heading=>'Period'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537386397713394168)
,p_query_column_id=>14
,p_column_alias=>'RISK_CATEGORY'
,p_column_display_sequence=>160
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537383975649394167)
,p_query_column_id=>8
,p_column_alias=>'RISK_ID'
,p_column_display_sequence=>100
,p_column_heading=>'Risk ID'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537386005979394168)
,p_query_column_id=>13
,p_column_alias=>'RISK_OWNER'
,p_column_display_sequence=>50
,p_column_heading=>'Risk Owner'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537388412228394170)
,p_query_column_id=>20
,p_column_alias=>'UPDATED_BY'
,p_column_display_sequence=>210
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537387930423394169)
,p_query_column_id=>19
,p_column_alias=>'UPDATED_DATE'
,p_column_display_sequence=>200
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(214171476815869424940)
,p_plug_name=>'Risk Profile'
,p_static_id=>'risk-profile'
,p_region_name=>'Risk_Profile2'
,p_region_template_options=>'t-Region--noPadding:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>70
,p_plug_display_point=>'REGION_POSITION_02'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.ID, ',
'       p.KPI,',
'       p.KPI_ACTIVITY,',
'       p.RISK_ID,',
'       p.COMPANY,',
'       p.DIRECTORATE,',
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
'  where p.ID = :P56_RISK_ID;'))
,p_plug_source_type=>'NATIVE_IG'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(214173775547195192558)
,p_name=>'COMPANY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'COMPANY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Company'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>4000
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(214174325949921494216)
,p_name=>'CREATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_BY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Created By'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>170
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>1020
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(214174325773249494215)
,p_name=>'CREATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Created Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>160
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(214173775625747192559)
,p_name=>'DIRECTORATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'DIRECTORATE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Directorate'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>60
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>4000
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(214173775806118192561)
,p_name=>'DIVISION'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'DIVISION'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Division'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>80
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>4000
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(214173775133731192554)
,p_name=>'ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>false
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(214173775258350192555)
,p_name=>'KPI'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'KPI'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Kpi'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>100
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>16000
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(214173775293760192556)
,p_name=>'KPI_ACTIVITY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'KPI_ACTIVITY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Kpi Activity'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>110
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>16000
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(214173775750408192560)
,p_name=>'PERIOD'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PERIOD'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Period'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>130
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>4000
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(214173776026238192563)
,p_name=>'RISK_CATEGORY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RISK_CATEGORY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Risk Category'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>140
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>16000
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(214173776091531192564)
,p_name=>'RISK_DESCRIPTION'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RISK_DESCRIPTION'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Risk Description'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>150
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>32767
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(214173775427762192557)
,p_name=>'RISK_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RISK_ID'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Risk Id'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>120
,p_value_alignment=>'LEFT'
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
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(214173775871194192562)
,p_name=>'RISK_OWNER'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RISK_OWNER'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Risk Owner'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>90
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>4000
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(214174326144116494218)
,p_name=>'UPDATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_BY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Updated By'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>190
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>1020
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(214174326055221494217)
,p_name=>'UPDATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Updated Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>180
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(214171478279422424955)
,p_internal_uid=>200437064057563440786
,p_is_editable=>false
,p_lazy_loading=>false
,p_requires_filter=>false
,p_show_nulls_as=>'-'
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>false
,p_show_toolbar=>false
,p_toolbar_buttons=>null
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>false
,p_define_chart_view=>false
,p_enable_download=>false
,p_download_formats=>null
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function(config) {',
'    var toolbarData = $.apex.interactiveGrid.copyDefaultToolbar();',
'',
'    // new getNestedObject function makes it easy to set a property',
'    // on a nested object that may or may not yet exist.',
'    // If all nested objects always existed could just do this',
'    //    config.views.grid.features.gridView = false;',
'    // but they don''t',
'    apex.util.getNestedObject(config, "views.grid.features").gridView = false;',
'',
'    // remove some toolbar action menu items that don''t make sense',
'    toolbarData.toolbarRemove( "show-aggregate-dialog" );',
'    toolbarData.toolbarRemove( "format_submenu" );',
'    toolbarData.toolbarRemove( "selection_submenu" );',
'    config.toolbarData = toolbarData;',
'',
'    return config; // don''t forget to return this!',
'}'))
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(214171485108321442864)
,p_interactive_grid_id=>wwv_flow_imp.id(214171478279422424955)
,p_static_id=>'295710'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(214171485307569442864)
,p_report_id=>wwv_flow_imp.id(214171485108321442864)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(214174331771656497582)
,p_view_id=>wwv_flow_imp.id(214171485307569442864)
,p_display_seq=>16
,p_column_id=>wwv_flow_imp.id(214173775133731192554)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(214174332710487497586)
,p_view_id=>wwv_flow_imp.id(214171485307569442864)
,p_display_seq=>17
,p_column_id=>wwv_flow_imp.id(214173775258350192555)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(214174333662630497589)
,p_view_id=>wwv_flow_imp.id(214171485307569442864)
,p_display_seq=>18
,p_column_id=>wwv_flow_imp.id(214173775293760192556)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(214174334556539497592)
,p_view_id=>wwv_flow_imp.id(214171485307569442864)
,p_display_seq=>19
,p_column_id=>wwv_flow_imp.id(214173775427762192557)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(214174335420343497595)
,p_view_id=>wwv_flow_imp.id(214171485307569442864)
,p_display_seq=>20
,p_column_id=>wwv_flow_imp.id(214173775547195192558)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(214174336289771497598)
,p_view_id=>wwv_flow_imp.id(214171485307569442864)
,p_display_seq=>21
,p_column_id=>wwv_flow_imp.id(214173775625747192559)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(214174337233206497602)
,p_view_id=>wwv_flow_imp.id(214171485307569442864)
,p_display_seq=>22
,p_column_id=>wwv_flow_imp.id(214173775750408192560)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(214174338151086497606)
,p_view_id=>wwv_flow_imp.id(214171485307569442864)
,p_display_seq=>23
,p_column_id=>wwv_flow_imp.id(214173775806118192561)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(214174338964127497609)
,p_view_id=>wwv_flow_imp.id(214171485307569442864)
,p_display_seq=>24
,p_column_id=>wwv_flow_imp.id(214173775871194192562)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(214174339915962497612)
,p_view_id=>wwv_flow_imp.id(214171485307569442864)
,p_display_seq=>25
,p_column_id=>wwv_flow_imp.id(214173776026238192563)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(214174340809394497615)
,p_view_id=>wwv_flow_imp.id(214171485307569442864)
,p_display_seq=>26
,p_column_id=>wwv_flow_imp.id(214173776091531192564)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(214174341710590497619)
,p_view_id=>wwv_flow_imp.id(214171485307569442864)
,p_display_seq=>27
,p_column_id=>wwv_flow_imp.id(214174325773249494215)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(214174342579659497621)
,p_view_id=>wwv_flow_imp.id(214171485307569442864)
,p_display_seq=>28
,p_column_id=>wwv_flow_imp.id(214174325949921494216)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(214174343514864497624)
,p_view_id=>wwv_flow_imp.id(214171485307569442864)
,p_display_seq=>29
,p_column_id=>wwv_flow_imp.id(214174326055221494217)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(214174344406122497627)
,p_view_id=>wwv_flow_imp.id(214171485307569442864)
,p_display_seq=>30
,p_column_id=>wwv_flow_imp.id(214174326144116494218)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(214210470607989547415)
,p_name=>'Risk Profile'
,p_static_id=>'risk-profile-2'
,p_region_name=>'Risk_Profile'
,p_template=>wwv_flow_imp.id(109357849561490419783)
,p_display_sequence=>30
,p_region_sub_css_classes=>'mx-auto d-block'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--hideHeader:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-AVPList--leftAligned'
,p_display_point=>'REGION_POSITION_02'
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
'--   where p.id = :P56_RISK_ID;',
'',
'  select p.ID,',
'       p.INHERENT_RISK,',
'       p.INHERENT_CAUSE,',
'       p.INHERENT_CONSEQUENCES,',
'       p.INHERENT_OPPORTUNITY,',
'       p.KPI,',
'       p.KPI_ACTIVITY,',
'       ''<b>'' || p.COMPANY || ''</b>'' as COMPANY,',
'       ''<b>'' || p.DIRECTORATE || ''</b>'' as DIRECTORATE,',
'       ''<b>'' || p.RISK_OWNER || ''</b>'' as RISK_OWNER,',
'       ''<b>'' || p.DIVISION || ''</b>'' as DIVISION,',
'       p.RISK_ID,',
'       p.PERIOD,',
'       p.RISK_CATEGORY,',
'       p.INHERENT_LOSS_EVENT,',
'       p.CREATED_DATE,',
'       p.CREATED_BY,',
'       p.UPDATED_DATE,',
'       p.UPDATED_BY,',
'       p.STATUS',
'  from XTD_PRTDV_DEPT_KPI p',
'  where p.ID = :P56_RISK_ID;',
''))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(109357890764207419808)
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_show_nulls_as=>'-'
,p_query_no_data_found=>'No data found.'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537375317286394160)
,p_query_column_id=>8
,p_column_alias=>'COMPANY'
,p_column_display_sequence=>20
,p_column_heading=>'Company'
,p_column_alignment=>'CENTER'
,p_disable_sort_column=>'N'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537378897451394162)
,p_query_column_id=>17
,p_column_alias=>'CREATED_BY'
,p_column_display_sequence=>180
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537378457696394162)
,p_query_column_id=>16
,p_column_alias=>'CREATED_DATE'
,p_column_display_sequence=>170
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537375659213394160)
,p_query_column_id=>9
,p_column_alias=>'DIRECTORATE'
,p_column_display_sequence=>30
,p_column_heading=>'Directorate '
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537376426638394161)
,p_query_column_id=>11
,p_column_alias=>'DIVISION'
,p_column_display_sequence=>40
,p_column_heading=>'Division'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537372503533394158)
,p_query_column_id=>1
,p_column_alias=>'ID'
,p_column_display_sequence=>10
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537373318273394158)
,p_query_column_id=>3
,p_column_alias=>'INHERENT_CAUSE'
,p_column_display_sequence=>130
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537373688184394159)
,p_query_column_id=>4
,p_column_alias=>'INHERENT_CONSEQUENCES'
,p_column_display_sequence=>140
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537378048620394162)
,p_query_column_id=>15
,p_column_alias=>'INHERENT_LOSS_EVENT'
,p_column_display_sequence=>120
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537374101508394159)
,p_query_column_id=>5
,p_column_alias=>'INHERENT_OPPORTUNITY'
,p_column_display_sequence=>150
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537372859617394158)
,p_query_column_id=>2
,p_column_alias=>'INHERENT_RISK'
,p_column_display_sequence=>110
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537374435474394159)
,p_query_column_id=>6
,p_column_alias=>'KPI'
,p_column_display_sequence=>80
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537374885348394160)
,p_query_column_id=>7
,p_column_alias=>'KPI_ACTIVITY'
,p_column_display_sequence=>90
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537377237522394161)
,p_query_column_id=>13
,p_column_alias=>'PERIOD'
,p_column_display_sequence=>70
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537377690090394162)
,p_query_column_id=>14
,p_column_alias=>'RISK_CATEGORY'
,p_column_display_sequence=>160
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537376837057394161)
,p_query_column_id=>12
,p_column_alias=>'RISK_ID'
,p_column_display_sequence=>100
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537376073849394160)
,p_query_column_id=>10
,p_column_alias=>'RISK_OWNER'
,p_column_display_sequence=>50
,p_column_heading=>'Risk Owner'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537380079485394163)
,p_query_column_id=>20
,p_column_alias=>'STATUS'
,p_column_display_sequence=>60
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537379721564394163)
,p_query_column_id=>19
,p_column_alias=>'UPDATED_BY'
,p_column_display_sequence=>200
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537379294951394163)
,p_query_column_id=>18
,p_column_alias=>'UPDATED_DATE'
,p_column_display_sequence=>190
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109384210189563053368)
,p_plug_name=>'Risk Review by RM'
,p_static_id=>'risk-review-by-rm'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--hideHeader:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>50
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'WITH ranked_categories AS (',
'    SELECT c.*,',
'           ROW_NUMBER() OVER (',
'               PARTITION BY c.RISK_ID, c.CATEGORY, c.INHERENT_LOSS_EVENT ',
'               ORDER BY c.PERIOD DESC',
'           ) AS rn',
'    FROM XTD_PRTDV_CATEGORIES c',
'    WHERE c.PERIOD IN (EXTRACT(YEAR FROM SYSDATE), EXTRACT(YEAR FROM SYSDATE) - 1)',
')',
'select p.ID,',
'       p.COMPANY,',
'       p.PERIOD,',
'       p.DIVISION,',
'       p.RISK_OWNER,',
'       p.DIRECTORATE,',
'       p.COMPANY_ID,',
'       p.DIRECTORATE_ID,',
'       p.DIVISION_ID,',
'       p.DEPARTMENT_ID,',
'       p.RISK_ID,',
'       p.KPI_ID,',
'       p.KPI,',
'       p.KPI_ACTIVITY,',
'       p.INHERENT_RISK,',
'       p.INHERENT_LOSS_EVENT,',
'       p.INHERENT_CAUSE,',
'       p.INHERENT_CONSEQUENCES,',
'       p.INHERENT_OPPORTUNITY,',
'       p.RISK_CATEGORY,',
'       p.INHERENT_IMPACT,',
'       p.INHERENT_LIKELIHOOD,',
'       p.INHERENT_OVERALL,',
'       p.INHERENT_IMPACT_REASON,',
'       p.INHERENT_LIKELIHOOD_REASON,',
'       p.INHERENT_EXISTING_CONTROL,',
'       p.RESIDUAL_IMPACT,',
'       p.RESIDUAL_LIKELIHOOD,',
'       p.RESIDUAL_OVERALL,',
'       p.RISK_ACCEPTED,',
'       p.RESIDUAL_IMPACT_REASON,',
'       p.RESIDUAL_LIKELIHOOD_REASON,',
'       p.RESIDUAL_TREATMENT_PLAN,',
'       p.RESIDUAL_DUE_DATE,',
'       p.RESIDUAL_TREATMENT_PIC,',
'       p.EXPECTED_RISK_IMPACT,',
'       p.EXPECTED_RISK_LIKELIHOOD,',
'       p.EXPECTED_RISK_OVERALL,',
'       p.CREATED_DATE,',
'       p.CREATED_BY,',
'       CASE ',
'         WHEN p.UPDATED_DATE IS NOT NULL THEN ',
'           CASE ',
'             WHEN TRUNC(SYSDATE) = TRUNC(p.UPDATED_DATE) THEN ',
'               CASE ',
'                 WHEN (SYSDATE - p.UPDATED_DATE) * 24 < 1 THEN ',
'                   CASE ',
'                     WHEN (SYSDATE - p.UPDATED_DATE) * 24 * 60 < 1 THEN ',
'                       TO_CHAR(ROUND((SYSDATE - p.UPDATED_DATE) * 24 * 60 * 60)) || '' second(s) ago''',
'                     ELSE ',
'                       TO_CHAR(ROUND((SYSDATE - p.UPDATED_DATE) * 24 * 60)) || '' minute(s) ago''',
'                   END',
'                 WHEN (SYSDATE - p.UPDATED_DATE) * 24 < 24 THEN ',
'                   TO_CHAR(TRUNC((SYSDATE - p.UPDATED_DATE) * 24)) || '' hour(s), '' || ',
'                   TO_CHAR(TRUNC(MOD((SYSDATE - p.UPDATED_DATE) * 24 * 60, 60))) || '' minute(s) ago''',
'                 ELSE ',
'                   TO_CHAR(p.UPDATED_DATE, ''DD/MM/YYYY'')',
'               END',
'             ELSE ',
'               TO_CHAR(TRUNC(SYSDATE) - TRUNC(p.UPDATED_DATE)) || '' day(s) ago''',
'           END',
'         ELSE',
'           ''-''',
'       END AS UPDATED_DATE,',
'       p.UPDATED_BY,',
'       case ',
'        when INHERENT_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when INHERENT_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when INHERENT_OVERALL = ''Medium'' then ''#FFFF00''',
'        when INHERENT_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when INHERENT_OVERALL = ''High'' then ''#FF0000''',
'       end as INHERENT_bg_color,',
'       case ',
'        when RESIDUAL_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when RESIDUAL_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when RESIDUAL_OVERALL = ''Medium'' then ''#FFFF00''',
'        when RESIDUAL_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when RESIDUAL_OVERALL = ''High'' then ''#FF0000''',
'       end as RESIDUAL_bg_color,',
'       case ',
'        when EXPECTED_RISK_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when EXPECTED_RISK_OVERALL = ''Medium'' then ''#FFFF00''',
'        when EXPECTED_RISK_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when EXPECTED_RISK_OVERALL = ''High'' then ''#FF0000''',
'       end as EXPECTED_RISK_bg_color,',
'       case ',
'        when INHERENT_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as INHERENT_color,',
'       case ',
'        when RESIDUAL_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as RESIDUAL_color,',
'       case ',
'        when EXPECTED_RISK_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as EXPECTED_RISK_color,',
'       -- Column FRAUD_FLAG',
'       CASE ',
'           WHEN c.FRAUD_FLAG = ''Y'' THEN ''Fraud''',
'           WHEN c.FRAUD_FLAG = ''N'' THEN ''Non Fraud''',
'           ELSE NULL',
'       END AS FRAUD_FLAG',
'  from XTD_PRTDV_DEPT_KPI_REVISION p',
'  left join ranked_categories c ON ',
'      c.RISK_ID = p.RISK_ID',
'      AND c.CATEGORY = p.RISK_CATEGORY',
'      AND c.INHERENT_LOSS_EVENT = p.INHERENT_LOSS_EVENT',
'      AND c.rn = 1',
'  where p.id = :P56_RISK_ID;'))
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
,p_prn_page_header=>'Risk Review by RM'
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
,p_plug_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- BACKUP (260408) --',
'',
'select p.ID,',
'       p.COMPANY,',
'       p.PERIOD,',
'       p.DIVISION,',
'       p.RISK_OWNER,',
'       p.DIRECTORATE,',
'       p.COMPANY_ID,',
'       p.DIRECTORATE_ID,',
'       p.DIVISION_ID,',
'       p.DEPARTMENT_ID,',
'       p.RISK_ID,',
'       p.KPI_ID,',
'       p.KPI,',
'       p.KPI_ACTIVITY,',
'       p.INHERENT_RISK,',
'       p.INHERENT_LOSS_EVENT,',
'       p.INHERENT_CAUSE,',
'       p.INHERENT_CONSEQUENCES,',
'       p.INHERENT_OPPORTUNITY,',
'       p.RISK_CATEGORY,',
'       p.INHERENT_IMPACT,',
'       p.INHERENT_LIKELIHOOD,',
'       p.INHERENT_OVERALL,',
'       p.INHERENT_IMPACT_REASON,',
'       p.INHERENT_LIKELIHOOD_REASON,',
'       p.INHERENT_EXISTING_CONTROL,',
'       p.RESIDUAL_IMPACT,',
'       p.RESIDUAL_LIKELIHOOD,',
'       p.RESIDUAL_OVERALL,',
'       p.RISK_ACCEPTED,',
'       p.RESIDUAL_IMPACT_REASON,',
'       p.RESIDUAL_LIKELIHOOD_REASON,',
'       p.RESIDUAL_TREATMENT_PLAN,',
'       p.RESIDUAL_DUE_DATE,',
'       p.RESIDUAL_TREATMENT_PIC,',
'       p.EXPECTED_RISK_IMPACT,',
'       p.EXPECTED_RISK_LIKELIHOOD,',
'       p.EXPECTED_RISK_OVERALL,',
'       p.CREATED_DATE,',
'       p.CREATED_BY,',
'    --    p.UPDATED_DATE,',
'       CASE ',
'         WHEN p.UPDATED_DATE IS NOT NULL THEN ',
'           CASE ',
'             WHEN TRUNC(SYSDATE) = TRUNC(p.UPDATED_DATE) THEN ',
'               CASE ',
'                 WHEN (SYSDATE - p.UPDATED_DATE) * 24 < 1 THEN ',
'                   CASE ',
'                     WHEN (SYSDATE - p.UPDATED_DATE) * 24 * 60 < 1 THEN ',
'                       TO_CHAR(ROUND((SYSDATE - p.UPDATED_DATE) * 24 * 60 * 60)) || '' second(s) ago''',
'                     ELSE ',
'                       TO_CHAR(ROUND((SYSDATE - p.UPDATED_DATE) * 24 * 60)) || '' minute(s) ago''',
'                   END',
'                 WHEN (SYSDATE - p.UPDATED_DATE) * 24 < 24 THEN ',
'                   TO_CHAR(TRUNC((SYSDATE - p.UPDATED_DATE) * 24)) || '' hour(s), '' || ',
'                   TO_CHAR(TRUNC(MOD((SYSDATE - p.UPDATED_DATE) * 24 * 60, 60))) || '' minute(s) ago''',
'                 ELSE ',
'                   TO_CHAR(p.UPDATED_DATE, ''DD/MM/YYYY'')',
'               END',
'             ELSE ',
'               TO_CHAR(TRUNC(SYSDATE) - TRUNC(p.UPDATED_DATE)) || '' day(s) ago''',
'           END',
'         ELSE',
'           ''-''',
'       END AS UPDATED_DATE,',
'       p.UPDATED_BY,',
'       case ',
'        when INHERENT_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when INHERENT_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when INHERENT_OVERALL = ''Medium'' then ''#FFFF00''',
'        when INHERENT_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when INHERENT_OVERALL = ''High'' then ''#FF0000''',
'       end as INHERENT_bg_color,',
'       case ',
'        when RESIDUAL_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when RESIDUAL_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when RESIDUAL_OVERALL = ''Medium'' then ''#FFFF00''',
'        when RESIDUAL_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when RESIDUAL_OVERALL = ''High'' then ''#FF0000''',
'       end as RESIDUAL_bg_color,',
'       case ',
'        when EXPECTED_RISK_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when EXPECTED_RISK_OVERALL = ''Medium'' then ''#FFFF00''',
'        when EXPECTED_RISK_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when EXPECTED_RISK_OVERALL = ''High'' then ''#FF0000''',
'       end as EXPECTED_RISK_bg_color,',
'       case ',
'        when INHERENT_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as INHERENT_color,',
'       case ',
'        when RESIDUAL_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as RESIDUAL_color,',
'       case ',
'        when EXPECTED_RISK_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as EXPECTED_RISK_color',
'  from XTD_PRTDV_DEPT_KPI_REVISION p',
'  where p.id = :P56_RISK_ID;'))
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(109384210284475053369)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_show_nulls_as=>'-'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>95658666421747419900
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384210658676053373)
,p_db_column_name=>'COMPANY'
,p_display_order=>50
,p_column_identifier=>'D'
,p_column_label=>'Company'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384210624370053372)
,p_db_column_name=>'COMPANY_ID'
,p_display_order=>40
,p_column_identifier=>'C'
,p_column_label=>'Company ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384244315946301259)
,p_db_column_name=>'CREATED_BY'
,p_display_order=>420
,p_column_identifier=>'AN'
,p_column_label=>'Created By'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384244161243301258)
,p_db_column_name=>'CREATED_DATE'
,p_display_order=>410
,p_column_identifier=>'AM'
,p_column_label=>'Created Date'
,p_column_type=>'DATE'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384211170040053378)
,p_db_column_name=>'DEPARTMENT_ID'
,p_display_order=>100
,p_column_identifier=>'I'
,p_column_label=>'Department Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384210927420053375)
,p_db_column_name=>'DIRECTORATE'
,p_display_order=>70
,p_column_identifier=>'F'
,p_column_label=>'Directorate'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384210789250053374)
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
 p_id=>wwv_flow_imp.id(109384211092129053377)
,p_db_column_name=>'DIVISION'
,p_display_order=>90
,p_column_identifier=>'H'
,p_column_label=>'Division'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384210929985053376)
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
 p_id=>wwv_flow_imp.id(109384244814014301264)
,p_db_column_name=>'EXPECTED_RISK_BG_COLOR'
,p_display_order=>470
,p_column_identifier=>'AS'
,p_column_label=>'Expected Risk Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384245037002301267)
,p_db_column_name=>'EXPECTED_RISK_COLOR'
,p_display_order=>500
,p_column_identifier=>'AV'
,p_column_label=>'Expected Risk Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384243926753301255)
,p_db_column_name=>'EXPECTED_RISK_IMPACT'
,p_display_order=>380
,p_column_identifier=>'AJ'
,p_column_label=>'Expected Risk Impact'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384244026752301256)
,p_db_column_name=>'EXPECTED_RISK_LIKELIHOOD'
,p_display_order=>390
,p_column_identifier=>'AK'
,p_column_label=>'Expected Risk Likelihood'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384244062129301257)
,p_db_column_name=>'EXPECTED_RISK_OVERALL'
,p_display_order=>400
,p_column_identifier=>'AL'
,p_column_label=>'Expected Risk Overall'
,p_column_html_expression=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!-- <div class="#CSS_COLOR#">#RESIDUAL_OVERALL#</div> -->',
'',
'<div style="background-color:#EXPECTED_RISK_BG_COLOR#; text-align: center; color:#EXPECTED_RISK_COLOR#;">#EXPECTED_RISK_OVERALL#</div>'))
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812902787660147614)
,p_db_column_name=>'FRAUD_FLAG'
,p_display_order=>220
,p_column_identifier=>'BC'
,p_column_label=>'Fraud Risk'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384210408642053370)
,p_db_column_name=>'ID'
,p_display_order=>20
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384244561514301262)
,p_db_column_name=>'INHERENT_BG_COLOR'
,p_display_order=>450
,p_column_identifier=>'AQ'
,p_column_label=>'Inherent Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384211940837053386)
,p_db_column_name=>'INHERENT_CAUSE'
,p_display_order=>180
,p_column_identifier=>'Q'
,p_column_label=>'Cause'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384244899361301265)
,p_db_column_name=>'INHERENT_COLOR'
,p_display_order=>480
,p_column_identifier=>'AT'
,p_column_label=>'Inherent Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384212032033053387)
,p_db_column_name=>'INHERENT_CONSEQUENCES'
,p_display_order=>190
,p_column_identifier=>'R'
,p_column_label=>'Consequences'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384212866203053395)
,p_db_column_name=>'INHERENT_EXISTING_CONTROL'
,p_display_order=>280
,p_column_identifier=>'Z'
,p_column_label=>'Existing Control'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384212375805053390)
,p_db_column_name=>'INHERENT_IMPACT'
,p_display_order=>230
,p_column_identifier=>'U'
,p_column_label=>'Inherent Impact'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384212671027053393)
,p_db_column_name=>'INHERENT_IMPACT_REASON'
,p_display_order=>260
,p_column_identifier=>'X'
,p_column_label=>'Inherent Impact Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384212464430053391)
,p_db_column_name=>'INHERENT_LIKELIHOOD'
,p_display_order=>240
,p_column_identifier=>'V'
,p_column_label=>'Inherent Likelihood'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384212759587053394)
,p_db_column_name=>'INHERENT_LIKELIHOOD_REASON'
,p_display_order=>270
,p_column_identifier=>'Y'
,p_column_label=>'Inherent Likelihood Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384211901843053385)
,p_db_column_name=>'INHERENT_LOSS_EVENT'
,p_display_order=>170
,p_column_identifier=>'P'
,p_column_label=>'Risk/Loss Event/Issue'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384212214271053388)
,p_db_column_name=>'INHERENT_OPPORTUNITY'
,p_display_order=>200
,p_column_identifier=>'S'
,p_column_label=>'Opportunity'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384212533090053392)
,p_db_column_name=>'INHERENT_OVERALL'
,p_display_order=>250
,p_column_identifier=>'W'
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
 p_id=>wwv_flow_imp.id(109384211778948053384)
,p_db_column_name=>'INHERENT_RISK'
,p_display_order=>160
,p_column_identifier=>'O'
,p_column_label=>'What Could Go Wrong?'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384211607308053382)
,p_db_column_name=>'KPI'
,p_display_order=>140
,p_column_identifier=>'M'
,p_column_label=>'KPI'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384211679568053383)
,p_db_column_name=>'KPI_ACTIVITY'
,p_display_order=>150
,p_column_identifier=>'N'
,p_column_label=>'Activity'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812902709753147613)
,p_db_column_name=>'KPI_ID'
,p_display_order=>510
,p_column_identifier=>'BB'
,p_column_label=>'KPI ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384210507692053371)
,p_db_column_name=>'PERIOD'
,p_display_order=>30
,p_column_identifier=>'B'
,p_column_label=>'Period'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384244635653301263)
,p_db_column_name=>'RESIDUAL_BG_COLOR'
,p_display_order=>460
,p_column_identifier=>'AR'
,p_column_label=>'Residual Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384244954526301266)
,p_db_column_name=>'RESIDUAL_COLOR'
,p_display_order=>490
,p_column_identifier=>'AU'
,p_column_label=>'Residual Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13741671494722390777)
,p_db_column_name=>'RESIDUAL_DUE_DATE'
,p_display_order=>360
,p_column_identifier=>'AX'
,p_column_label=>'Due Date'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384212941558053396)
,p_db_column_name=>'RESIDUAL_IMPACT'
,p_display_order=>290
,p_column_identifier=>'AA'
,p_column_label=>'Residual Impact'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384213402607053400)
,p_db_column_name=>'RESIDUAL_IMPACT_REASON'
,p_display_order=>330
,p_column_identifier=>'AE'
,p_column_label=>'Residual Impact Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384213085795053397)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD'
,p_display_order=>300
,p_column_identifier=>'AB'
,p_column_label=>'Residual Likelihood'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384213503713053401)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD_REASON'
,p_display_order=>340
,p_column_identifier=>'AF'
,p_column_label=>'Residual Likelihood Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384213162459053398)
,p_db_column_name=>'RESIDUAL_OVERALL'
,p_display_order=>310
,p_column_identifier=>'AC'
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
 p_id=>wwv_flow_imp.id(109384243784958301254)
,p_db_column_name=>'RESIDUAL_TREATMENT_PIC'
,p_display_order=>370
,p_column_identifier=>'AI'
,p_column_label=>'PIC'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384243618254301252)
,p_db_column_name=>'RESIDUAL_TREATMENT_PLAN'
,p_display_order=>350
,p_column_identifier=>'AG'
,p_column_label=>'Treatment Plan'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384213277486053399)
,p_db_column_name=>'RISK_ACCEPTED'
,p_display_order=>320
,p_column_identifier=>'AD'
,p_column_label=>'Risk Accepted?'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384212300117053389)
,p_db_column_name=>'RISK_CATEGORY'
,p_display_order=>210
,p_column_identifier=>'T'
,p_column_label=>'Risk Category'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384211397960053380)
,p_db_column_name=>'RISK_ID'
,p_display_order=>120
,p_column_identifier=>'K'
,p_column_label=>'Risk ID'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384211319824053379)
,p_db_column_name=>'RISK_OWNER'
,p_display_order=>110
,p_column_identifier=>'J'
,p_column_label=>'Risk Owner'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109384244527037301261)
,p_db_column_name=>'UPDATED_BY'
,p_display_order=>440
,p_column_identifier=>'AP'
,p_column_label=>'Updated By'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13741671972660390782)
,p_db_column_name=>'UPDATED_DATE'
,p_display_order=>430
,p_column_identifier=>'BA'
,p_column_label=>'Updated Date'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(109384264492506313474)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'371428'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'RISK_ID:KPI:KPI_ACTIVITY:INHERENT_RISK:INHERENT_LOSS_EVENT:INHERENT_CAUSE:INHERENT_CONSEQUENCES:INHERENT_OPPORTUNITY:FRAUD_FLAG:INHERENT_IMPACT:INHERENT_LIKELIHOOD:INHERENT_OVERALL:INHERENT_IMPACT_REASON:INHERENT_LIKELIHOOD_REASON:INHERENT_EXISTING_C'
||'ONTROL:RESIDUAL_IMPACT:RESIDUAL_LIKELIHOOD:RESIDUAL_OVERALL:RISK_ACCEPTED:RESIDUAL_IMPACT_REASON:RESIDUAL_LIKELIHOOD_REASON:RESIDUAL_TREATMENT_PLAN:RESIDUAL_DUE_DATE:RESIDUAL_TREATMENT_PIC:EXPECTED_RISK_IMPACT:EXPECTED_RISK_LIKELIHOOD:EXPECTED_RISK_O'
||'VERALL'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(214179002623179575331)
,p_plug_name=>'Risk Review by RM'
,p_static_id=>'risk-review-by-rm-2'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--hideHeader:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>100
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- select p.ID,',
'--        p.RISK_ID,',
'--        p.INHERENT_IMPACT,',
'--        p.INHERENT_LIKELIHOOD,',
'--        p.INHERENT_OVERALL,',
'--        p.INHERENT_IMPACT_REASON,',
'--        p.INHERENT_LIKELIHOOD_REASON,',
'--        p.INHERENT_EXISTING_CONTROL,',
'--        p.CREATED_DATE,',
'--        p.CREATED_BY,',
'--        p.UPDATED_DATE,',
'--        p.UPDATED_BY,',
'--        case ',
'--         when INHERENT_OVERALL = ''Low'' then ''highlight_row1'' ',
'--         when INHERENT_OVERALL = ''Low to Medium'' then ''highlight_row2''',
'--         when INHERENT_OVERALL = ''Medium'' then ''#highlight_row3''',
'--         when INHERENT_OVERALL = ''Medium to High'' then ''highlight_row4''',
'--         when INHERENT_OVERALL = ''High'' then ''highlight_row5''',
'--        end css_color,',
'--        case ',
'--         when INHERENT_OVERALL = ''High'' then ''#FFFFFF''',
'--        end color',
'--   from XTD_PRTDV_DEPT_KPI p',
'--   where p.id = :P56_RISK_ID;',
'',
'-- select p.ID,',
'--        p.RISK_ID,',
'--        p.INHERENT_IMPACT,',
'--        p.INHERENT_LIKELIHOOD,',
'--        p.INHERENT_OVERALL,',
'--        p.INHERENT_IMPACT_REASON,',
'--        p.INHERENT_LIKELIHOOD_REASON,',
'--        p.INHERENT_EXISTING_CONTROL,',
'--        p.RESIDUAL_IMPACT,',
'--        p.RESIDUAL_LIKELIHOOD,',
'--        p.RESIDUAL_OVERALL,',
'--        p.RISK_ACCEPTED,',
'--        p.RESIDUAL_IMPACT_REASON,',
'--        p.RESIDUAL_LIKELIHOOD_REASON,',
'--        p.RESIDUAL_TREATMENT_PLAN,',
'--        p.RESIDUAL_DUE_DATE,',
'--        p.RESIDUAL_TREATMENT_PIC,',
'--        p.EXPECTED_RISK_IMPACT,',
'--        p.EXPECTED_RISK_LIKELIHOOD,',
'--        p.EXPECTED_RISK_OVERALL,',
'--        p.CREATED_DATE,',
'--        p.CREATED_BY,',
'--        p.UPDATED_DATE,',
'--        p.UPDATED_BY,',
'--        case ',
'--         when INHERENT_OVERALL = ''Low'' then ''#7CFC00'' ',
'--         when INHERENT_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'--         when INHERENT_OVERALL = ''Medium'' then ''#FFFF00''',
'--         when INHERENT_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'--         when INHERENT_OVERALL = ''High'' then ''#FF0000''',
'',
'--         when RESIDUAL_OVERALL = ''Low'' then ''#7CFC00'' ',
'--         when RESIDUAL_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'--         when RESIDUAL_OVERALL = ''Medium'' then ''#FFFF00''',
'--         when RESIDUAL_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'--         when RESIDUAL_OVERALL = ''High'' then ''#FF0000''',
'',
'--         when EXPECTED_RISK_OVERALL = ''Low'' then ''#7CFC00'' ',
'--         when EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'--         when EXPECTED_RISK_OVERALL = ''Medium'' then ''#FFFF00''',
'--         when EXPECTED_RISK_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'--         when EXPECTED_RISK_OVERALL = ''High'' then ''#FF0000''',
'--        end bg_color,',
'--        case ',
'--         when INHERENT_OVERALL = ''High'' then ''#FFFFFF''',
'--         when RESIDUAL_OVERALL = ''High'' then ''#FFFFFF''',
'--         when EXPECTED_RISK_OVERALL = ''High'' then ''#FFFFFF''',
'--        end color',
'--   from XTD_PRTDV_DEPT_KPI p',
'--   where p.id = :P56_RISK_ID;',
'',
'select p.ID_1,',
'       p.ID,',
'       p.COMPANY,',
'       p.PERIOD,',
'       p.DIVISION,',
'       p.RISK_OWNER,',
'       p.DIRECTORATE,',
'       p.COMPANY_ID,',
'       p.DIRECTORATE_ID,',
'       p.DIVISION_ID,',
'       p.DEPARTMENT_ID,',
'       p.RISK_ID,',
'       p.KPI_ID,',
'       p.KPI,',
'       p.KPI_ACTIVITY,',
'       p.INHERENT_RISK,',
'       p.INHERENT_LOSS_EVENT,',
'       p.INHERENT_CAUSE,',
'       p.INHERENT_CONSEQUENCES,',
'       p.INHERENT_OPPORTUNITY,',
'       p.RISK_CATEGORY,',
'       p.INHERENT_IMPACT,',
'       p.INHERENT_LIKELIHOOD,',
'       p.INHERENT_OVERALL,',
'       p.INHERENT_IMPACT_REASON,',
'       p.INHERENT_LIKELIHOOD_REASON,',
'       p.INHERENT_EXISTING_CONTROL,',
'       p.RESIDUAL_IMPACT,',
'       p.RESIDUAL_LIKELIHOOD,',
'       p.RESIDUAL_OVERALL,',
'       p.RISK_ACCEPTED,',
'       p.RESIDUAL_IMPACT_REASON,',
'       p.RESIDUAL_LIKELIHOOD_REASON,',
'       p.RESIDUAL_TREATMENT_PLAN,',
'       p.RESIDUAL_DUE_DATE,',
'       p.RESIDUAL_TREATMENT_PIC,',
'       p.EXPECTED_RISK_IMPACT,',
'       p.EXPECTED_RISK_LIKELIHOOD,',
'       p.EXPECTED_RISK_OVERALL,',
'       p.CREATED_DATE,',
'       p.CREATED_BY,',
'       p.UPDATED_DATE,',
'       p.UPDATED_BY,',
'       case ',
'        when INHERENT_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when INHERENT_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when INHERENT_OVERALL = ''Medium'' then ''#FFFF00''',
'        when INHERENT_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when INHERENT_OVERALL = ''High'' then ''#FF0000''',
'       end as INHERENT_bg_color,',
'       case ',
'        when RESIDUAL_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when RESIDUAL_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when RESIDUAL_OVERALL = ''Medium'' then ''#FFFF00''',
'        when RESIDUAL_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when RESIDUAL_OVERALL = ''High'' then ''#FF0000''',
'       end as RESIDUAL_bg_color,',
'       case ',
'        when EXPECTED_RISK_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when EXPECTED_RISK_OVERALL = ''Medium'' then ''#FFFF00''',
'        when EXPECTED_RISK_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when EXPECTED_RISK_OVERALL = ''High'' then ''#FF0000''',
'       end as EXPECTED_RISK_bg_color,',
'       case ',
'        when INHERENT_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as INHERENT_color,',
'       case ',
'        when RESIDUAL_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as RESIDUAL_color,',
'       case ',
'        when EXPECTED_RISK_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as EXPECTED_RISK_color',
'  from XTD_PRTDV_DEPT_KPI_REVIEW p',
'  where p.id = :P56_RISK_ID;'))
,p_plug_source_type=>'NATIVE_IR'
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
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
,p_prn_page_header=>'Risk Review by RM'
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
 p_id=>wwv_flow_imp.id(214179002718091575332)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_show_nulls_as=>'-'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>200444588496232591163
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179003092292575336)
,p_db_column_name=>'COMPANY'
,p_display_order=>50
,p_column_identifier=>'D'
,p_column_label=>'Company'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179003057986575335)
,p_db_column_name=>'COMPANY_ID'
,p_display_order=>40
,p_column_identifier=>'C'
,p_column_label=>'Company ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179036749562823222)
,p_db_column_name=>'CREATED_BY'
,p_display_order=>410
,p_column_identifier=>'AN'
,p_column_label=>'Created By'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179036594859823221)
,p_db_column_name=>'CREATED_DATE'
,p_display_order=>400
,p_column_identifier=>'AM'
,p_column_label=>'Created Date'
,p_column_type=>'DATE'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179003603656575341)
,p_db_column_name=>'DEPARTMENT_ID'
,p_display_order=>100
,p_column_identifier=>'I'
,p_column_label=>'Department Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179003361036575338)
,p_db_column_name=>'DIRECTORATE'
,p_display_order=>70
,p_column_identifier=>'F'
,p_column_label=>'Directorate'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179003222866575337)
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
 p_id=>wwv_flow_imp.id(214179003525745575340)
,p_db_column_name=>'DIVISION'
,p_display_order=>90
,p_column_identifier=>'H'
,p_column_label=>'Division'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179003363601575339)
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
 p_id=>wwv_flow_imp.id(214179037247630823227)
,p_db_column_name=>'EXPECTED_RISK_BG_COLOR'
,p_display_order=>460
,p_column_identifier=>'AS'
,p_column_label=>'Expected Risk Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179037470618823230)
,p_db_column_name=>'EXPECTED_RISK_COLOR'
,p_display_order=>490
,p_column_identifier=>'AV'
,p_column_label=>'Expected Risk Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179036360369823218)
,p_db_column_name=>'EXPECTED_RISK_IMPACT'
,p_display_order=>370
,p_column_identifier=>'AJ'
,p_column_label=>'Expected Risk Impact'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179036460368823219)
,p_db_column_name=>'EXPECTED_RISK_LIKELIHOOD'
,p_display_order=>380
,p_column_identifier=>'AK'
,p_column_label=>'Expected Risk Likelihood'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179036495745823220)
,p_db_column_name=>'EXPECTED_RISK_OVERALL'
,p_display_order=>390
,p_column_identifier=>'AL'
,p_column_label=>'Expected Risk Overall'
,p_column_html_expression=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!-- <div class="#CSS_COLOR#">#RESIDUAL_OVERALL#</div> -->',
'',
'<div style="background-color:#EXPECTED_RISK_BG_COLOR#; text-align: center; color:#EXPECTED_RISK_COLOR#;">#EXPECTED_RISK_OVERALL#</div>'))
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179002842258575333)
,p_db_column_name=>'ID'
,p_display_order=>20
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214180039329048672350)
,p_db_column_name=>'ID_1'
,p_display_order=>10
,p_column_identifier=>'AX'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179036995130823225)
,p_db_column_name=>'INHERENT_BG_COLOR'
,p_display_order=>440
,p_column_identifier=>'AQ'
,p_column_label=>'Inherent Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179004374453575349)
,p_db_column_name=>'INHERENT_CAUSE'
,p_display_order=>180
,p_column_identifier=>'Q'
,p_column_label=>'Cause'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179037332977823228)
,p_db_column_name=>'INHERENT_COLOR'
,p_display_order=>470
,p_column_identifier=>'AT'
,p_column_label=>'Inherent Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179004465649575350)
,p_db_column_name=>'INHERENT_CONSEQUENCES'
,p_display_order=>190
,p_column_identifier=>'R'
,p_column_label=>'Consequences'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179005299819575358)
,p_db_column_name=>'INHERENT_EXISTING_CONTROL'
,p_display_order=>270
,p_column_identifier=>'Z'
,p_column_label=>'Existing Control'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179004809421575353)
,p_db_column_name=>'INHERENT_IMPACT'
,p_display_order=>220
,p_column_identifier=>'U'
,p_column_label=>'Inherent Impact'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179005104643575356)
,p_db_column_name=>'INHERENT_IMPACT_REASON'
,p_display_order=>250
,p_column_identifier=>'X'
,p_column_label=>'Inherent Impact Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179004898046575354)
,p_db_column_name=>'INHERENT_LIKELIHOOD'
,p_display_order=>230
,p_column_identifier=>'V'
,p_column_label=>'Inherent Likelihood'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179005193203575357)
,p_db_column_name=>'INHERENT_LIKELIHOOD_REASON'
,p_display_order=>260
,p_column_identifier=>'Y'
,p_column_label=>'Inherent Likelihood Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179004335459575348)
,p_db_column_name=>'INHERENT_LOSS_EVENT'
,p_display_order=>170
,p_column_identifier=>'P'
,p_column_label=>'Risk/Loss Event/Issue'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179004647887575351)
,p_db_column_name=>'INHERENT_OPPORTUNITY'
,p_display_order=>200
,p_column_identifier=>'S'
,p_column_label=>'Opportunity'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179004966706575355)
,p_db_column_name=>'INHERENT_OVERALL'
,p_display_order=>240
,p_column_identifier=>'W'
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
 p_id=>wwv_flow_imp.id(214179004212564575347)
,p_db_column_name=>'INHERENT_RISK'
,p_display_order=>160
,p_column_identifier=>'O'
,p_column_label=>'What Could Go Wrong?'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179004040924575345)
,p_db_column_name=>'KPI'
,p_display_order=>140
,p_column_identifier=>'M'
,p_column_label=>'KPI'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179004113184575346)
,p_db_column_name=>'KPI_ACTIVITY'
,p_display_order=>150
,p_column_identifier=>'N'
,p_column_label=>'Activity'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214180037213001672329)
,p_db_column_name=>'KPI_ID'
,p_display_order=>130
,p_column_identifier=>'AW'
,p_column_label=>'KPI ID'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179002941308575334)
,p_db_column_name=>'PERIOD'
,p_display_order=>30
,p_column_identifier=>'B'
,p_column_label=>'Period'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179037069269823226)
,p_db_column_name=>'RESIDUAL_BG_COLOR'
,p_display_order=>450
,p_column_identifier=>'AR'
,p_column_label=>'Residual Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179037388142823229)
,p_db_column_name=>'RESIDUAL_COLOR'
,p_display_order=>480
,p_column_identifier=>'AU'
,p_column_label=>'Residual Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179036151024823216)
,p_db_column_name=>'RESIDUAL_DUE_DATE'
,p_display_order=>350
,p_column_identifier=>'AH'
,p_column_label=>'Due Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'DD/MM/YYYY'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179005375174575359)
,p_db_column_name=>'RESIDUAL_IMPACT'
,p_display_order=>280
,p_column_identifier=>'AA'
,p_column_label=>'Residual Impact'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179005836223575363)
,p_db_column_name=>'RESIDUAL_IMPACT_REASON'
,p_display_order=>320
,p_column_identifier=>'AE'
,p_column_label=>'Residual Impact Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179005519411575360)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD'
,p_display_order=>290
,p_column_identifier=>'AB'
,p_column_label=>'Residual Likelihood'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179005937329575364)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD_REASON'
,p_display_order=>330
,p_column_identifier=>'AF'
,p_column_label=>'Residual Likelihood Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179005596075575361)
,p_db_column_name=>'RESIDUAL_OVERALL'
,p_display_order=>300
,p_column_identifier=>'AC'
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
 p_id=>wwv_flow_imp.id(214179036218574823217)
,p_db_column_name=>'RESIDUAL_TREATMENT_PIC'
,p_display_order=>360
,p_column_identifier=>'AI'
,p_column_label=>'PIC'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179036051870823215)
,p_db_column_name=>'RESIDUAL_TREATMENT_PLAN'
,p_display_order=>340
,p_column_identifier=>'AG'
,p_column_label=>'Treatment Plan'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179005711102575362)
,p_db_column_name=>'RISK_ACCEPTED'
,p_display_order=>310
,p_column_identifier=>'AD'
,p_column_label=>'Risk Accepted?'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179004733733575352)
,p_db_column_name=>'RISK_CATEGORY'
,p_display_order=>210
,p_column_identifier=>'T'
,p_column_label=>'Risk Category'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179003831576575343)
,p_db_column_name=>'RISK_ID'
,p_display_order=>120
,p_column_identifier=>'K'
,p_column_label=>'Risk ID'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179003753440575342)
,p_db_column_name=>'RISK_OWNER'
,p_display_order=>110
,p_column_identifier=>'J'
,p_column_label=>'Risk Owner'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179036960653823224)
,p_db_column_name=>'UPDATED_BY'
,p_display_order=>430
,p_column_identifier=>'AP'
,p_column_label=>'Updated By'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(214179036794922823223)
,p_db_column_name=>'UPDATED_DATE'
,p_display_order=>420
,p_column_identifier=>'AO'
,p_column_label=>'Updated Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(214179056926122835437)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'371428'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID:PERIOD:COMPANY_ID:COMPANY:DIRECTORATE_ID:DIRECTORATE:DIVISION_ID:DIVISION:DEPARTMENT_ID:RISK_OWNER:RISK_ID:KPI:KPI_ACTIVITY:INHERENT_RISK:INHERENT_LOSS_EVENT:INHERENT_CAUSE:INHERENT_CONSEQUENCES:INHERENT_OPPORTUNITY:RISK_CATEGORY:INHERENT_IMPACT:I'
||'NHERENT_LIKELIHOOD:INHERENT_OVERALL:INHERENT_IMPACT_REASON:INHERENT_LIKELIHOOD_REASON:INHERENT_EXISTING_CONTROL:RESIDUAL_IMPACT:RESIDUAL_LIKELIHOOD:RESIDUAL_OVERALL:RISK_ACCEPTED:RESIDUAL_IMPACT_REASON:RESIDUAL_LIKELIHOOD_REASON:RESIDUAL_TREATMENT_PL'
||'AN:RESIDUAL_DUE_DATE:RESIDUAL_TREATMENT_PIC:EXPECTED_RISK_IMPACT:EXPECTED_RISK_LIKELIHOOD:EXPECTED_RISK_OVERALL:CREATED_DATE:CREATED_BY:UPDATED_DATE:UPDATED_BY:INHERENT_BG_COLOR:RESIDUAL_BG_COLOR:EXPECTED_RISK_BG_COLOR:INHERENT_COLOR:RESIDUAL_COLOR:E'
||'XPECTED_RISK_COLOR'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(214181845181246938946)
,p_name=>'Status'
,p_static_id=>'status'
,p_template=>wwv_flow_imp.id(109357849561490419783)
,p_display_sequence=>20
,p_region_sub_css_classes=>'mx-auto d-block'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--hideHeader:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-AVPList--leftAligned'
,p_display_point=>'REGION_POSITION_02'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'  select p.ID,',
'       p.INHERENT_RISK,',
'       p.INHERENT_CAUSE,',
'       p.INHERENT_CONSEQUENCES,',
'       p.INHERENT_OPPORTUNITY,',
'       p.KPI,',
'       p.KPI_ACTIVITY,',
'       ''<b>'' || p.COMPANY || ''</b>'' as COMPANY,',
'       ''<b>'' || p.DIRECTORATE || ''</b>'' as DIRECTORATE,',
'       ''<b>'' || p.RISK_OWNER || ''</b>'' as RISK_OWNER,',
'       ''<b>'' || p.DIVISION || ''</b>'' as DIVISION,',
'       ''<b>'' || p.STATUS || ''</b>'' as STATUS,',
'       p.RISK_ID,',
'       p.PERIOD,',
'       p.RISK_CATEGORY,',
'       p.INHERENT_LOSS_EVENT,',
'       p.CREATED_DATE,',
'       p.CREATED_BY,',
'       p.UPDATED_DATE,',
'       p.UPDATED_BY,',
'       case ',
'        when STATUS = ''OPEN'' then ''#A9A9A9'' ',
'        when STATUS = ''ON PROGRESS'' then ''#00AF50''',
'        when STATUS = ''SUBMITTED FOR REVIEW'' then ''#FFFF00''',
'        when STATUS = ''ON REVIEW'' then ''#FFFF00''',
'        when STATUS = ''SUBMITTED FOR APPROVAL'' then ''#4CBB17''',
'        when STATUS = ''APPROVED'' then ''#7CFC00''',
'        when STATUS = ''NEED REVISION'' then ''#FFAA1D''',
'        when STATUS = ''ON REVISION'' then ''#FFCC99''',
'        when STATUS = ''SUBMITTED FOR REVIEW (REVISION)'' then ''#FFFF00''',
'       end as STATUS_bg_color,',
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
'    END AS STATUS_text_color',
'  from XTD_PRTDV_DEPT_KPI p',
'  where p.ID = :P56_RISK_ID;'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(109357890764207419808)
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_show_nulls_as=>'-'
,p_query_no_data_found=>'No data found.'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537339968494394128)
,p_query_column_id=>8
,p_column_alias=>'COMPANY'
,p_column_display_sequence=>20
,p_hidden_column=>'Y'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537343978982394131)
,p_query_column_id=>18
,p_column_alias=>'CREATED_BY'
,p_column_display_sequence=>180
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537343598424394130)
,p_query_column_id=>17
,p_column_alias=>'CREATED_DATE'
,p_column_display_sequence=>170
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537340417343394128)
,p_query_column_id=>9
,p_column_alias=>'DIRECTORATE'
,p_column_display_sequence=>30
,p_hidden_column=>'Y'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537341150015394129)
,p_query_column_id=>11
,p_column_alias=>'DIVISION'
,p_column_display_sequence=>40
,p_hidden_column=>'Y'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537337164153394126)
,p_query_column_id=>1
,p_column_alias=>'ID'
,p_column_display_sequence=>10
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537338012441394126)
,p_query_column_id=>3
,p_column_alias=>'INHERENT_CAUSE'
,p_column_display_sequence=>130
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537338352905394127)
,p_query_column_id=>4
,p_column_alias=>'INHERENT_CONSEQUENCES'
,p_column_display_sequence=>140
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537343213702394130)
,p_query_column_id=>16
,p_column_alias=>'INHERENT_LOSS_EVENT'
,p_column_display_sequence=>120
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537338749942394127)
,p_query_column_id=>5
,p_column_alias=>'INHERENT_OPPORTUNITY'
,p_column_display_sequence=>150
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537337533646394126)
,p_query_column_id=>2
,p_column_alias=>'INHERENT_RISK'
,p_column_display_sequence=>110
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537339142526394127)
,p_query_column_id=>6
,p_column_alias=>'KPI'
,p_column_display_sequence=>80
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537339604666394128)
,p_query_column_id=>7
,p_column_alias=>'KPI_ACTIVITY'
,p_column_display_sequence=>90
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537342394729394130)
,p_query_column_id=>14
,p_column_alias=>'PERIOD'
,p_column_display_sequence=>70
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537342751433394130)
,p_query_column_id=>15
,p_column_alias=>'RISK_CATEGORY'
,p_column_display_sequence=>160
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537342001492394129)
,p_query_column_id=>13
,p_column_alias=>'RISK_ID'
,p_column_display_sequence=>100
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537340797950394128)
,p_query_column_id=>10
,p_column_alias=>'RISK_OWNER'
,p_column_display_sequence=>50
,p_hidden_column=>'Y'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537341620501394129)
,p_query_column_id=>12
,p_column_alias=>'STATUS'
,p_column_display_sequence=>60
,p_column_heading=>'Status'
,p_column_html_expression=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<tr>',
'    <td>',
'        <span style="background-color:#STATUS_BG_COLOR#; color: #STATUS_TEXT_COLOR#; font-weight:bold; text-align:center; max-width:50px; min-width:fit-content;">#STATUS#</span>',
'    </td>',
'    <td>',
'        <a href="f?p=&APP_ID.:82:&APP_SESSION.::::" style="color: inherit; text-decoration: none;"><i class="fa fa-question-circle-o"></i></a>',
'    </td>',
'</tr>',
''))
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537345197337394131)
,p_query_column_id=>21
,p_column_alias=>'STATUS_BG_COLOR'
,p_column_display_sequence=>210
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13735333949311033995)
,p_query_column_id=>22
,p_column_alias=>'STATUS_TEXT_COLOR'
,p_column_display_sequence=>220
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537344753206394131)
,p_query_column_id=>20
,p_column_alias=>'UPDATED_BY'
,p_column_display_sequence=>200
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(118537344393314394131)
,p_query_column_id=>19
,p_column_alias=>'UPDATED_DATE'
,p_column_display_sequence=>190
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(120485381839956176524)
,p_name=>'Version History'
,p_static_id=>'version-history'
,p_template=>wwv_flow_imp.id(109357849561490419783)
,p_display_sequence=>60
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-AVPList--leftAligned'
,p_display_point=>'REGION_POSITION_02'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'  select p.ID,',
'       '': '' || TO_CHAR(p.CREATED_DATE, ''DD/MM/YYYY'') as CREATED_DATE,',
'       '': '' || p.CREATED_BY as CREATED_BY,',
'    --    CASE ',
'    --      WHEN p.UPDATED_DATE IS NOT NULL THEN ',
'    --        CASE ',
'    --          WHEN TRUNC(SYSDATE) = TRUNC(p.UPDATED_DATE) THEN ',
'    --            CASE ',
'    --              WHEN (SYSDATE - p.UPDATED_DATE) * 24 < 1 THEN ',
'    --                CASE ',
'    --                  WHEN (SYSDATE - p.UPDATED_DATE) * 24 * 60 < 1 THEN ',
'    --                    '': '' || TO_CHAR((SYSDATE - p.UPDATED_DATE) * 24 * 60 * 60, ''FM99990'') || '' second(s) ago''',
'    --                  ELSE ',
'    --                    '': '' || TO_CHAR((SYSDATE - p.UPDATED_DATE) * 24 * 60, ''FM99990'') || '' minute(s) ago''',
'    --                END',
'    --              ELSE ',
'    --                '': '' || TO_CHAR((SYSDATE - p.UPDATED_DATE) * 24, ''FM99990'') || '' hour(s) ago''',
'    --            END',
'    --          ELSE ',
'    --         --    '': '' || TO_CHAR(TRUNC(SYSDATE) - TRUNC(p.UPDATED_DATE)) || '' days ago''',
'    --            CASE',
'    --              WHEN (SYSDATE - p.UPDATED_DATE) >= 1 THEN ',
'    --                '': '' || TO_CHAR(p.UPDATED_DATE, ''DD/MM/YYYY'')',
'    --              ELSE ',
'    --                '': '' || TO_CHAR(TRUNC(SYSDATE) - TRUNC(p.UPDATED_DATE)) || '' day(s) ago''',
'    --            END',
'    --        END',
'       '': '' || CASE ',
'         WHEN p.UPDATED_DATE IS NOT NULL THEN ',
'           CASE ',
'             WHEN TRUNC(SYSDATE) = TRUNC(p.UPDATED_DATE) THEN ',
'               CASE ',
'                 WHEN (SYSDATE - p.UPDATED_DATE) * 24 < 1 THEN ',
'                   CASE ',
'                     WHEN (SYSDATE - p.UPDATED_DATE) * 24 * 60 < 1 THEN ',
'                       TO_CHAR(ROUND((SYSDATE - p.UPDATED_DATE) * 24 * 60 * 60)) || '' second(s) ago''',
'                     ELSE ',
'                       TO_CHAR(ROUND((SYSDATE - p.UPDATED_DATE) * 24 * 60)) || '' minute(s) ago''',
'                   END',
'                 WHEN (SYSDATE - p.UPDATED_DATE) * 24 < 24 THEN ',
'                   TO_CHAR(TRUNC((SYSDATE - p.UPDATED_DATE) * 24)) || '' hour(s), '' || ',
'                   TO_CHAR(TRUNC(MOD((SYSDATE - p.UPDATED_DATE) * 24 * 60, 60))) || '' minute(s) ago''',
'                 ELSE ',
'                   TO_CHAR(p.UPDATED_DATE, ''DD/MM/YYYY'')',
'               END',
'             ELSE ',
'               TO_CHAR(TRUNC(SYSDATE) - TRUNC(p.UPDATED_DATE)) || '' day(s) ago''',
'           END',
'         ELSE',
'           ''-''',
'       END AS UPDATED_DATE,',
'       '': '' || NVL(p.UPDATED_BY, ''-'') as UPDATED_BY',
'  from XTD_PRTDV_DEPT_KPI p',
'  where p.ID = :P56_RISK_ID;'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(109357890764207419808)
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_show_nulls_as=>'-'
,p_query_no_data_found=>'No data found.'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734626237434707281)
,p_query_column_id=>3
,p_column_alias=>'CREATED_BY'
,p_column_display_sequence=>60
,p_column_heading=>'Created By'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734625826861707281)
,p_query_column_id=>2
,p_column_alias=>'CREATED_DATE'
,p_column_display_sequence=>50
,p_column_heading=>'<em> Created Date </em>'
,p_column_format=>'DD/MM/YYYY'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734625399497707280)
,p_query_column_id=>1
,p_column_alias=>'ID'
,p_column_display_sequence=>10
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734627040058707281)
,p_query_column_id=>5
,p_column_alias=>'UPDATED_BY'
,p_column_display_sequence=>80
,p_column_heading=>'Updated By'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734626592016707281)
,p_query_column_id=>4
,p_column_alias=>'UPDATED_DATE'
,p_column_display_sequence=>70
,p_column_heading=>'Updated Date'
,p_column_format=>'SINCE'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(118537346793999394133)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(214181845181246938946)
,p_button_name=>'Approve'
,p_static_id=>'approve'
,p_button_static_id=>'Approve_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Approve'
,p_button_position=>'NEXT'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO v_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P56_RISK_ID;',
'',
'    IF ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''SUPERVISOR'') ',
'    OR ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''UNIT_HEAD'') ',
'    AND',
'    NOT APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''CONTRIBUTOR'') ',
'    THEN',
'        IF v_status IN (''SUBMITTED FOR APPROVAL'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-check-circle'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(118537347933342394134)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(214181845181246938946)
,p_button_name=>'Approved'
,p_static_id=>'approved'
,p_button_static_id=>'Approved_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Approved'
,p_button_position=>'NEXT'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO v_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P56_RISK_ID;',
'',
'    IF ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT'') ',
'    OR ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'') ',
'    AND',
'    NOT APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''CONTRIBUTOR'') ',
'    THEN',
'        IF v_status IN (''APPROVED'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-check-circle'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(118537347191001394133)
,p_button_sequence=>90
,p_button_plug_id=>wwv_flow_imp.id(214181845181246938946)
,p_button_name=>'Claim'
,p_static_id=>'claim'
,p_button_static_id=>'claim_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Claim'
,p_button_position=>'NEXT'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_status VARCHAR2(100);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO l_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P56_RISK_ID;',
'',
'    IF APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT''',
'       ) AND l_status = ''SUBMITTED FOR REVIEW'' THEN',
'        RETURN TRUE;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-check-circle'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(118537348779867394134)
,p_button_sequence=>100
,p_button_plug_id=>wwv_flow_imp.id(214181845181246938946)
,p_button_name=>'Claimed'
,p_static_id=>'claimed'
,p_button_static_id=>'claimed_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Claimed'
,p_button_position=>'NEXT'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_status VARCHAR2(100);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO l_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P56_RISK_ID;',
'',
'    IF APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT''',
'       ) AND l_status = ''ON REVIEW'' THEN',
'        RETURN TRUE;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-check-circle'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13813070227105172512)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(13986966494747150328)
,p_button_name=>'DOWNLOAD'
,p_static_id=>'download'
,p_button_static_id=>'download_button'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Download .xlsx'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:99:&SESSION.:IR[risk_register]_XLSX_N:&DEBUG.::P99_HEADER_ID,P99_PERIOD,P99_RISK_OWNER:&P56_RISK_ID.,&P56_PERIOD.,&P56_RISK_OWNER.'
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
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(118537441880825394257)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(214171476815869424940)
,p_button_name=>'Edit_1'
,p_static_id=>'edit'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--simple'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Edit'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:9:&SESSION.::&DEBUG.::P9_ID:&P56_RISK_ID.#ID#'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(118537345942168394132)
,p_button_sequence=>110
,p_button_plug_id=>wwv_flow_imp.id(214181845181246938946)
,p_button_name=>'Edit'
,p_static_id=>'edit-2'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Edit'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:9:&SESSION.::&DEBUG.::P9_ID:&P56_RISK_ID.#ID#'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(100);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO v_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P56_RISK_ID;',
'',
'    IF ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''CONTRIBUTOR'')',
'    OR ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''UNIT_HEAD'')',
'    AND ',
'    NOT APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'') ',
'    AND',
'    NOT APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT'')',
'    THEN',
'        IF v_status IN (''OPEN'', ''ON PROGRESS'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13763669719438005645)
,p_button_sequence=>120
,p_button_plug_id=>wwv_flow_imp.id(214181845181246938946)
,p_button_name=>'Edit2'
,p_static_id=>'edit-3'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Edit'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:3:&SESSION.::&DEBUG.::P3_ID:&P56_RISK_ID.'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(100);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO v_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P56_RISK_ID;',
'',
'    IF ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''CONTRIBUTOR'')',
'    OR ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''SUPERVISOR'')',
'    OR ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''UNIT_HEAD'')',
'    AND ',
'    NOT APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'')',
'    AND',
'    NOT APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT'')',
'    THEN',
'        IF v_status IN (''OPEN'', ''ON PROGRESS'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(118537346395928394133)
,p_button_sequence=>140
,p_button_plug_id=>wwv_flow_imp.id(214181845181246938946)
,p_button_name=>'Edit_Admin'
,p_static_id=>'edit-admin'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Edit'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:45:&SESSION.::&DEBUG.::P45_ID:&P56_RISK_ID.'
,p_confirm_message=>'Apakah Anda yakin ingin melakukan aksi ini?'
,p_confirm_style=>'information'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO v_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P56_RISK_ID;',
'',
'    IF ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT'') ',
'    OR ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'') ',
'    AND',
'    NOT APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''CONTRIBUTOR'') ',
'    THEN',
'        IF v_status IN (',
'            ''OPEN'', ',
'            ''ON PROGRESS'', ',
'            ''SUBMITTED FOR REVIEW'', ',
'            ''ON REVIEW'', ',
'            ''SUBMITTED FOR APPROVAL'', ',
'            ''ON REVISION'',',
'            ''NEED REVISION'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(118537349611460394135)
,p_button_sequence=>130
,p_button_plug_id=>wwv_flow_imp.id(214181845181246938946)
,p_button_name=>'Edit_Revision'
,p_static_id=>'edit-revision'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Edit'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:46:&SESSION.::&DEBUG.::P46_ID:&P56_RISK_ID.'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(100);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO v_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P56_RISK_ID;',
'',
'    IF ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''CONTRIBUTOR'')',
'    OR ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''SUPERVISOR'')',
'    OR ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''UNIT_HEAD'')',
'    AND ',
'    NOT APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'')',
'    AND',
'    NOT APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT'')',
'    THEN',
'        IF v_status IN (''NEED REVISION'', ''ON REVISION'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(118537350397658394135)
,p_button_sequence=>60
,p_button_plug_id=>wwv_flow_imp.id(214181845181246938946)
,p_button_name=>'Need_Revision'
,p_static_id=>'need-revision'
,p_button_static_id=>'Need_Revision_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Need Revision!'
,p_button_position=>'PREVIOUS'
,p_confirm_message=>'Apakah Anda yakin akan <b> mengirimkan kembali </b> risk ini kepada risk owner untuk <b> dilakukan revisi </b>?'
,p_confirm_style=>'information'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO v_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P56_RISK_ID;',
'',
'    IF ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT'') ',
'    OR ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'') ',
'    AND',
'    NOT APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''CONTRIBUTOR'') ',
'    THEN',
'        IF v_status IN (''ON REVIEW'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-minus-circle'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(118537349186841394135)
,p_button_sequence=>80
,p_button_plug_id=>wwv_flow_imp.id(214181845181246938946)
,p_button_name=>'Review'
,p_static_id=>'review'
,p_button_static_id=>'Review_button'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Review'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:42:&SESSION.::&DEBUG.::P42_ID:&P56_RISK_ID.'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_status VARCHAR2(100);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO l_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P56_RISK_ID;',
'',
'    IF APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT''',
'       ) AND l_status = ''ON REVIEW'' THEN',
'        RETURN TRUE;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-pencil-square-o'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(118537442299302394258)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(214171476815869424940)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_static_id=>'SAVE_BUTTON'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_confirm_message=>'Apakah Anda yakin informasi yang diberikan berikan sudah benar?'
,p_button_condition=>'P56_RISK_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(118537347571064394133)
,p_button_sequence=>70
,p_button_plug_id=>wwv_flow_imp.id(214181845181246938946)
,p_button_name=>'Sent_for_Revision'
,p_static_id=>'sent-for-revision'
,p_button_static_id=>'Sent_for_Revision'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Sent for Revision'
,p_button_position=>'NEXT'
,p_confirm_message=>'Apakah Anda yakin akan <b> mengirimkan kembali </b> risk ini kepada risk owner untuk <b> dilakukan revisi </b>?'
,p_confirm_style=>'information'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO v_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P56_RISK_ID;',
'',
'    IF ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT'') ',
'    OR ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'') ',
'    AND',
'    NOT APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''CONTRIBUTOR'') ',
'    THEN',
'        IF v_status IN (''NEED REVISION'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-minus-circle'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(118537345577759394132)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(214181845181246938946)
,p_button_name=>'Submit_for_Approval'
,p_static_id=>'submit-for-approval'
,p_button_static_id=>'Submit_for_Approval_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Submit For Approval'
,p_button_position=>'PREVIOUS'
,p_confirm_message=>'Apakah Anda yakin akan mengirimkan risk ini kepada supervisor atau unit head dari risk owner terkait untuk <b> dilakukan approval </b>?'
,p_confirm_style=>'information'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_status VARCHAR2(100);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO l_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P56_RISK_ID;',
'',
'    IF APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT''',
'       ) AND l_status = ''ON REVIEW'' THEN',
'        RETURN TRUE;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-angle-double-up'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(118537349939072394135)
,p_button_sequence=>70
,p_button_plug_id=>wwv_flow_imp.id(214181845181246938946)
,p_button_name=>'Submit_for_Review'
,p_static_id=>'submit-for-review'
,p_button_static_id=>'Submit_for_Review_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Submit For Review'
,p_button_position=>'NEXT'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_status VARCHAR2(100);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO l_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P56_RISK_ID;',
'',
'    IF APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''CONTRIBUTOR''',
'       )',
'    THEN',
'        IF l_status IN (''ON PROGRESS'', ''ON REVISION'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-angle-double-up'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(118537348382455394134)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(214181845181246938946)
,p_button_name=>'Submitted_for_Approval'
,p_static_id=>'submitted-for-approval'
,p_button_static_id=>'Submitted_for_Approval_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Submitted For Approval'
,p_button_position=>'PREVIOUS'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_status VARCHAR2(100);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO l_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P56_RISK_ID;',
'',
'    IF APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT''',
'       ) AND l_status = ''SUBMITTED FOR APPROVAL'' THEN',
'        RETURN TRUE;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-check-circle'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13812899289030147579)
,p_name=>'P56_PERIOD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(214210470607989547415)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(214160358487732253201)
,p_name=>'P56_RISK_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(214210470607989547415)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13812899411539147580)
,p_name=>'P56_RISK_OWNER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(214210470607989547415)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(118537450240296394263)
,p_name=>'Refresh_5_1_1'
,p_static_id=>'refresh'
,p_event_sequence=>50
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(214179002623179575331)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(118537450771491394263)
,p_event_id=>wwv_flow_imp.id(118537450240296394263)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(214179002623179575331)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(118537454747714394265)
,p_name=>'Refresh_1_1'
,p_static_id=>'refresh-2'
,p_event_sequence=>100
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(214210470607989547415)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(118537455304365394266)
,p_event_id=>wwv_flow_imp.id(118537454747714394265)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(214210470607989547415)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(118537455693637394266)
,p_name=>'Refresh_1_1_1'
,p_static_id=>'refresh-3'
,p_event_sequence=>110
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(214173772649782192529)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(118537456122240394266)
,p_event_id=>wwv_flow_imp.id(118537455693637394266)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(214173772649782192529)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(118537456698405394266)
,p_name=>'Refresh_1_1_1_1'
,p_static_id=>'refresh-4'
,p_event_sequence=>120
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(214173772649782192529)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(118537457584508394267)
,p_name=>'Refresh_1_1_1_1_1'
,p_static_id=>'refresh-5'
,p_event_sequence=>130
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(214173772649782192529)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(118537458112202394267)
,p_event_id=>wwv_flow_imp.id(118537457584508394267)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(214181845181246938946)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(118537445711041394260)
,p_name=>'Reload Page'
,p_static_id=>'reload-page'
,p_event_sequence=>140
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(214181845181246938946)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(118537446277061394261)
,p_event_id=>wwv_flow_imp.id(118537445711041394260)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'location.reload();')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(118537444461022394259)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Approve'
,p_static_id=>'approve'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'BEGIN',
'    UPDATE XTD_PRTDV_DEPT_KPI',
'    SET ',
'        -- APPROVED_RISK_REGISTER = :APP_USER,',
'        STATUS = (SELECT STATUS FROM XTD_PRTDV_STATUS WHERE ID = 6)',
'        -- APPROVED_DATE = SYSDATE',
'    WHERE ID = :P56_RISK_ID;',
'    COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(118537346793999394133)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>104803030239163410090
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13764713130382422737)
,p_process_sequence=>60
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Approve_2'
,p_static_id=>'approve-2'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- DECLARE',
'-- BEGIN',
'--     UPDATE XTD_PRTDV_DEPT_KPI',
'--     SET ',
'--         -- APPROVED_RISK_REGISTER = :APP_USER,',
'--         STATUS = (SELECT STATUS FROM XTD_PRTDV_STATUS WHERE ID = 6)',
'--         -- APPROVED_DATE = SYSDATE',
'--     WHERE ID = :P56_RISK_ID;',
'--     COMMIT;',
'-- END;',
'',
'DECLARE',
'  v_risk_id      VARCHAR2(50);',
'  v_risk_issue   VARCHAR2(255);',
'  v_approver     VARCHAR(2000) := :APP_USER;',
'  v_date_submit  VARCHAR2(50);',
'  v_placeholders VARCHAR2(4000);',
'  ',
'BEGIN',
'  UPDATE XTD_PRTDV_DEPT_KPI',
'  SET ',
'    STATUS = (SELECT STATUS FROM XTD_PRTDV_STATUS WHERE ID = 6)',
'  WHERE ID = :P56_RISK_ID;',
'',
'  COMMIT;',
'',
'  SELECT RISK_ID, INHERENT_LOSS_EVENT',
'    INTO v_risk_id, v_risk_issue',
'    FROM XTD_PRTDV_DEPT_KPI',
'   WHERE ID = :P56_RISK_ID;',
'  ',
'  v_date_submit := TO_CHAR(',
'                     CAST(CURRENT_TIMESTAMP AT TIME ZONE ''Asia/Jakarta'' AS DATE),',
'                     ''DD-MON-YYYY HH24:MI:SS''',
'                   );',
'',
'  v_placeholders := ''{',
'    "RISK_ID": "'' || v_risk_id || ''",',
'    "RISK_ISSUE": "'' || v_risk_issue || ''",',
'    "DATE_SUBMIT": "'' || v_date_submit || ''",',
'    "APPROVER": "'' || v_approver || ''"',
'  }'';',
'',
'  apex_mail.send(',
'    p_template_static_id => ''APPROVED'',',
'    p_placeholders       => v_placeholders,',
'    p_to                 => ''risk.management@limamail.net'',',
'    p_bcc                 => ''manuel.nicholas@limamail.net'',',
'    p_from               => ''notifications.meta@nusamail.net''',
'  );',
'  COMMIT;',
'',
'  APEX_MAIL.PUSH_QUEUE;',
'  ',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(118537346793999394133)
,p_internal_uid=>39169267654789268
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(118537444057188394259)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Claim'
,p_static_id=>'claim'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'BEGIN',
'    UPDATE XTD_PRTDV_DEPT_KPI',
'    SET ',
'        -- APPROVED_RISK_REGISTER = :APP_USER,',
'        STATUS = (SELECT STATUS FROM XTD_PRTDV_STATUS WHERE ID = 4)',
'        -- APPROVED_DATE = SYSDATE',
'    WHERE ID = :P56_RISK_ID;',
'    COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(118537347191001394133)
,p_internal_uid=>104803029835329410090
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(118537445242812394260)
,p_process_sequence=>80
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Insert into PRTDV_DEPT_KPI_REVIEW_1_1_1_1'
,p_static_id=>'insert-into-prtdv-dept-kpi-review'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    ',
'    BEGIN',
'        MERGE INTO XTD_PRTDV_DEPT_KPI_REVIEW q',
'        USING (',
'            SELECT ',
'                p.ID,',
'                p.risk_id,',
'                p.company,',
'                p.directorate,',
'                p.division,',
'                p.risk_owner,',
'                p.period,',
'                p.kpi,',
'                p.kpi_activity,',
'                p.inherent_risk,',
'                p.inherent_loss_event,',
'                p.inherent_cause,',
'                p.inherent_consequences,',
'                p.inherent_opportunity,',
'                p.risk_category,',
'                p.inherent_impact,',
'                p.inherent_likelihood,',
'                p.inherent_overall,',
'                p.inherent_impact_reason,',
'                p.inherent_likelihood_reason,',
'                p.inherent_existing_control,',
'                p.residual_impact,',
'                p.residual_likelihood,',
'                p.residual_overall,',
'                p.risk_accepted,',
'                p.residual_impact_reason,',
'                p.residual_likelihood_reason,',
'                p.residual_treatment_plan,',
'                p.residual_due_date,',
'                p.residual_treatment_pic,',
'                p.expected_risk_impact,',
'                p.expected_risk_likelihood,',
'                p.expected_risk_overall,',
'                p.company_id,',
'                p.directorate_id,',
'                p.division_id,',
'                p.department_id',
'            FROM xtd_prtdv_dept_kpi p',
'            WHERE p.ID = :P56_RISK_ID',
'        ) p',
'        ON (q.ID = p.ID)',
'        WHEN MATCHED THEN',
'            UPDATE SET',
'                q.risk_id = p.risk_id,',
'                q.company = p.company,',
'                q.directorate = p.directorate,',
'                q.division = p.division,',
'                q.risk_owner = p.risk_owner,',
'                q.period = p.period,',
'                q.kpi = p.kpi,',
'                q.kpi_activity = p.kpi_activity,',
'                q.inherent_risk = p.inherent_risk,',
'                q.inherent_loss_event = p.inherent_loss_event,',
'                q.inherent_cause = p.inherent_cause,',
'                q.inherent_consequences = p.inherent_consequences,',
'                q.inherent_opportunity = p.inherent_opportunity,',
'                q.risk_category = p.risk_category,',
'                q.inherent_impact = p.inherent_impact,',
'                q.inherent_likelihood = p.inherent_likelihood,',
'                q.inherent_overall = p.inherent_overall,',
'                q.inherent_impact_reason = p.inherent_impact_reason,',
'                q.inherent_likelihood_reason = p.inherent_likelihood_reason,',
'                q.inherent_existing_control = p.inherent_existing_control,',
'                q.residual_impact = p.residual_impact,',
'                q.residual_likelihood = p.residual_likelihood,',
'                q.residual_overall = p.residual_overall,',
'                q.risk_accepted = p.risk_accepted,',
'                q.residual_impact_reason = p.residual_impact_reason,',
'                q.residual_likelihood_reason = p.residual_likelihood_reason,',
'                q.residual_treatment_plan = p.residual_treatment_plan,',
'                q.residual_due_date = p.residual_due_date,',
'                q.residual_treatment_pic = p.residual_treatment_pic,',
'                q.expected_risk_impact = p.expected_risk_impact,',
'                q.expected_risk_likelihood = p.expected_risk_likelihood,',
'                q.expected_risk_overall = p.expected_risk_overall,',
'                q.company_id = p.company_id,',
'                q.directorate_id = p.directorate_id,',
'                q.division_id = p.division_id,',
'                q.department_id = p.department_id',
'        WHEN NOT MATCHED THEN',
'            INSERT (',
'                q.ID,',
'                q.risk_id, ',
'                q.company, ',
'                q.directorate, ',
'                q.division, ',
'                q.risk_owner, ',
'                q.period, ',
'                q.kpi, ',
'                q.kpi_activity, ',
'                q.inherent_risk, ',
'                q.inherent_loss_event, ',
'                q.inherent_cause, ',
'                q.inherent_consequences, ',
'                q.inherent_opportunity, ',
'                q.risk_category, ',
'                q.inherent_impact, ',
'                q.inherent_likelihood, ',
'                q.inherent_overall, ',
'                q.inherent_impact_reason, ',
'                q.inherent_likelihood_reason, ',
'                q.inherent_existing_control, ',
'                q.residual_impact, ',
'                q.residual_likelihood, ',
'                q.residual_overall,',
'                q.risk_accepted,',
'                q.residual_impact_reason,',
'                q.residual_likelihood_reason,',
'                q.residual_treatment_plan,',
'                q.residual_due_date,',
'                q.residual_treatment_pic,',
'                q.expected_risk_impact,',
'                q.expected_risk_likelihood,',
'                q.expected_risk_overall,',
'                q.company_id, ',
'                q.directorate_id, ',
'                q.division_id, ',
'                q.department_id',
'            ) VALUES (',
'                p.ID,',
'                p.risk_id,',
'                p.company,',
'                p.directorate,',
'                p.division,',
'                p.risk_owner,',
'                p.period,',
'                p.kpi,',
'                p.kpi_activity,',
'                p.inherent_risk,',
'                p.inherent_loss_event,',
'                p.inherent_cause,',
'                p.inherent_consequences,',
'                p.inherent_opportunity,',
'                p.risk_category,',
'                p.inherent_impact,',
'                p.inherent_likelihood,',
'                p.inherent_overall,',
'                p.inherent_impact_reason,',
'                p.inherent_likelihood_reason,',
'                p.inherent_existing_control,',
'                p.residual_impact,',
'                p.residual_likelihood,',
'                p.residual_overall,',
'                p.risk_accepted,',
'                p.residual_impact_reason,',
'                p.residual_likelihood_reason,',
'                p.residual_treatment_plan,',
'                p.residual_due_date,',
'                p.residual_treatment_pic,',
'                p.expected_risk_impact,',
'                p.expected_risk_likelihood,',
'                p.expected_risk_overall,',
'                p.company_id,',
'                p.directorate_id,',
'                p.division_id,',
'                p.department_id',
'            );',
'            ',
'        COMMIT;',
'    END;',
'    ',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(118537347191001394133)
,p_internal_uid=>104803031020953410091
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(118537444822597394259)
,p_process_sequence=>70
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Need Revision'
,p_static_id=>'need-revision'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'BEGIN',
'    UPDATE XTD_PRTDV_DEPT_KPI',
'    SET ',
'        -- APPROVED_RISK_REGISTER = :APP_USER,',
'        STATUS = (SELECT STATUS FROM XTD_PRTDV_STATUS WHERE ID = 7)',
'        -- APPROVED_DATE = SYSDATE',
'    WHERE ID = :P56_RISK_ID;',
'    COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(118537350397658394135)
,p_internal_uid=>104803030600738410090
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13813069303351166239)
,p_process_sequence=>100
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set P56_PERIOD'
,p_static_id=>'set-p56-period'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PERIOD',
'INTO :P56_PERIOD',
'FROM ',
'    XTD_PRTDV_DEPT_KPI',
'WHERE',
'    ID = :P56_RISK_ID;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>87525440623532770
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13813068992345164961)
,p_process_sequence=>90
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set P56_RISK_ID'
,p_static_id=>'set-p56-risk-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ID',
'INTO :P56_RISK_ID',
'FROM XTD_PRTDV_DEPT_KPI',
'WHERE ID = :P56_RISK_ID;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>87525129617531492
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13813069648914167229)
,p_process_sequence=>110
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set P56_RISK_OWNER'
,p_static_id=>'set-p56-risk-owner'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT RISK_OWNER',
'INTO :P56_RISK_OWNER',
'FROM ',
'    XTD_PRTDV_DEPT_KPI',
'WHERE',
'    ID = :P56_RISK_ID;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>87525786186533760
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(118537443144220394258)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Submit for Approval'
,p_static_id=>'submit-for-approval'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'BEGIN',
'    UPDATE XTD_PRTDV_DEPT_KPI',
'    SET ',
'        -- APPROVED_RISK_REGISTER = :APP_USER,',
'        STATUS = (SELECT STATUS FROM XTD_PRTDV_STATUS WHERE ID = 5)',
'        -- APPROVED_DATE = SYSDATE',
'    WHERE ID = :P56_RISK_ID;',
'    COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(118537345577759394132)
,p_internal_uid=>104803028922361410089
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(118537443609309394259)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Submit for Review'
,p_static_id=>'submit-for-review'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'BEGIN',
'    UPDATE XTD_PRTDV_DEPT_KPI',
'    SET ',
'        -- APPROVED_RISK_REGISTER = :APP_USER,',
'        STATUS = (SELECT STATUS FROM XTD_PRTDV_STATUS WHERE ID = 3)',
'        -- APPROVED_DATE = SYSDATE',
'    WHERE ID = :P56_RISK_ID;',
'    COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(118537349939072394135)
,p_internal_uid=>104803029387450410090
);
wwv_flow_imp.component_end;
end;
/
