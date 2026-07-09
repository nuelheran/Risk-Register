prompt --application/shared_components/plugins/dynamic_action/de_vsbuedingen_colorful_inline_popup
begin
--   Manifest
--     PLUGIN: DE.VSBUEDINGEN.COLORFUL_INLINE_POPUP
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.03.30'
,p_release=>'26.1.1'
,p_default_workspace_id=>13144316281138660209
,p_default_application_id=>217526
,p_default_id_offset=>13725543862727633469
,p_default_owner=>'WKSP_MANUELPORTOFOLIO'
);
wwv_flow_imp_shared.create_plugin(
 p_id=>wwv_flow_imp.id(109428440520358180253)
,p_plugin_type=>'DYNAMIC ACTION'
,p_name=>'DE.VSBUEDINGEN.COLORFUL_INLINE_POPUP'
,p_display_name=>'VS - Colorful Inline Popup'
,p_apexlang_name=>'vsColorfulInlinePopup'
,p_category=>'EFFECT'
,p_image_prefix=>nvl(wwv_flow_application_install.get_static_plugin_file_prefix('DYNAMIC ACTION','DE.VSBUEDINGEN.COLORFUL_INLINE_POPUP'),'')
,p_plsql_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function render ',
'  ( p_dynamic_action in apex_plugin.t_dynamic_action',
'  , p_plugin         in apex_plugin.t_plugin ',
'  )',
'return apex_plugin.t_dynamic_action_render_result',
'as',
'',
'    l_result     apex_plugin.t_dynamic_action_render_result;',
'    ',
'    --attributes',
'    l_attribute01     p_dynamic_action.attribute_01%type := nvl(p_dynamic_action.attribute_01, ''class'');',
'',
'begin',
'    ',
'    --debug',
'    if apex_application.g_debug ',
'    then',
'        apex_plugin_util.debug_dynamic_action',
'          ( p_plugin         => p_plugin',
'          , p_dynamic_action => p_dynamic_action',
'          );',
'    end if;',
'    ',
'    l_result.javascript_function := ''function() {''',
'        ||''const closestHtml = $(this.triggeringElement).closest("html");''',
'        ||''const pageId = closestHtml.closest(''''[class^="page"]'''').attr("class").split(/\s+/)?.filter(x => x.startsWith("page-"))?.[0]?.replace("page-", "");''',
'        ||''const popupId = `#PopupLov_${pageId}_${this.triggeringElement.id}_dlg`;''',
'        ||''const popupElement = $(top.parent.document).find(popupId);''',
'        ||''''',
'        ||''const waitForLoading = function(popupElement, callback) {if (popupElement.find("span.u-Processing").length === 0) {callback();} else {setTimeout(function() {waitForLoading(popupElement, callback);}, 250);}};''',
'        ||''''',
'        ||''function addValueAsClass() {''',
'        ||''    setTimeout(function() {''',
'        ||''        waitForLoading(popupElement, function() {''',
'        ||''            setTimeout(function() {''',
'        ||''                popupElement.find("li.a-IconList-item").each(function () {''',
'        ||''                    const _this = $(this);''',
'        ||''                    if ("''||l_attribute01||''" === "class") {''',
'        ||''                        _this.addClass(_this.data("id"));''',
'        ||''                    } else {''',
'        ||''                        _this.css("background-color", _this.data("id"));''',
'        ||''                    }''',
'        ||''                });''',
'        ||''            }, 50);''',
'        ||''        });''',
'        ||''    }, 150);''',
'        ||''}''',
'        ||''addValueAsClass();''',
'        ||''''',
'        ||''popupElement.find(".a-GV-loadMoreButton").click(() => addValueAsClass());''',
'    ||''}'';',
'',
'    return l_result;',
'end render;'))
,p_api_version=>1
,p_render_function=>'render'
,p_standard_attributes=>'ITEM'
,p_substitute_attributes=>true
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'This Plugin can be used to style a Popup LOVs Inline Popup.<br>',
'It uses the ListOfValues "Return Value" and set it as the list entry class or background-color.<br>',
'<br>',
'<b>Example:</b><br>',
'A Popup LOV to select a class from Universal Theme (https://apex.oracle.com/pls/apex/r/apex_pm/ut/color-and-status-modifiers).<br>',
'Color 1, 2 and 3 should be selectable.<br>',
'The ListOfValue for the item should be:',
'<ul>',
'    <li>Color 1 : u-color-1</li>',
'    <li>Color 2 : u-color-2</li>',
'    <li>Color 3 : u-color-3</li>',
'</ul>',
'',
'So each list item gets the corresponding style'))
,p_version_identifier=>'0.5'
,p_about_url=>'https://github.com/aerztliche-verrechnungsstelle-buedingen/apex-colorful-inline-popup'
,p_files_version=>2461223072634
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(109429301309462101603)
,p_plugin_id=>wwv_flow_imp.id(109428440520358180253)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>1
,p_display_sequence=>10
,p_static_id=>'attribute_01'
,p_prompt=>'Type'
,p_apexlang_name=>'type'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>true
,p_default_value=>'class'
,p_is_translatable=>false
,p_lov_type=>'STATIC'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'Define the type of selectable items in the List of Values<br>',
'Possible options:<br>',
'<ul>',
'    <li><code>class</code> - the LOV return value is a CSS class, which will be set to the list item</li>',
'    <li><code>hex code</code> - the LOV return value is a HEX-Color Code, which will be set to the list item as background-color value</li>',
'</ul>'))
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(109429305252754101153)
,p_plugin_attribute_id=>wwv_flow_imp.id(109429301309462101603)
,p_display_sequence=>10
,p_display_value=>'class'
,p_return_value=>'class'
,p_apexlang_name=>'class'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(109429305585244100495)
,p_plugin_attribute_id=>wwv_flow_imp.id(109429301309462101603)
,p_display_sequence=>20
,p_display_value=>'hex code'
,p_return_value=>'hex-code'
,p_apexlang_name=>'hexCode'
);
end;
/
begin
wwv_flow_imp.component_end;
end;
/
