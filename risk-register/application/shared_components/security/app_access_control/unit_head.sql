prompt --application/shared_components/security/app_access_control/unit_head
begin
--   Manifest
--     ACL ROLE: Unit Head
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.03.30'
,p_release=>'26.1.1'
,p_default_workspace_id=>13144316281138660209
,p_default_application_id=>217526
,p_default_id_offset=>13725543862727633469
,p_default_owner=>'WKSP_MANUELPORTOFOLIO'
);
wwv_flow_imp_shared.create_acl_role(
 p_id=>wwv_flow_imp.id(109371549964745590425)
,p_static_id=>'UNIT_HEAD'
,p_name=>'Unit Head'
,p_description=>'Role assigned to application Division Head (Unit Head).'
,p_version_scn=>'41139701587610'
);
wwv_flow_imp.component_end;
end;
/
