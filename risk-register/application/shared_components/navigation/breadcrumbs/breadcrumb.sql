prompt --application/shared_components/navigation/breadcrumbs/breadcrumb
begin
--   Manifest
--     MENU: Breadcrumb
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.03.30'
,p_release=>'26.1.1'
,p_default_workspace_id=>13144316281138660209
,p_default_application_id=>217526
,p_default_id_offset=>13725543862727633469
,p_default_owner=>'WKSP_MANUELPORTOFOLIO'
);
wwv_flow_imp_shared.create_menu(
 p_id=>wwv_flow_imp.id(109357746248383419721)
,p_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109358355702713423044)
,p_short_name=>'Administration'
,p_static_id=>'administration'
,p_link=>'f?p=&APP_ID.:10000:&SESSION.::&DEBUG.:::'
,p_page_id=>10000
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(123249096537709465849)
,p_short_name=>'Document Management System'
,p_static_id=>'document-management-system'
,p_link=>'f?p=&APP_ID.:65:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>65
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109365982178292948813)
,p_parent_id=>wwv_flow_imp.id(109366197816726748010)
,p_short_name=>'Heatmap'
,p_static_id=>'heatmap'
,p_link=>'f?p=&APP_ID.:23:&SESSION.::&DEBUG.:::'
,p_page_id=>23
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109374444590765429090)
,p_parent_id=>wwv_flow_imp.id(109366197816726748010)
,p_short_name=>'Heatmap'
,p_static_id=>'heatmap-2'
,p_link=>'f?p=&APP_ID.:34:&SESSION.::&DEBUG.:::'
,p_page_id=>34
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109357746420699419722)
,p_short_name=>'Home'
,p_static_id=>'home'
,p_link=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>1
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109365760380828981622)
,p_parent_id=>wwv_flow_imp.id(109365725077061793660)
,p_short_name=>'Incident Report'
,p_static_id=>'incident-report'
,p_link=>'f?p=&APP_ID.:22:&SESSION.::&DEBUG.:::'
,p_page_id=>22
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109373794624105272646)
,p_parent_id=>wwv_flow_imp.id(109365760380828981622)
,p_short_name=>'Incident Report'
,p_static_id=>'incident-report-2'
,p_link=>'f?p=&APP_ID.:33:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>33
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(13764375034059340044)
,p_parent_id=>wwv_flow_imp.id(109365760380828981622)
,p_short_name=>'Incident Report Page '
,p_static_id=>'incident-report-page'
,p_link=>'f?p=&FLOW_ID.:90:&SESSION.'
,p_page_id=>90
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(116342523090287546056)
,p_parent_id=>wwv_flow_imp.id(109366197816726748010)
,p_short_name=>'Incident Reports'
,p_static_id=>'incident-reports'
,p_link=>'f?p=&APP_ID.:52:&SESSION.::&DEBUG.:::'
,p_page_id=>52
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(116244079795255102385)
,p_parent_id=>wwv_flow_imp.id(109360145631057150236)
,p_short_name=>'Inherent Risk Register'
,p_static_id=>'inherent-risk-register'
,p_link=>'f?p=&APP_ID.:47:&SESSION.::&DEBUG.:::'
,p_page_id=>47
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(118539740640612443375)
,p_parent_id=>wwv_flow_imp.id(118517489231772971321)
,p_short_name=>'Inherent Risk Register'
,p_static_id=>'inherent-risk-register-2'
,p_link=>'f?p=&APP_ID.:57:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>57
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(119580097721070330277)
,p_parent_id=>wwv_flow_imp.id(119486070165630745924)
,p_short_name=>'Inherent Risk Register'
,p_static_id=>'inherent-risk-register-3'
,p_link=>'f?p=&APP_ID.:61:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>61
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109364470317445633334)
,p_parent_id=>wwv_flow_imp.id(109364397134330006769)
,p_short_name=>'Loading to Risk Register'
,p_static_id=>'loading-to-risk-register'
,p_link=>'f?p=&APP_ID.:26:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>26
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109364262832210069096)
,p_short_name=>'Master Data'
,p_static_id=>'master-data'
,p_link=>'f?p=&APP_ID.:17:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>17
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(123962983165403528951)
,p_parent_id=>wwv_flow_imp.id(123249096537709465849)
,p_short_name=>'PT DNN'
,p_static_id=>'pt-dnn'
,p_link=>'f?p=&APP_ID.:67:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>67
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(123250311778627531928)
,p_parent_id=>wwv_flow_imp.id(123249096537709465849)
,p_short_name=>'PT Nojorono Tobacco International'
,p_static_id=>'pt-nojorono-tobacco-international'
,p_link=>'f?p=&APP_ID.:66:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>66
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109366197816726748010)
,p_short_name=>'Reports'
,p_static_id=>'reports'
,p_link=>'f?p=&APP_ID.:24:&SESSION.::&DEBUG.:::'
,p_page_id=>24
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(13736501753409023868)
,p_short_name=>'Reset Password Testing'
,p_static_id=>'reset-password-testing'
,p_link=>'f?p=&APP_ID.:69:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>69
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(116244558377695139165)
,p_parent_id=>wwv_flow_imp.id(109360145631057150236)
,p_short_name=>'Residual Risk Register'
,p_static_id=>'residual-risk-register'
,p_link=>'f?p=&APP_ID.:48:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>48
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(118553749253043698440)
,p_parent_id=>wwv_flow_imp.id(118517489231772971321)
,p_short_name=>'Residual Risk Register'
,p_static_id=>'residual-risk-register-2'
,p_link=>'f?p=&APP_ID.:58:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>58
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(119582960955742626042)
,p_parent_id=>wwv_flow_imp.id(119486070165630745924)
,p_short_name=>'Residual Risk Register'
,p_static_id=>'residual-risk-register-3'
,p_link=>'f?p=&APP_ID.:62:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>62
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109364233246185007562)
,p_short_name=>'Risk Data Load'
,p_static_id=>'risk-data-load'
,p_link=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>4
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109364372606969680067)
,p_short_name=>'Risk Data Load'
,p_static_id=>'risk-data-load-2'
,p_link=>'f?p=&APP_ID.:6:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>6
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109364397134330006769)
,p_parent_id=>wwv_flow_imp.id(109365725077061793660)
,p_short_name=>'Risk Data Load'
,p_static_id=>'risk-data-load-3'
,p_link=>'f?p=&APP_ID.:7:&SESSION.::&DEBUG.:::'
,p_page_id=>7
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(13735519199507096673)
,p_parent_id=>wwv_flow_imp.id(118517489231772971321)
,p_short_name=>'Risk Details'
,p_static_id=>'risk-details'
,p_link=>'f?p=&APP_ID.:72:&SESSION.::&DEBUG.:::'
,p_page_id=>72
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109358632145315506746)
,p_parent_id=>wwv_flow_imp.id(109360145631057150236)
,p_short_name=>'Risk Details'
,p_static_id=>'risk-details-2'
,p_link=>'f?p=&APP_ID.:19:&SESSION.::&DEBUG.:::'
,p_page_id=>19
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(116335855944191440688)
,p_parent_id=>wwv_flow_imp.id(116273415695904858369)
,p_short_name=>'Risk Details'
,p_static_id=>'risk-details-3'
,p_link=>'f?p=&APP_ID.:51:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>51
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(118537442824515394258)
,p_parent_id=>wwv_flow_imp.id(118517489231772971321)
,p_short_name=>'Risk Details'
,p_static_id=>'risk-details-4'
,p_link=>'f?p=&APP_ID.:56:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>56
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(119558806140896154716)
,p_parent_id=>wwv_flow_imp.id(119486070165630745924)
,p_short_name=>'Risk Details'
,p_static_id=>'risk-details-5'
,p_link=>'f?p=&APP_ID.:60:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>60
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(119589062934152657030)
,p_parent_id=>wwv_flow_imp.id(119486070165630745924)
,p_short_name=>'Risk Details'
,p_static_id=>'risk-details-6'
,p_link=>'f?p=&APP_ID.:63:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>63
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109370874113296306116)
,p_parent_id=>wwv_flow_imp.id(109365982178292948813)
,p_short_name=>'Risk Heatmap'
,p_static_id=>'risk-heatmap'
,p_link=>'f?p=&APP_ID.:30:&SESSION.::&DEBUG.:::'
,p_page_id=>30
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109375562977442095104)
,p_parent_id=>wwv_flow_imp.id(109366197816726748010)
,p_short_name=>'Risk Heatmap (Dept)'
,p_static_id=>'risk-heatmap-dept'
,p_link=>'f?p=&APP_ID.:39:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>39
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109363171838553023617)
,p_parent_id=>wwv_flow_imp.id(109364262832210069096)
,p_short_name=>'Risk Library'
,p_static_id=>'risk-library'
,p_link=>'f?p=&APP_ID.:16:&SESSION.::&DEBUG.:::'
,p_page_id=>16
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(116360611520414287102)
,p_parent_id=>wwv_flow_imp.id(109357746420699419722)
,p_short_name=>'Risk Library'
,p_static_id=>'risk-library-2'
,p_link=>'f?p=&APP_ID.:54:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>54
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109363117608587921773)
,p_parent_id=>wwv_flow_imp.id(109364262832210069096)
,p_short_name=>'Risk Owner List'
,p_static_id=>'risk-owner-list'
,p_link=>'f?p=&APP_ID.:15:&SESSION.::&DEBUG.:::'
,p_page_id=>15
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(116356168132078741747)
,p_parent_id=>wwv_flow_imp.id(109357746420699419722)
,p_short_name=>'Risk Owner List Library'
,p_static_id=>'risk-owner-list-library'
,p_link=>'f?p=&APP_ID.:53:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>53
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(13768479989186783144)
,p_parent_id=>wwv_flow_imp.id(109363117608587921773)
,p_short_name=>'Risk Owner List Upload'
,p_static_id=>'risk-owner-list-upload'
,p_link=>'f?p=&APP_ID.:91:&SESSION.::&DEBUG.:::'
,p_page_id=>91
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109366786671628736701)
,p_parent_id=>wwv_flow_imp.id(109358632145315506746)
,p_short_name=>'Risk Profile'
,p_static_id=>'risk-profile'
,p_link=>'f?p=&APP_ID.:27:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>27
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109360145631057150236)
,p_parent_id=>wwv_flow_imp.id(109365725077061793660)
,p_short_name=>'Risk Register'
,p_static_id=>'risk-register'
,p_link=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.:::'
,p_page_id=>2
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(116273415695904858369)
,p_parent_id=>wwv_flow_imp.id(109365725077061793660)
,p_short_name=>'Risk Register'
,p_static_id=>'risk-register-10'
,p_link=>'f?p=&APP_ID.:49:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>49
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(118517489231772971321)
,p_parent_id=>wwv_flow_imp.id(109365725077061793660)
,p_short_name=>'Risk Register'
,p_static_id=>'risk-register-11'
,p_link=>'f?p=&APP_ID.:55:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>55
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(119486070165630745924)
,p_parent_id=>wwv_flow_imp.id(109365725077061793660)
,p_short_name=>'Risk Register'
,p_static_id=>'risk-register-12'
,p_link=>'f?p=&APP_ID.:59:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>59
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109370899285048121370)
,p_parent_id=>wwv_flow_imp.id(109365982178292948813)
,p_short_name=>'Risk Register'
,p_static_id=>'risk-register-2'
,p_link=>'f?p=&APP_ID.:28:&SESSION.::&DEBUG.:::'
,p_page_id=>28
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109371007675228324882)
,p_parent_id=>wwv_flow_imp.id(109365982178292948813)
,p_short_name=>'Risk Register'
,p_static_id=>'risk-register-3'
,p_link=>'f?p=&APP_ID.:29:&SESSION.::&DEBUG.:::'
,p_page_id=>29
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109373034634015739244)
,p_parent_id=>wwv_flow_imp.id(109365982178292948813)
,p_short_name=>'Risk Register'
,p_static_id=>'risk-register-4'
,p_link=>'f?p=&APP_ID.:31:&SESSION.::&DEBUG.:::'
,p_page_id=>31
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109373597770407825187)
,p_parent_id=>wwv_flow_imp.id(109365982178292948813)
,p_short_name=>'Risk Register'
,p_static_id=>'risk-register-5'
,p_link=>'f?p=&APP_ID.:32:&SESSION.::&DEBUG.:::'
,p_page_id=>32
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109374587431516823607)
,p_parent_id=>wwv_flow_imp.id(109374444590765429090)
,p_short_name=>'Risk Register'
,p_static_id=>'risk-register-6'
,p_link=>'f?p=&APP_ID.:35:&SESSION.::&DEBUG.:::'
,p_page_id=>35
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109374617692202868565)
,p_parent_id=>wwv_flow_imp.id(109365982178292948813)
,p_short_name=>'Risk Register'
,p_static_id=>'risk-register-7'
,p_link=>'f?p=&APP_ID.:36:&SESSION.::&DEBUG.:::'
,p_page_id=>36
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109374654922229955303)
,p_parent_id=>wwv_flow_imp.id(109374444590765429090)
,p_short_name=>'Risk Register'
,p_static_id=>'risk-register-8'
,p_link=>'f?p=&APP_ID.:37:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>37
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109374834697712242951)
,p_parent_id=>wwv_flow_imp.id(109365982178292948813)
,p_short_name=>'Risk Register'
,p_static_id=>'risk-register-9'
,p_link=>'f?p=&APP_ID.:38:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>38
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109377762835910699381)
,p_parent_id=>wwv_flow_imp.id(109360145631057150236)
,p_short_name=>'Risk Register Admin (Edit)'
,p_static_id=>'risk-register-admin-edit'
,p_link=>'f?p=&APP_ID.:43:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>43
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(109365725077061793660)
,p_short_name=>'Transaction'
,p_static_id=>'transaction'
,p_link=>'f?p=&APP_ID.:21:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>21
);
wwv_flow_imp.component_end;
end;
/
