prompt --application/shared_components/navigation/lists/company_list
begin
--   Manifest
--     LIST: Company List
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
 p_id=>wwv_flow_imp.id(123250926600162555801)
,p_name=>'Company List'
,p_static_id=>'company-list'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(123963282057490533956)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'PT DNN'
,p_static_id=>'pt-dnn'
,p_list_item_link_target=>'f?p=&APP_ID.:67:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-building-o'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(123250926813866555801)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'PT Nojorono Tobacco International'
,p_static_id=>'pt-nojorono-tobacco-international'
,p_list_item_link_target=>'f?p=&APP_ID.:66:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-building-o'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp.component_end;
end;
/
