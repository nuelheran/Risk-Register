prompt --application/shared_components/security/app_access_control/trade_marketing
begin
--   Manifest
--     ACL ROLE: Trade Marketing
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
 p_id=>wwv_flow_imp.id(109361582059968597720)
,p_static_id=>'EMP_TRADE_MARKETING'
,p_name=>'Trade Marketing'
,p_description=>'Role assigned to application Trade Marketing Department, Marketing Communication Division, Marketing Directorate, DNN Company Employees.'
,p_version_scn=>'41046573855019'
);
wwv_flow_imp.component_end;
end;
/
