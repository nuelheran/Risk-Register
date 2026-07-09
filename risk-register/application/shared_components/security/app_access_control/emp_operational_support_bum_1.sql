prompt --application/shared_components/security/app_access_control/emp_operational_support_bum_1
begin
--   Manifest
--     ACL ROLE: Emp. Operational Support BUM 1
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
 p_id=>wwv_flow_imp.id(109361626057743847329)
,p_static_id=>'EMP_OPERATIONAL_SUPPORT_BUM_1'
,p_name=>'Emp. Operational Support BUM 1'
,p_description=>'Role assigned to application Operational Support Department, Business Unit Manufacturing 1 Division, Operations Directorate, NTI Company Employees.'
,p_version_scn=>'41048339089162'
);
wwv_flow_imp.component_end;
end;
/
