prompt --application/shared_components/user_interface/themes
begin
--   Manifest
--     THEME: 42
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.03.30'
,p_release=>'26.1.1'
,p_default_workspace_id=>13144316281138660209
,p_default_application_id=>217526
,p_default_id_offset=>13725543862727633469
,p_default_owner=>'WKSP_MANUELPORTOFOLIO'
);
wwv_flow_imp_shared.create_theme(
 p_id=>wwv_flow_imp.id(109358012691661419957)
,p_theme_id=>42
,p_static_id=>'universal-theme'
,p_theme_name=>'Universal Theme'
,p_theme_internal_name=>'UNIVERSAL_THEME'
,p_version_identifier=>'23.2'
,p_navigation_type=>'L'
,p_nav_bar_type=>'LIST'
,p_is_locked=>false
,p_current_theme_style_id=>wwv_flow_imp.id(13775578590757791929)
,p_default_page_template=>wwv_flow_imp.id(119609025999713557955)
,p_default_dialog_template=>wwv_flow_imp.id(109357767591938419737)
,p_error_template=>wwv_flow_imp.id(109357757685348419731)
,p_printer_friendly_template=>wwv_flow_imp.id(109357772812886419740)
,p_login_template=>wwv_flow_imp.id(109357757685348419731)
,p_default_button_template=>wwv_flow_imp.id(109357922759053419829)
,p_default_region_template=>wwv_flow_imp.id(109357849561490419783)
,p_default_chart_template=>wwv_flow_imp.id(109357849561490419783)
,p_default_form_template=>wwv_flow_imp.id(109357849561490419783)
,p_default_reportr_template=>wwv_flow_imp.id(109357849561490419783)
,p_default_wizard_template=>wwv_flow_imp.id(109357849561490419783)
,p_default_menur_template=>wwv_flow_imp.id(109357861984244419791)
,p_default_listr_template=>wwv_flow_imp.id(109357849561490419783)
,p_default_irr_template=>wwv_flow_imp.id(109357839698895419778)
,p_default_report_template=>wwv_flow_imp.id(109357887728545419807)
,p_default_label_template=>wwv_flow_imp.id(109357920213444419827)
,p_default_menu_template=>wwv_flow_imp.id(109357924295601419830)
,p_default_list_template=>wwv_flow_imp.id(109357904171508419816)
,p_default_top_nav_list_temp=>wwv_flow_imp.id(109357915926605419824)
,p_default_side_nav_list_temp=>wwv_flow_imp.id(109357910525680419820)
,p_default_nav_list_position=>'SIDE'
,p_default_dialogbtnr_template=>wwv_flow_imp.id(109357785782160419748)
,p_default_dialogr_template=>wwv_flow_imp.id(109357782921180419746)
,p_default_option_label=>wwv_flow_imp.id(109357920213444419827)
,p_default_required_label=>wwv_flow_imp.id(109357921489794419828)
,p_default_navbar_list_template=>wwv_flow_imp.id(109357910095612419820)
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_theme_file_prefix(42),'#APEX_FILES#themes/theme_42/23.2/')
,p_files_version=>73
,p_icon_library=>'FONTAPEX'
,p_javascript_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#APEX_FILES#libraries/apex/#MIN_DIRECTORY#widget.stickyWidget#MIN#.js?v=#APEX_VERSION#',
'#THEME_FILES#js/theme42#MIN#.js?v=#APEX_VERSION#'))
,p_css_file_urls=>'#THEME_FILES#css/Core#MIN#.css?v=#APEX_VERSION#'
,p_reference_id=>wwv_imp_util.get_subscription_id(4070917134413059350,2000,'universal-theme',8842)
,p_version_scn=>'SH256:Y_E9dCF_tD1805Avu_uWlEJoFH_GAIdhcrp4JGS4Dyk'
);
wwv_flow_imp.component_end;
end;
/
