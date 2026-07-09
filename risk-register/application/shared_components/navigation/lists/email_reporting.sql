prompt --application/shared_components/navigation/lists/email_reporting
begin
--   Manifest
--     LIST: Email Reporting
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.03.30'
,p_release=>'26.1.1'
,p_default_workspace_id=>13144316281138660209
,p_default_application_id=>217526
,p_default_id_offset=>13725543862727633469
,p_default_owner=>'WKSP_MANUELPORTOFOLIO'
);
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(13740968626902348317)
,p_name=>'Email Reporting'
,p_static_id=>'email-reporting'
,p_required_patch=>wwv_flow_imp.id(13740951077737348301)
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(13740969016961348317)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Email Reporting'
,p_static_id=>'email-reporting'
,p_list_item_link_target=>'f?p=&APP_ID.:20020:&APP_SESSION.::&DEBUG.:20020::'
,p_list_item_icon=>'fa-area-chart'
,p_list_text_01=>'Report of all email queued to be sent and those already sent'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp.component_end;
end;
/
