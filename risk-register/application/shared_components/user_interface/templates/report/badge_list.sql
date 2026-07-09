prompt --application/shared_components/user_interface/templates/report/badge_list
begin
--   Manifest
--     ROW TEMPLATE: badge-list
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.03.30'
,p_release=>'26.1.1'
,p_default_workspace_id=>13144316281138660209
,p_default_application_id=>217526
,p_default_id_offset=>13725543862727633469
,p_default_owner=>'WKSP_MANUELPORTOFOLIO'
);
wwv_flow_imp_shared.create_row_template(
 p_id=>wwv_flow_imp.id(109357869734170419795)
,p_row_template_name=>'Badge List'
,p_static_id=>'badge-list'
,p_internal_name=>'BADGE_LIST'
,p_row_template1=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-BadgeList-item">',
'  <span class="t-BadgeList-wrap u-color">',
'    <span class="t-BadgeList-label">#COLUMN_HEADER#</span>',
'    <span class="t-BadgeList-value">#COLUMN_VALUE#</span>',
'  </span>',
'</li>'))
,p_row_template_before_rows=>'<ul class="t-BadgeList #COMPONENT_CSS_CLASSES#" data-region-id="#REGION_STATIC_ID#">'
,p_row_template_after_rows=>wwv_flow_string.join(wwv_flow_t_varchar2(
'</ul>',
'<table class="t-Report-pagination" role="presentation">#PAGINATION#</table>'))
,p_row_template_type=>'GENERIC_COLUMNS'
,p_pagination_template=>'<span class="t-Report-paginationText">#TEXT#</span>'
,p_next_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--next">',
'  #PAGINATION_NEXT#<span class="a-Icon icon-right-arrow" aria-hidden="true"></span>',
'</a>'))
,p_previous_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--prev">',
'  <span class="a-Icon icon-left-arrow" aria-hidden="true"></span>#PAGINATION_PREVIOUS#',
'</a>'))
,p_next_set_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--next">',
'  #PAGINATION_NEXT_SET#<span class="a-Icon icon-right-arrow" aria-hidden="true"></span>',
'</a>'))
,p_previous_set_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<a href="#LINK#" class="t-Button t-Button--small t-Button--noUI t-Report-paginationLink t-Report-paginationLink--prev">',
'  <span class="a-Icon icon-left-arrow" aria-hidden="true"></span>#PAGINATION_PREVIOUS_SET#',
'</a>'))
,p_theme_id=>42
,p_theme_class_id=>6
,p_preset_template_options=>'t-BadgeList--large:t-BadgeList--fixed:t-BadgeList--circular'
,p_reference_id=>wwv_imp_util.get_subscription_id(2103197159775914759,2580,'badge-list',8842,null,'universal-theme')
,p_translate_this_template=>'N'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357872194267419797)
,p_theme_id=>42
,p_name=>'APPLY_THEME_COLORS'
,p_static_id=>'apply-theme-colors'
,p_display_name=>'Apply Theme Colors'
,p_display_sequence=>10
,p_report_template_id=>wwv_flow_imp.id(109357869734170419795)
,p_css_classes=>'u-colors'
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357870256914419796)
,p_theme_id=>42
,p_name=>'128PX'
,p_static_id=>'128px'
,p_display_name=>'128px'
,p_display_sequence=>50
,p_report_template_id=>wwv_flow_imp.id(109357869734170419795)
,p_css_classes=>'t-BadgeList--xxlarge'
,p_group_id=>wwv_flow_imp.id(109357870046390419795)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357870817394419796)
,p_theme_id=>42
,p_name=>'32PX'
,p_static_id=>'32px'
,p_display_name=>'32px'
,p_display_sequence=>10
,p_report_template_id=>wwv_flow_imp.id(109357869734170419795)
,p_css_classes=>'t-BadgeList--small'
,p_group_id=>wwv_flow_imp.id(109357870046390419795)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357871224837419796)
,p_theme_id=>42
,p_name=>'48PX'
,p_static_id=>'48px'
,p_display_name=>'48px'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(109357869734170419795)
,p_css_classes=>'t-BadgeList--medium'
,p_group_id=>wwv_flow_imp.id(109357870046390419795)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357871805831419797)
,p_theme_id=>42
,p_name=>'64PX'
,p_static_id=>'64px'
,p_display_name=>'64px'
,p_display_sequence=>30
,p_report_template_id=>wwv_flow_imp.id(109357869734170419795)
,p_css_classes=>'t-BadgeList--large'
,p_group_id=>wwv_flow_imp.id(109357870046390419795)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357872033518419797)
,p_theme_id=>42
,p_name=>'96PX'
,p_static_id=>'96px'
,p_display_name=>'96px'
,p_display_sequence=>40
,p_report_template_id=>wwv_flow_imp.id(109357869734170419795)
,p_css_classes=>'t-BadgeList--xlarge'
,p_group_id=>wwv_flow_imp.id(109357870046390419795)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357870589764419796)
,p_theme_id=>42
,p_name=>'2COLUMNGRID'
,p_static_id=>'2columngrid'
,p_display_name=>'2 Column Grid'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(109357869734170419795)
,p_css_classes=>'t-BadgeList--cols'
,p_group_id=>wwv_flow_imp.id(109357870411874419796)
,p_template_types=>'REPORT'
,p_help_text=>'Arrange badges in a two column grid'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357871074011419796)
,p_theme_id=>42
,p_name=>'3COLUMNGRID'
,p_static_id=>'3columngrid'
,p_display_name=>'3 Column Grid'
,p_display_sequence=>30
,p_report_template_id=>wwv_flow_imp.id(109357869734170419795)
,p_css_classes=>'t-BadgeList--cols t-BadgeList--3cols'
,p_group_id=>wwv_flow_imp.id(109357870411874419796)
,p_template_types=>'REPORT'
,p_help_text=>'Arrange badges in a 3 column grid'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357871423408419796)
,p_theme_id=>42
,p_name=>'4COLUMNGRID'
,p_static_id=>'4columngrid'
,p_display_name=>'4 Column Grid'
,p_display_sequence=>40
,p_report_template_id=>wwv_flow_imp.id(109357869734170419795)
,p_css_classes=>'t-BadgeList--cols t-BadgeList--4cols'
,p_group_id=>wwv_flow_imp.id(109357870411874419796)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357871678104419797)
,p_theme_id=>42
,p_name=>'5COLUMNGRID'
,p_static_id=>'5columngrid'
,p_display_name=>'5 Column Grid'
,p_display_sequence=>50
,p_report_template_id=>wwv_flow_imp.id(109357869734170419795)
,p_css_classes=>'t-BadgeList--cols t-BadgeList--5cols'
,p_group_id=>wwv_flow_imp.id(109357870411874419796)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357872791336419797)
,p_theme_id=>42
,p_name=>'FIXED'
,p_static_id=>'fixed'
,p_display_name=>'Span Horizontally'
,p_display_sequence=>60
,p_report_template_id=>wwv_flow_imp.id(109357869734170419795)
,p_css_classes=>'t-BadgeList--fixed'
,p_group_id=>wwv_flow_imp.id(109357870411874419796)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357873024191419797)
,p_theme_id=>42
,p_name=>'FLEXIBLEBOX'
,p_static_id=>'flexiblebox'
,p_display_name=>'Flexible Box'
,p_display_sequence=>80
,p_report_template_id=>wwv_flow_imp.id(109357869734170419795)
,p_css_classes=>'t-BadgeList--flex'
,p_group_id=>wwv_flow_imp.id(109357870411874419796)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357873247189419797)
,p_theme_id=>42
,p_name=>'FLOATITEMS'
,p_static_id=>'floatitems'
,p_display_name=>'Float Items'
,p_display_sequence=>70
,p_report_template_id=>wwv_flow_imp.id(109357869734170419795)
,p_css_classes=>'t-BadgeList--float'
,p_group_id=>wwv_flow_imp.id(109357870411874419796)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357873679298419798)
,p_theme_id=>42
,p_name=>'STACKED'
,p_static_id=>'stacked'
,p_display_name=>'Stacked'
,p_display_sequence=>10
,p_report_template_id=>wwv_flow_imp.id(109357869734170419795)
,p_css_classes=>'t-BadgeList--stacked'
,p_group_id=>wwv_flow_imp.id(109357870411874419796)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357872619856419797)
,p_theme_id=>42
,p_name=>'CIRCULAR'
,p_static_id=>'circular'
,p_display_name=>'Circular'
,p_display_sequence=>20
,p_report_template_id=>wwv_flow_imp.id(109357869734170419795)
,p_css_classes=>'t-BadgeList--circular'
,p_group_id=>wwv_flow_imp.id(109357872400450419797)
,p_template_types=>'REPORT'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(109357873467974419798)
,p_theme_id=>42
,p_name=>'GRID'
,p_static_id=>'grid'
,p_display_name=>'Grid'
,p_display_sequence=>30
,p_report_template_id=>wwv_flow_imp.id(109357869734170419795)
,p_css_classes=>'t-BadgeList--dash'
,p_group_id=>wwv_flow_imp.id(109357872400450419797)
,p_template_types=>'REPORT'
);
wwv_flow_imp.component_end;
end;
/
