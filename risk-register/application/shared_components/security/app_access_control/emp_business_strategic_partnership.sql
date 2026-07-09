prompt --application/shared_components/security/app_access_control/emp_business_strategic_partnership
begin
--   Manifest
--     ACL ROLE: Emp. Business Strategic Partnership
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
 p_id=>wwv_flow_imp.id(109361628582306985667)
,p_static_id=>'EMP_BUSINESS_STRATEGIC_PARTNERSHIP'
,p_name=>'Emp. Business Strategic Partnership'
,p_description=>'Role assigned to application Business Strategic Partnership Department, Supply Chain Strategic Partnership Division, Sales & Distribution Directorate, NNA Company Employees.'
,p_version_scn=>'41048382309713'
);
wwv_flow_imp.component_end;
end;
/
