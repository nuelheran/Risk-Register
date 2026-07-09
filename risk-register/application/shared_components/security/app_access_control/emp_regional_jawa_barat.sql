prompt --application/shared_components/security/app_access_control/emp_regional_jawa_barat
begin
--   Manifest
--     ACL ROLE: Emp. Regional Jawa Barat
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
 p_id=>wwv_flow_imp.id(109361627417713945686)
,p_static_id=>'EMP_REGIONAL_JAWA_BARAT'
,p_name=>'Emp. Regional Jawa Barat'
,p_description=>'Role assigned to application Regional Jawa Barat Department, Sales Division, Sales & Distribution Directorate, NNA Company Employees.'
,p_version_scn=>'41048375152363'
);
wwv_flow_imp.component_end;
end;
/
