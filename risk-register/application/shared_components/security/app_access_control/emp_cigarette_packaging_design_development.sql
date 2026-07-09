prompt --application/shared_components/security/app_access_control/emp_cigarette_packaging_design_development
begin
--   Manifest
--     ACL ROLE: Emp. Cigarette & Packaging Design Development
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
 p_id=>wwv_flow_imp.id(109361624503440728012)
,p_static_id=>'EMP_CIGARETTE_PACKAGING_DESIGN_DEVELOPMENT'
,p_name=>'Emp. Cigarette & Packaging Design Development'
,p_description=>'Role assigned to application Cigarette & Packaging Design Development Department, Product Development Division, Research & Product Development Directorate, DNN Company Employees.'
,p_version_scn=>'41048314146156'
);
wwv_flow_imp.component_end;
end;
/
