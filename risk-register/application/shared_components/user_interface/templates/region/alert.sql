prompt --application/shared_components/user_interface/templates/region/alert
begin
--   Manifest
--     REGION TEMPLATE: alert
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.03.30'
,p_release=>'26.1.1'
,p_default_workspace_id=>13144316281138660209
,p_default_application_id=>217526
,p_default_id_offset=>13725543862727633469
,p_default_owner=>'WKSP_MANUELPORTOFOLIO'
);
wwv_flow_imp_shared.create_plug_template(
 p_id=>wwv_flow_imp.id(109357777768585419743)
,p_layout=>'TABLE'
,p_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Alert #REGION_CSS_CLASSES#" id="#REGION_STATIC_ID#" #REGION_LANDMARK_ATTRIBUTES# #REGION_ATTRIBUTES#>',
'  <div class="t-Alert-wrap">',
'    <div class="t-Alert-icon">',
'      <span class="t-Icon #ICON_CSS_CLASSES#" aria-hidden="true"></span>',
'    </div>',
'    <div class="t-Alert-content">',
'      <div class="t-Alert-header">',
'        <h2 class="t-Alert-title" id="#REGION_STATIC_ID#_heading" data-apex-heading>#TITLE#</h2>',
'      </div>',
'      <div class="t-Alert-body">#BODY##SUB_REGIONS#</div>',
'    </div>',
'    <div class="t-Alert-buttons">#PREVIOUS##CLOSE##CREATE##NEXT#</div>',
'  </div>',
'</div>'))
,p_page_plug_template_name=>'Alert'
,p_static_id=>'alert'
,p_internal_name=>'ALERT'
,p_theme_id=>42
,p_theme_class_id=>21
,p_preset_template_options=>'t-Alert--horizontal:t-Alert--defaultIcons:t-Alert--warning'
,p_default_label_alignment=>'RIGHT'
,p_default_field_alignment=>'LEFT'
,p_default_landmark_type=>'region'
,p_reference_id=>wwv_imp_util.get_subscription_id(2039236646100190748,2540,'alert',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357779822955419745)
,p_theme_id=>42
,p_name=>'COLOREDBACKGROUND'
,p_static_id=>'coloredbackground'
,p_display_name=>'Highlight Background'
,p_display_sequence=>1
,p_region_template_id=>wwv_flow_imp.id(109357777768585419743)
,p_css_classes=>'t-Alert--colorBG'
,p_template_types=>'REGION'
,p_help_text=>'Set alert background color to that of the alert type (warning, success, etc.)'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357781612854419746)
,p_theme_id=>42
,p_name=>'HORIZONTAL'
,p_static_id=>'horizontal'
,p_display_name=>'Horizontal'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(109357777768585419743)
,p_css_classes=>'t-Alert--horizontal'
,p_group_id=>wwv_flow_imp.id(109357781477327419746)
,p_template_types=>'REGION'
,p_help_text=>'Show horizontal alert with buttons to the right.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357782882432419746)
,p_theme_id=>42
,p_name=>'WIZARD'
,p_static_id=>'wizard'
,p_display_name=>'Wizard'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(109357777768585419743)
,p_css_classes=>'t-Alert--wizard'
,p_group_id=>wwv_flow_imp.id(109357781477327419746)
,p_template_types=>'REGION'
,p_help_text=>'Show the alert in a wizard style region.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357781200094419745)
,p_theme_id=>42
,p_name=>'HIDE_ICONS'
,p_static_id=>'hide-icons'
,p_display_name=>'Hide Icons'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(109357777768585419743)
,p_css_classes=>'t-Alert--noIcon'
,p_group_id=>wwv_flow_imp.id(109357781034213419745)
,p_template_types=>'REGION'
,p_help_text=>'Hides alert icons'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357782011506419746)
,p_theme_id=>42
,p_name=>'SHOW_CUSTOM_ICONS'
,p_static_id=>'show-custom-icons'
,p_display_name=>'Show Custom Icons'
,p_display_sequence=>30
,p_region_template_id=>wwv_flow_imp.id(109357777768585419743)
,p_css_classes=>'t-Alert--customIcons'
,p_group_id=>wwv_flow_imp.id(109357781034213419745)
,p_template_types=>'REGION'
,p_help_text=>'Set custom icons by modifying the Alert Region''s Icon CSS Classes property.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357782473648419746)
,p_theme_id=>42
,p_name=>'USEDEFAULTICONS'
,p_static_id=>'usedefaulticons'
,p_display_name=>'Show Default Icons'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(109357777768585419743)
,p_css_classes=>'t-Alert--defaultIcons'
,p_group_id=>wwv_flow_imp.id(109357781034213419745)
,p_template_types=>'REGION'
,p_help_text=>'Uses default icons for alert types.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357780667133419745)
,p_theme_id=>42
,p_name=>'HIDDENHEADER'
,p_static_id=>'hiddenheader'
,p_display_name=>'Hidden but Accessible'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(109357777768585419743)
,p_css_classes=>'t-Alert--accessibleHeading'
,p_group_id=>wwv_flow_imp.id(109357780411419419745)
,p_template_types=>'REGION'
,p_help_text=>'Visually hides the alert title, but assistive technologies can still read it.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357780830240419745)
,p_theme_id=>42
,p_name=>'HIDDENHEADERNOAT'
,p_static_id=>'hiddenheadernoat'
,p_display_name=>'Hidden'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(109357777768585419743)
,p_css_classes=>'t-Alert--removeHeading js-removeLandmark'
,p_group_id=>wwv_flow_imp.id(109357780411419419745)
,p_template_types=>'REGION'
,p_help_text=>'Hides the Alert Title from being displayed.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357780247233419745)
,p_theme_id=>42
,p_name=>'DANGER'
,p_static_id=>'danger'
,p_display_name=>'Danger'
,p_display_sequence=>20
,p_region_template_id=>wwv_flow_imp.id(109357777768585419743)
,p_css_classes=>'t-Alert--danger'
,p_group_id=>wwv_flow_imp.id(109357780084117419745)
,p_template_types=>'REGION'
,p_help_text=>'Show an error or danger alert.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357781820948419746)
,p_theme_id=>42
,p_name=>'INFORMATION'
,p_static_id=>'information'
,p_display_name=>'Information'
,p_display_sequence=>30
,p_region_template_id=>wwv_flow_imp.id(109357777768585419743)
,p_css_classes=>'t-Alert--info'
,p_group_id=>wwv_flow_imp.id(109357780084117419745)
,p_template_types=>'REGION'
,p_help_text=>'Show informational alert.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357782228898419746)
,p_theme_id=>42
,p_name=>'SUCCESS'
,p_static_id=>'success'
,p_display_name=>'Success'
,p_display_sequence=>40
,p_region_template_id=>wwv_flow_imp.id(109357777768585419743)
,p_css_classes=>'t-Alert--success'
,p_group_id=>wwv_flow_imp.id(109357780084117419745)
,p_template_types=>'REGION'
,p_help_text=>'Show success alert.'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357782607516419746)
,p_theme_id=>42
,p_name=>'WARNING'
,p_static_id=>'warning'
,p_display_name=>'Warning'
,p_display_sequence=>10
,p_region_template_id=>wwv_flow_imp.id(109357777768585419743)
,p_css_classes=>'t-Alert--warning'
,p_group_id=>wwv_flow_imp.id(109357780084117419745)
,p_template_types=>'REGION'
,p_help_text=>'Show a warning alert.'
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(109357778344560419744)
,p_plug_template_id=>wwv_flow_imp.id(109357777768585419743)
,p_name=>'Close'
,p_placeholder=>'CLOSE'
,p_apexlang_name=>'close'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(109357778676099419744)
,p_plug_template_id=>wwv_flow_imp.id(109357777768585419743)
,p_name=>'Create'
,p_placeholder=>'CREATE'
,p_apexlang_name=>'create'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(109357778923495419744)
,p_plug_template_id=>wwv_flow_imp.id(109357777768585419743)
,p_name=>'Next'
,p_placeholder=>'NEXT'
,p_apexlang_name=>'next'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(109357779233544419744)
,p_plug_template_id=>wwv_flow_imp.id(109357777768585419743)
,p_name=>'Previous'
,p_placeholder=>'PREVIOUS'
,p_apexlang_name=>'previous'
,p_has_grid_support=>false
,p_has_region_support=>false
,p_has_item_support=>false
,p_has_button_support=>true
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(109357777999388419744)
,p_plug_template_id=>wwv_flow_imp.id(109357777768585419743)
,p_name=>'Region Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'regionBody'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_plug_tmpl_display_point(
 p_id=>wwv_flow_imp.id(109357779509509419744)
,p_plug_template_id=>wwv_flow_imp.id(109357777768585419743)
,p_name=>'Sub Regions'
,p_placeholder=>'SUB_REGIONS'
,p_apexlang_name=>'subRegions'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp.component_end;
end;
/
