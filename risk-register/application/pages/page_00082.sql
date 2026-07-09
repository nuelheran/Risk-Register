prompt --application/pages/page_00082
begin
--   Manifest
--     PAGE: 00082
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.03.30'
,p_release=>'26.1.1'
,p_default_workspace_id=>13144316281138660209
,p_default_application_id=>217526
,p_default_id_offset=>13725543862727633469
,p_default_owner=>'WKSP_MANUELPORTOFOLIO'
);
wwv_flow_imp_page.create_page(
 p_id=>82
,p_name=>'Penjelasan Status Risk Register'
,p_alias=>'PENJELASAN-STATUS-RISK-REGISTER9'
,p_page_mode=>'MODAL'
,p_step_title=>'Penjelasan Status Risk Register'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(109357767591938419737)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'11'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13817305666325755887)
,p_plug_name=>'Status'
,p_static_id=>'status'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<hr>',
'<li><b>OPEN:</b></li>',
'<div style="text-align: justify">adalah kondisi ketika risk register baru pertama kali dibuat',
'    atau belum dilakukannya pengisian risk assessment sama sekali.',
'</div>',
'',
'<hr>',
'',
'<li><b>ON PROGRESS:</b></li>',
'<div style="text-align: justify">adalah kondisi ketika risk register',
'    sudah/sedang diberikan pengisian risk assessment oleh risk owner/risk champion.',
'</div>',
'',
'<hr>',
'',
'<li><b>SUBMITTED FOR REVIEW:</b></li>',
'<div style="text-align: justify">adalah kondisi ketika risk register sudah dikirimkan oleh risk owner/risk champion',
'    melalui tombol ''Submit for Review'' ke Tim Risk Management untuk',
'    dilakukannya pemeriksaan/review. Pada kondisi ini, risk owner/risk champion',
'    tidak dapat melakukan pengisian atau pengubahan apapun terhadap risk terkait.',
'</div>',
'',
'<hr>',
'',
'<li><b>ON REVIEW:</b></li>',
'<div style="text-align: justify">adalah kondisi ketika risk register sedang dalam',
'    penanganan Tim Risk Management untuk dilakukannya pemeriksaaan/review.',
'    Pada kondisi ini, risk owner/risk champion tidak dapat melakukan pengisian atau pengubahan',
'    apapun terhadap risk terkait.',
'</div>',
'',
'<hr>',
'',
'<li><b>NEED REVISION:</b></li>',
'<div style="text-align: justify">adalah kondisi ketika risk register memerlukan',
'    perbaikan (revisi) lebih lanjut oleh risk owner/risk champion setelah dilakukan',
'    pemeriksaan/review oleh Tim Risk Management.',
'</div>',
'',
'<hr>',
'',
'<li><b>ON REVISION:</b></li>',
'<div style="text-align: justify">adalah kondisi ketika risk register sedang dalam',
'    proses revisi oleh risk owner/risk champion setelah diminta perubahan oleh',
'    Tim Risk Management.',
'</div>',
'',
'<hr>',
'',
'<li><b>SUBMITTED FOR REVIEW (REVISION):</b></li>',
'<div style="text-align: justify">adalah kondisi ketika risk register sudah diajukan',
'    kembali oleh risk owner/risk champion untuk dilakukan pemeriksaan ulang setelah',
'    dilakukan revisi.',
'</div>',
'',
'<hr>',
'',
'<li><b>SUBMITTED FOR APPROVAL:</b></li>',
'<div style="text-align: justify">adalah kondisi ketika risk register sudah diberikan',
'    pemeriksaan/review dan disetujui oleh Tim Risk Management untuk selanjutnya diajukan',
'    kepada <b>Atasan 1</b> atau <b>Atasan 2</b> dari risk owner/risk champion untuk diberikan approval.',
'</div>',
'',
'<hr>',
'',
'<li><b>APPROVED:</b></li>',
'<div style="text-align: justify">adalah kondisi ketika risk register sudah diberikan',
'    persetujuan (approval) oleh <b>Atasan 1</b> atau <b>Atasan 2</b> dari risk owner/risk champion terkait.',
'</div>',
'',
'<hr>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp.component_end;
end;
/
