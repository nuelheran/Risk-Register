prompt --application/shared_components/security/app_access_control/supervisor
begin
--   Manifest
--     ACL ROLE: Supervisor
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
 p_id=>wwv_flow_imp.id(109371549664723571201)
,p_static_id=>'SUPERVISOR'
,p_name=>'Supervisor'
,p_description=>'Role assigned to application Supervisor.'
,p_version_scn=>'41139700326768'
);
wwv_flow_imp.component_end;
end;
/
