prompt --application/shared_components/security/app_access_control/emp_health_safety_security_environment
begin
--   Manifest
--     ACL ROLE: Emp. Health, Safety, Security & Environment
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
 p_id=>wwv_flow_imp.id(109361625433691791645)
,p_static_id=>'EMP_HEALTH_SAFETY_SECURITY_ENVIRONMENT'
,p_name=>'Emp. Health, Safety, Security & Environment'
,p_description=>'Role assigned to application Health, Safety, Security & Environment Department, Corporate Affairs Directorate, DNN Company Employees.'
,p_version_scn=>'41048322774738'
);
wwv_flow_imp.component_end;
end;
/
