prompt --application/shared_components/security/app_access_control/emp_sales_information_system
begin
--   Manifest
--     ACL ROLE: Emp. Sales Information System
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
 p_id=>wwv_flow_imp.id(109361627887198960686)
,p_static_id=>'EMP_SALES_INFORMATION_SYSTEM'
,p_name=>'Emp. Sales Information System'
,p_description=>'Role assigned to application Sales Information System Department, Sales Strategic Division, Sales & Distribution Directorate, NNA Company Employees.'
,p_version_scn=>'41048380233177'
);
wwv_flow_imp.component_end;
end;
/
