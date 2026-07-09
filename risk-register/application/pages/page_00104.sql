prompt --application/pages/page_00104
begin
--   Manifest
--     PAGE: 00104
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
 p_id=>104
,p_name=>'Demo Users'
,p_alias=>'DEMO-USERS'
,p_page_mode=>'MODAL'
,p_step_title=>'Demo Users'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(109357767591938419737)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_resizable=>'Y'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'11'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(14212148879013071004)
,p_plug_name=>'List Demo Users'
,p_static_id=>'list-demo-users'
,p_title=>'List Demo Users'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>50
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<b>1. Admin Risk Management''s Account: </b><br> ',
'username: admin@email.com <br>',
'password: lUaTdNaz <br>',
'<br>',
'<b>2. Department''s User Account: </b><br>',
'username: risk.champion@email.com <br>',
'password: UhPnZLRs<br>',
'<br>',
'<b>3. Department''s Supervisor User Account: </b><br>',
'username: supervisor@email.com <br>',
'password: YbvZfRWU <br>',
'<br>',
'<b>4. Department''s Unit Head User Account: </b><br>',
'username: unit.head@email.com <br>',
'password: meQjDaCf'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp.component_end;
end;
/
