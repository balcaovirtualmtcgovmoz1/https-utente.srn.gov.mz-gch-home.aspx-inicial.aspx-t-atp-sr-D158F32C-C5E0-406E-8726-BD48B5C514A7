 
<!DOCTYPE html>
<html>
<head><title>

</title>


    <!-- Viewport fix -->
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0" />

    <link rel="shortcut icon" href="/resources/logo.png">

    <!-- Load ONE full jQuery (not slim), before SignalR and other libs -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js" crossorigin="anonymous"></script>

    <!-- Popper + Bootstrap 4 -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"
            integrity="sha384-UO2eT0CpHqdSJQ6hJty5KVphtPhzWj9WO1clHTMGa3JDZwrnQq4sF86dIHNDz0W1"
            crossorigin="anonymous"></script>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css" integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T" crossorigin="anonymous" />
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"
            integrity="sha384-JjSmVgyd0p3pXB1rRibZUAYoIIy6OrQ6VrjIEaFf/nJGzIxFDsf4x0xIM+B07jRM"
            crossorigin="anonymous"></script>

    <link href="https://fonts.googleapis.com/css?family=Open+Sans:400,700" rel="stylesheet" type="text/css" /><link rel="stylesheet" href="https://use.fontawesome.com/releases/v6.5.0/css/all.css" crossorigin="anonymous" />
    <link type="text/css" rel="stylesheet" href="/styles/cbox.css" />
    <link type="text/css" rel="stylesheet" href="styles/home.css?v=5" /><link type="text/css" rel="stylesheet" href="styles/hmenu.css?v=6" />

    <style>
        .ttcss { margin: 1em 0 0.5em 0; color: #343434; font-size: 13px; font-weight: normal; text-transform: uppercase; font-family: 'Orienta', sans-serif; letter-spacing: 1px; }
        #menudiv { overflow-x: hidden; transition: 0.5s; position:fixed; z-index:11; width:0px; background-color:#f9f9f9; border-right:solid thin #f0f0f0; top:46px; bottom:0px; vertical-align:top; }
        .agtb1css td { padding:3px; }
        .menurefcss { color:deepskyblue; font-style:italic }
        .closebtn { margin-left: 15px; color: white; font-weight: bold; float: right; font-size: 22px; line-height: 20px; cursor: pointer; transition: 0.3s; }
        .menucss tbody td { border: none; }
        #tbmsg1 td { height:15px; }
        .lblg1 { font-family:Ebrima; text-align:center; line-height:30px; height:30px; vertical-align:middle; border:solid #0094ff thin; border-radius:15px; padding-left:3px; }
        .subbtncss { border-radius:10px; }
        .subbtncss:focus { outline:none; border-color:#9ecaed; box-shadow:0 0 2px #9ecaed; }
        .lblg { color:red; margin-bottom:5px }
        #acltd { position:relative; }
        .diagbtncss { border-radius:2px; border:thin solid #c9c9c9; color:#fff; background:#c5c5c5; font-size:12px; min-width:70px }
        .diagbtncss:focus { outline:none; border-color:#9ecaed; box-shadow:0 0 2px #9ecaed; }
        .diagbtncss:hover { font-weight:bold; }
        .advlbcss { border-radius:0; background:#ffd800; line-height:16px; font-size:10px; vertical-align:middle; margin:auto; text-align:center; height:16px; padding:0 4px; }
        .psubbtncss { min-width:150px; color:#fff; background:#199BE2; border-radius:0; border:outset thin #c0c0c0; }
        .psubbtncss:hover { background:#2DA6E8; color:#f0f0f0; font-weight:bold; }
        .chaticcss { display:none; }
        .sucinfocss p { border-top:solid thin #c0c0c0; }
        .pydivcss { border:solid thin #c9c9c9; margin:5px; border-radius:0; padding:5px; margin-bottom:10px }
        .pyimpcss { border:#c0c0c0 solid thin; }
        .impbtncss { border:thin solid #199BE2; color:#fff; background:#199BE2; font-size:12px; min-width:150px; padding:5px 7px; }
        .impbtncss:hover { background:#1b89c6; }
        .fmnu { color:gold }
        #menus a { text-decoration:none; color:#000; opacity:1; font-family:'Segoe UI'; font-size:1em; font-weight:400; transition:200ms; }
        #menus a:hover { opacity:0.5; }
        #menus { padding:0; list-style-type:none; }
        #menus li { padding:10px 0; }
        .mbtncss1 { position:relative; flex:1; margin:3px; cursor:pointer; max-height:50px; min-width:200px; border:solid thin #f0f0f0; background:#fff; font-size:12px; display:flex; justify-content:center; align-items:center; text-align:center; border-radius:3px; }
        .mbtncss1 :hover { filter:sepia(80%); color:#a96833; }
        .mbtncss1 a:active { color:gray; }
        .mbtncss1 a:visited { color:gray; }
        .mbtncss1 i { font-size:20px; }
        .combtncss { border: thin solid #c9c9c9; height:25px; width:120px; color:#fff; background:#c5c5c5; font-size:12px; }
        .combtncss:hover { font-weight:bold; }

        /* IMPORTANT: body must remain visible (no global opacity:0) */
        .bodycss { margin:0; padding:0; opacity:1; font-family:Ebrima; }

        /* Progressive reveal host */
        .fadehost.is-hidden { opacity:1; transition:opacity .25s ease; }
        .fadehost.is-ready  { opacity:1; }

        @media only screen and (min-width: 800px) {
            #dialcontdivalt { max-width:500px; }
            #dialcontdiv    { max-width:500px; }
            #dilcontiv      { max-width:500px; }
        }
        @media (max-width:1240px) {
            #dialcontdivalt { max-width:80%; }
            #dialcontdiv    { max-width:80%; }
            #dilcontiv      { max-width:80%; }
        }

    </style>
</head>
<body class="bodycss">
    <form method="post" action="./erro?status=500" id="form1">
<div class="aspNetHidden">
<input type="hidden" name="__EVENTTARGET" id="__EVENTTARGET" value="" />
<input type="hidden" name="__EVENTARGUMENT" id="__EVENTARGUMENT" value="" />
<input type="hidden" name="__VIEWSTATE" id="__VIEWSTATE" value="/wEPDwUKMTY1NDU2MTA1MmRkV858qo0IV/XDNDcioULRGupEqRjqFKpn1zAJtAFQHac=" />
</div>

<script type="text/javascript">
//<![CDATA[
var theForm = document.forms['form1'];
if (!theForm) {
    theForm = document.form1;
}
function __doPostBack(eventTarget, eventArgument) {
    if (!theForm.onsubmit || (theForm.onsubmit() != false)) {
        theForm.__EVENTTARGET.value = eventTarget;
        theForm.__EVENTARGUMENT.value = eventArgument;
        theForm.submit();
    }
}
//]]>
</script>


<script src="/WebResource.axd?d=oarFQswSgGq_haN-8yCiXyNh9yls0THXe6ONZbjJkY3Qbt0D_pyCWLzFB6IFHRb45wktmE1er6fRoQvA5f0c7MV5NfLci7NqFovPOiziYU41&amp;t=638901613900000000" type="text/javascript"></script>


<script type="text/javascript">
//<![CDATA[
var __cultureInfo = {"name":"pt-PT","numberFormat":{"CurrencyDecimalDigits":2,"CurrencyDecimalSeparator":",","IsReadOnly":true,"CurrencyGroupSizes":[3],"NumberGroupSizes":[3],"PercentGroupSizes":[3],"CurrencyGroupSeparator":" ","CurrencySymbol":"€","NaNSymbol":"NaN","CurrencyNegativePattern":8,"NumberNegativePattern":1,"PercentPositivePattern":1,"PercentNegativePattern":1,"NegativeInfinitySymbol":"-∞","NegativeSign":"-","NumberDecimalDigits":2,"NumberDecimalSeparator":",","NumberGroupSeparator":" ","CurrencyPositivePattern":3,"PositiveInfinitySymbol":"∞","PositiveSign":"+","PercentDecimalDigits":2,"PercentDecimalSeparator":",","PercentGroupSeparator":" ","PercentSymbol":"%","PerMilleSymbol":"‰","NativeDigits":["0","1","2","3","4","5","6","7","8","9"],"DigitSubstitution":1},"dateTimeFormat":{"AMDesignator":"","Calendar":{"MinSupportedDateTime":"\/Date(-62135596800000)\/","MaxSupportedDateTime":"\/Date(253402293599999)\/","AlgorithmType":1,"CalendarType":1,"Eras":[1],"TwoDigitYearMax":2029,"IsReadOnly":true},"DateSeparator":"/","FirstDayOfWeek":0,"CalendarWeekRule":2,"FullDateTimePattern":"d\u0027 de \u0027MMMM\u0027 de \u0027yyyy HH:mm:ss","LongDatePattern":"d\u0027 de \u0027MMMM\u0027 de \u0027yyyy","LongTimePattern":"HH:mm:ss","MonthDayPattern":"d \u0027de\u0027 MMMM","PMDesignator":"","RFC1123Pattern":"ddd, dd MMM yyyy HH\u0027:\u0027mm\u0027:\u0027ss \u0027GMT\u0027","ShortDatePattern":"dd/MM/yyyy","ShortTimePattern":"HH:mm","SortableDateTimePattern":"yyyy\u0027-\u0027MM\u0027-\u0027dd\u0027T\u0027HH\u0027:\u0027mm\u0027:\u0027ss","TimeSeparator":":","UniversalSortableDateTimePattern":"yyyy\u0027-\u0027MM\u0027-\u0027dd HH\u0027:\u0027mm\u0027:\u0027ss\u0027Z\u0027","YearMonthPattern":"MMMM\u0027 de \u0027yyyy","AbbreviatedDayNames":["dom","seg","ter","qua","qui","sex","sáb"],"ShortestDayNames":["D","S","T","Q","Q","S","S"],"DayNames":["domingo","segunda-feira","terça-feira","quarta-feira","quinta-feira","sexta-feira","sábado"],"AbbreviatedMonthNames":["jan","fev","mar","abr","mai","jun","jul","ago","set","out","nov","dez",""],"MonthNames":["janeiro","fevereiro","março","abril","maio","junho","julho","agosto","setembro","outubro","novembro","dezembro",""],"IsReadOnly":true,"NativeCalendarName":"Calendário gregoriano","AbbreviatedMonthGenitiveNames":["jan","fev","mar","abr","mai","jun","jul","ago","set","out","nov","dez",""],"MonthGenitiveNames":["janeiro","fevereiro","março","abril","maio","junho","julho","agosto","setembro","outubro","novembro","dezembro",""]},"eras":[1,"d.C.",null,0]};//]]>
</script>

<script src="/ScriptResource.axd?d=vP23lj1iXgAASGVNWUd6wAbapW2OD-CXF7Eut7miKxcsbdQ_uxK94_hS41Yio58qnVbrGgPgWPvKnv6vhjGvE7Zo5Cv_Y6YDmL5LYnxcHwh9RhSphVa3YpogNfeDn2XFT2Dvljlj6vnKdlxYNAJNytbl6k9Fa6W0K5zTmkdW6ZfQnJ8p060Mcq0KetKwyI_j0&amp;t=5c0e0825" type="text/javascript"></script>
<script type="text/javascript">
//<![CDATA[
if (typeof(Sys) === 'undefined') throw new Error('ASP.NET Ajax client-side framework failed to load.');
//]]>
</script>

<script src="/ScriptResource.axd?d=pTlAueKa8AQwS8FpYn4kobH8A6K2rPiXYKnRhcy3szNLy_r2ZsH3edfucHNsZi-mPgsqSTLx8waNvHwUyfoKgiOg5DtyoiMqNK4WHA0XlA5xOOoGCkzhuTrKFyUIdwO2lBdhfSiGuV_UqW7MC020Aox4e_XRnmMlHVtBO911C9MJXCxOE1CVbn6kU7cdXgEN0&amp;t=5c0e0825" type="text/javascript"></script>
<div class="aspNetHidden">

	<input type="hidden" name="__VIEWSTATEGENERATOR" id="__VIEWSTATEGENERATOR" value="B7E98447" />
	<input type="hidden" name="__EVENTVALIDATION" id="__EVENTVALIDATION" value="/wEdABYZNWLuEbQUrO69dUbx8Gcm7wdvdxHyz90r71kDyoDXOqj3/AD3Np+bzDGohWxpsow7A14JjCc4mmbihnN5qsCg8haI0MdpphfILFw+iNfpkfhrw0s7a4wdAVies6Is469z5pHHikpg5QTd2JwdmVpB4ug8V+JiteXrJSTKgbYMbWYGtmKgald6P3Uhp+PWVlFbH220kk1KMulrkB7cJi4v05byM+iDJvxu2TXjjtQQWlwUktmHHBG4r9mrGkDuhZx8wwPxQQbVZOyReCvl47YzKraJb/gsTO2ssl2/4cQk31IVCo/ToxTo6mK9Kgcczo5X0NWu4gKxVXXkpOjfXJ23yWFNfGAmnjuExkaN1ggpCJ8Zvz2YZl/Pj73GhvS4iSdXz5pYjI32bNcaC9wpZaPK4eHVGe5JLJRsxYzB0xXKyUXYOlh4CGCgahJ+ICj4+YrEyKXtK3xxbu14w6+D/a/bGhoigjuMaMZhRJm+XZDbqVBh6h91IuvWwjQL+uX0TAo=" />
</div>
        <script type="text/javascript">
//<![CDATA[
Sys.WebForms.PageRequestManager._initialize('ctl00$ScriptManager1', 'form1', ['tctl00$PanelUpdate','PanelUpdate'], [], [], 90, 'ctl00');
//]]>
</script>


        <div id="blockdiv" onclick="blkhdcs(this)" style="display:none; position:fixed; top:0; left:0; right:0; bottom:0; z-index:7;">
            <div style="width:100%; height:100%; position:relative;" class="d-flex align-items-center justify-content-center">                
                <div style="position:absolute;background:rgba(255,255,255,0.35);backdrop-filter:saturate(160%) blur(6px);-webkit-backdrop-filter:saturate(160%) blur(6px);width:100%;top:0;right:0;bottom:0;"></div>
                <i class="fa fa-spinner fa-spin fa-3x fa-fw" style="color:gray"></i>
            </div>
        </div>

        <div id="PanelUpdate">
	
                <div style="position:absolute; height:45px; top:0; left:0; right:0; margin:0; background:#293955; position:relative; z-index:5">
                    <a style="color:#f9ca00; font-size:22px; line-height:45px; vertical-align:middle; margin-left:20px; cursor:pointer" onclick="openMenu(this);">
                        <i class="fa-solid fa-bars"></i>
                    </a>
                    <a style="position:absolute; top:0; bottom:0; right:85px; height:20px; margin:auto; color:#f9ca00">REGISTOS E NOTARIADO</a>
                    <div style="position:absolute; z-index:30; right:10px; top:0; bottom:0; margin:auto; width:72px; height:30px; background:url('../Resources/LOGSURN.PNG') no-repeat 50% 50%; background-size:auto 21px;"></div>
                </div>

                <div class="screen1" style="display:none">
                    <div class="menu" style="position:relative; height:100%;">
                        <ul style="width:100%;">
                            <li><a href="#" onclick="opendirmenu('homecl.aspx',true)"><i class="fa fa-home" aria-hidden="true"></i> Entrada</a></li>
                            <li><a href="#" onclick="opendirmenu('lprocs.aspx',false)"><i class="fa-solid fa-folder"></i> Meus processos</a></li>
                            <li><a href="#" onclick="opendirmenu('dmarccl.aspx',false)"><i class="fa-sharp fa-solid fa-calendar"></i> Meus agendamentos</a></li>
                            <li><a href="#" onclick="opendirmenu('avaliacao.aspx',false)"><i class="fa-sharp fa-solid fa-face-smile"></i> Avaliar atendimento</a></li>
                            <li><a href="#" onclick="opendirmenu('usrcl.aspx',false)"><i class="fa-solid fa-address-card"></i> Meus dados</a></li>
                            <li><a href="#" onclick="opendirmenu('faqcl.aspx',false)"><i class="fa-solid fa-circle-question"></i> Questões frequentes</a></li>
                            <li><a href="#" onclick="opendirmenu('contcl.aspx',false)"><i class="fa-solid fa-phone"></i> Suporte</a></li>
                            <li><a href="#" id="lgn" onclick="lgot(); showmenu(false); return false;"><i class="fa-solid fa-right-from-bracket fa-rotate-180"></i> Sair</a></li>
                        </ul>
                    </div>
                </div>

                <!-- Revealable Host -->
                <div id="container" style="position:absolute; top:50px; left:0; right:0; bottom:0; margin:0; padding:0;">
                    
    <div style="text-align:center; margin:70px;"><a><i class="fa fa-exclamation-triangle " aria-hidden="true"></i></a> Lamentamos, ocorreu um erro <span id="stac"></span>, tente de novo mais tarde. <a href="utente/homecl.aspx">Voltar a pagina inicial</a></div>
    <script src="https://code.jquery.com/jquery-3.3.1.slim.min.js" integrity="sha384-q8i/X+965DzO0rT7abK41JStQIAqVgRVzpbzo5smXKp4YfRvH+8abtTE1Pi6jizo" crossorigin="anonymous"></script> 
<script type="text/javascript">

    function loadchildfrm() { var st = getqr('status'); if (st != null) $("#stac").html('('+st.split("=")[1]+')'); lockdiv(null, false); }
        function chaval() { }
</script>
                </div>

                <div id="frmp2" style="display:none; background:#fff; min-width:200px; position:fixed; top:50px; left:0; right:0; bottom:0; z-index:3; padding:0; margin:auto;">
                    <div id="chatdiv" style="width:100%; height:100%; position:relative; vertical-align:top; overflow:auto">
                        <table id="chattbwt" style="position:absolute; top:0; bottom:20%; left:0; right:0; margin:auto; width:100%; height:100px">
                            <tr><td style="background:url('../resources/chatwait.png') no-repeat 50% 50%; height:120px;"></td></tr>
                            <tr><td style="text-align:center; font-size:16px">Bem vindo ao serviço de ajuda.<br /> Por favor, aguarde pelo operador...</td></tr>
                        </table>
                        <div id="chatufrm" style="width:98%; height:155px; position:absolute; top:40px; left:1%; right:1%; margin:auto;">
                            <table class="usrtbcss" style="width:100%">
                                <tr><td style="padding-left:5px; font-family:Calibri; line-height:25px; height:25px; vertical-align:middle;">Dados Pessoais</td></tr>
                                <tr><td class="tdbxcss"><input id="nomechat_9_input" placeholder="Nome" class="txtbxcss" /></td></tr>
                                <tr><td class="tdbxcss"><input id="contactochat_9_input" placeholder="Contacto" funval="contacto" class="txtbxcss" /></td></tr>
                                <tr><td class="tdbxcss"><input id="emailchat_9_input" placeholder="Email" funval="email" class="txtbxcss" /></td></tr>
                                <tr><td style="position:relative; height:35px;"><input type="submit" class="subbtncss" style="border-radius:5px; right:0;" onclick="subchat(this); return false;" value="Submeter" /></td></tr>
                            </table>
                        </div>
                    </div>
                </div>

                <div id="frmp3" style="display:none; background:#fff; min-width:200px; z-index:3; position:fixed; top:50px; left:0; right:0; bottom:0; padding:0; margin:auto;"></div>

                <div id="acptprtdiv" style="display:none; position:fixed; bottom:0; left:0; right:0; border-top:solid thin #c0c0c0; height:70px;">
                    <div id="acptdiv" style="position:relative; width:100%; height:100%;">
                        <div style="position:absolute; top:0; left:0; right:0; bottom:0; background:#000; opacity:0.7;"></div>
                        <div style="position:absolute; font-family:Calibri; font-size:13px; text-decoration:underline; height:25px; line-height:25px; vertical-align:middle; left:10px; top:20px; right:100px; color:azure">
                            Este aplicativo utiliza cookies para melhorar e personalizar a sua experiência de navegação. Ao continuar a navegar está a consentir a utilização de cookies.
                        </div>
                        <input id="okckbtn" onclick="okck();" style="width:50px; height:25px; position:absolute; cursor:pointer; background:#0066CC; border:solid thin #c0c0c0; border-radius:5px; color:#fff; right:20px; top:20px; text-align:center" value="Ok" type="button" />
                    </div>
                </div>

                <div id="divframe" style="position:fixed; top:0; left:0; bottom:0; right:0; z-index:20; display:none;">
                    <div style="width:100%; height:100%; position:relative">
                        <div id="opdivframe" style="background:#000; opacity:0.4; width:100%; height:100%; top:0; right:0; left:0; bottom:0;"></div>
                        <div id="shframe" class="sdwframecss" style="position:absolute; border:solid #f9f9f9 1px; overflow:hidden; width:100%; height:100%; top:0; bottom:0; left:0; right:0; background:#000; margin:auto; border-radius:5px;">
                            <div style="position:relative; width:100%; height:100%;">
                                <input type="button" id="camcse" style="position:absolute; border:none; right:6px; top:4px; z-index:2; width:16px; height:16px; background:url('../Resources/close-16.png') no-repeat center;" onclick="Close();" />
                                <iframe id="frame1" frameborder="0" scrolling="no" style="position:absolute; border:0; overflow:hidden; top:0; left:0; right:0; width:100%; height:313px; margin:auto;"></iframe>
                            </div>
                        </div>
                    </div>
                </div>

                <div id="msgdiv" style="position:fixed; top:0; left:0; bottom:0; right:0; z-index:20; display:none;">
                    <div style="width:100%; height:100%; position:relative">
                        <div id="blkdiv" style="background:#000; opacity:0.4; width:100%; height:100%; top:0; right:0; left:0; bottom:0;"></div>
                        <div id="msgcdiv" class="sdwframecss" style="position:absolute; border:solid #f9f9f9 1px; overflow:hidden; width:80%; max-width:200px; top:0; bottom:0; left:0; right:0; background:#fff; margin:auto; border-radius:5px; font-size:12px; font-family:Arial;">
                            <div style="position:relative; width:100%; height:100%;">
                                <table id="tbmsg1" style="height:75px; width:95%; top:0; left:0; bottom:0; right:0; margin:auto;">
                                    <tr><td id="qicontd" style="width:60px; height:50px; background:url('../resources/quest.png') no-repeat 50% 0%"></td><td id="questtd" style="vertical-align:middle">Tem certeza que pretende agendar o atendimento para o periodo xxxx?</td></tr>
                                    <tr>
                                        <td></td>
                                        <td style="position:relative">
                                            <table id="tbmsg2" style="position:absolute; right:0; top:0; height:20px;">
                                                <tr>
                                                    <td style="width:70px;"><div class="qbtncss">Sim</div></td>
                                                    <td style="width:10px;"></td>
                                                    <td style="width:70px;"><div class="qbtncss">Nao</div></td>
                                                </tr>
                                            </table>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>

                <div id="dilgdiv" style="position:fixed; top:0; left:0; bottom:0; right:0; z-index:19; display:none;">
                    <div style="width:100%; height:100%; position:relative">
                        <div style="background:#000; opacity:0.4; width:100%; height:100%; top:0; right:0; left:0; bottom:0;"></div>
                        <div id="dialcontdiv" class="sdwframecss" style="position:absolute; padding:8px; border-radius:0; top:0; left:0; right:0; bottom:0; margin:auto; width:max-content; background:#fff; min-width:250px"></div>
                    </div>
                </div>

                <div id="dilgdivalt" style="position:fixed; top:0; left:0; bottom:0; right:0; z-index:19; display:none;">
                    <div style="width:100%; height:100%; position:relative">
                        <div style="background:#000; opacity:0.4; width:100%; height:100%; top:0; right:0; left:0; bottom:0;"></div>
                        <div id="dialcontdivalt" class="sdwframecss" style="position:absolute; padding:8px; border-radius:0; top:0; left:0; right:0; bottom:0; margin:auto; min-width:250px; background:#fff; width:max-content;"></div>
                    </div>
                </div>

                <input id="idusrchat" type="hidden" />
                <input id="usrchat" type="hidden" />
                <input id="chatbtn" type="button" value="Pergunte à IA" onclick="SwchatIA(this)" style="position:fixed; z-index:5; background:#39bf85; border:solid thin #f0f0f0; color:#fff; bottom:10px; right:10px; padding:8px 14px; border-radius:20px 0 15px 20px; display:none" />

                <input type="submit" name="ctl00$buscabtn" value="Button" id="buscabtn" style="display:none" />
                <input type="hidden" name="ctl00$buscaHF" id="buscaHF" />
                <input type="hidden" name="ctl00$menuvHF" id="menuvHF" value="0#0;1#0;2#0;3#0;4#0;5#0;6#0;7#0;" />
                <input type="hidden" name="ctl00$menuHF" id="menuHF" value="3" />
                <input type="hidden" name="ctl00$frmHF" id="frmHF" />
                <input type="hidden" name="ctl00$idntHF" id="idntHF" value="58dbb4e8-ad8d-434d-8578-51707d2c261a#0" />
                <input type="hidden" name="ctl00$reqHF" id="reqHF" />
                <input type="hidden" name="ctl00$idHF" id="idHF" />
                <input type="hidden" name="ctl00$idchatHF" id="idchatHF" />
                <input type="hidden" name="ctl00$tlstHF" id="tlstHF" value="1" />
                <input type="hidden" name="ctl00$idmarcHF" id="idmarcHF" />
                <input type="hidden" name="ctl00$iddelHF" id="iddelHF" />
                <input type="hidden" name="ctl00$acptHF" id="acptHF" />
                <input type="hidden" name="ctl00$dataHF" id="dataHF" />
                <input type="hidden" name="ctl00$lgnHF" id="lgnHF" value="fdf12df233; Autenticar-me" />

                <input type="hidden" name="ctl00$idprpselHF" id="idprpselHF" />
                <input type="submit" name="ctl00$menubtn" value="Button" id="menubtn" style="display:none" />
                <input type="submit" name="ctl00$lgtbtn" value="" id="lgtbtn" style="display:none" />

                <input type="submit" name="ctl00$reqBtn" value="" id="reqBtn" style="display:none" />

                <!-- SignalR after full jQuery -->
                <script src="/Scripts/jquery.signalR-2.1.2.min.js"></script>
                <script src="/signalr/hubs"></script>
                <!-- IMPORTANT: Remove duplicate local jQuery include -->
                <!-- <script src="/Scripts/jquery.js"></script> -->

                <script type="text/javascript">
                    function showmenu(bool) {
                        var div = $get('menudiv'), auxmenu = $get('auxmenu');
                        if (!div || !auxmenu) return;
                        if (!bool) { div.style.width = "0px"; auxmenu.style.display = 'none'; div.style.display = "none"; }
                        else { div.style.display = ""; auxmenu.style.display = 'block'; div.style.width = "80%"; }
                    }
                    function SwchatIA(ths) {
                        if (!window.matchMedia("(max-width: 600px)").matches) {
                            opendivframe('../iabotform.aspx', 450, 600);
                            $("#shframe").css("width", "400px"); $("#shframe").css("left", ""); $("#shframe").css("top", "");
                        } else {
                            opendivframe('../iabotform.aspx', 100, 600);
                            $("#shframe").css("width", "100%"); $("#shframe").css("height", "100%"); $('#frame1').css("max-height", "");
                            $("#frame1").css("top", "20px"); $("#shframe").css("bottom", "0px"); $("#shframe").css("top", "0px");
                        }
                    }
                    function seltdmn(crtl) { var tr = crtl.parentNode; for (var i = 0; i < 3; i++) { tr.cells[i].style.color = i != crtl.cellIndex ? '' : 'gold'; } }
                    function opendirmenu(p, kq) { var qy = document.location.search; window.location.replace(p + (kq ? qy : "")); }
                    function subchat(crtl) { if (!Validate(crtl, $get('frmp2'))) return; usrup(); schat(crtl); }
                    function usrup() {
                        var idchatHF = document.getElementById('idchatHF');
                        idchatHF.value = idchatHF.value + '#' + $get('nomechat_9_input').value + '#' + $get('contactochat_9_input').value + '#' + $get('emailchat_9_input').value;
                        $('#usrchat').val(idchatHF.value);
                    }
                    function schat(crtl) {
                        var idchatHF = document.getElementById('idchatHF');
                        if (idchatHF.value.split('#').length < 3) {
                            $get('chatufrm').style.display = '';
                            $get('chattbwt').style.display = 'none';
                        }
                        else {
                            $get('chatufrm').style.display = 'none';
                            $get('chattbwt').style.display = '';
                            starthub();
                        }
                    }
                    var chatHub = $.connection.chatHub;
                    function starthub() {
                        var chatHub = $.connection.chatHub;
                        $.connection.hub.start().done(function () {
                            registerEvents(chatHub);
                        });
                    }
                    chatHub.client.onNewUserConnected = function (id, name, userid) { }
                    chatHub.client.onUserDisconnected = function (id, userName) { }
                    function registerClientMethods(chatHub) {
                        chatHub.client.onConnected = function (id, userName, userid, allUsers, messages) {
                            var ctrId = 'private_' + id;
                            if ($('#' + ctrId).length > 0) return;
                        }
                    }
                    chatHub.client.sendPrivateMessage = function (windowId, fromUserName, chatTitle, message, idft) {
                        var idchatHF = document.getElementById('idchatHF');
                        var ctrId = 'private_' + windowId;
                        var currentuserid = idchatHF.value.split('#')[0];
                        if ($('#' + ctrId).length == 0) {
                            createPrivateChatWindow(chatHub, windowId, ctrId, fromUserName, chatTitle);
                        }
                        var tb = $get('tb' + ctrId);
                        var r = tb.insertRow(-1);
                        var div = document.createElement('div');
                        var c = r.insertCell(-1); c.colSpan = "2";
                        div.className = currentuserid == idft ? "mediv" : "otherdiv";
                        div.innerHTML = message + "<span style='bottom:3px; right:12px; position:absolute; font-size:9px'>" + (currentuserid == idft ? "Eu" : fromUserName) + " " + new Date().format('d-m-yy h:m:s'); +"</span>";
                        c.appendChild(div);
                        c.style.height = div.getBoundingClientRect().height + 10 + "px";
                        c.style.position = "relative";
                        $get(ctrId).style.height = tb.parentNode.getBoundingClientRect().height + 61 + "px";
                        tb.parentNode.scrollTop = tb.parentNode.scrollHeight;
                    }
                    function registerEvents(chatHub) {
                        var idchatHF = document.getElementById('idchatHF');
                        var UserName = idchatHF.value.split('#')[1];
                        var UserID = idchatHF.value.split('#')[0];
                        chatHub.server.connect(UserName, UserID);
                    }
                    function createPrivateChatWindow(chatHub, id, ctrId, userName, chatTitle) {
                        opnfrm('frmp3', null);
                        $('#frmp3').append('<div id="' + ctrId + '" style="height:100%; width:100%; background:#fff; position:relative;"><table style="width:95%; position:absolute; top:0; bottom:5px; left:0; right:0; margin:auto;"><tbody><tr><td colspan="2"><div style="overflow:auto; width:100%; height:auto;"><table id="tb' + ctrId + '" style="width:100%"></table></div></td></tr></tbody><tfoot><tr><td style="height:50px; position:relative;"><textarea id="txt' + ctrId + '" class="txtbxcss" style="width:100%; border:thin solid #c0c0c0; border-radius:5px; height:50px; overflow:auto;"></textarea><div id="typing_' + ctrId + '" style="width:16px; height:16px; display:none; position:absolute; right:14px; top:0; bottom:0; margin:auto;"><img height="20" src="../resources/pencil.gif" /></div></td><td id="send' + ctrId + '" style="cursor:pointer; width:30px; background:url(\'../resources/send.png\') no-repeat 50% 50%"></td></tr></tfoot></table></div>');
                        $("#send" + ctrId).click(function () { if ($.trim($("#txt" + ctrId).val()) == "") return; chatHub.server.sendPrivateMessage(id, $("#txt" + ctrId).val()); $("#txt" + ctrId).val(''); });
                    }
                    var TypingFlag = true;
                    function ResetTypingFlag() { TypingFlag = true; }
                    chatHub.client.ReceiveTypingRequest = function (userId) {
                        var ctrId = 'private_' + userId;
                        if ($('#txt' + ctrId).length > 0) {
                            jQuery('#typing_' + ctrId).show();
                            jQuery('#typing_' + ctrId).delay(6000).fadeOut("slow");
                        }
                    }

                    function showqest(q, y, n, yfn, nfn, ic, b) {
                        var htl = '<div style="min-height:10px; width:auto; height:auto; font-size:13px; font-family:ebrima; overflow:hidden;">' +
                            (ic != null ? '<div style="background:#f0f0f0; width:100%; min-height:42px"><img src="../resources/' + ic + '.png" /></div>' : '') +
                            '<div style="min-height:30px">' + q + '</div>' +
                            '<div style="height:18px"><div style="overflow:hidden; min-width:10px; float:right">' +
                            (y != null ? '<input id="ybtnd" type="button" class="diagbtncss" value="' + y + '" />' : '') +
                            (n != null ? '<input id="nbtnd" class="diagbtncss" type="button" style="margin-left:10px;" value="' + n + '" />' : '') +
                            '</div></div></div>';
                        dialshow(htl);
                        $('#ybtnd').click(function () { if (yfn != null) yfn(); $get('dilgdiv').style.display = "none"; });
                        $('#nbtnd').click(function () { if (nfn != null) nfn(); $get('dilgdiv').style.display = "none"; });
                    }
                    function showqestalt(q, y, n, yfn, nfn, ic, b) {
                        var htl = '<div style="min-height:10px; width:auto; height:auto; font-size:13px; font-family:ebrima; overflow:hidden;">' +
                            (ic != null ? '<div style="background:#f0f0f0; width:100%; min-height:42px"><img src="../resources/' + ic + '.png" /></div>' : '') +
                            '<div style="min-height:30px">' + q + '</div>' +
                            '<div style="height:18px"><div style="overflow:hidden; min-width:10px; float:right">' +
                            (y != null ? '<input id="ybtnd" type="button" class="diagbtncss" value="' + y + '" />' : '') +
                            (n != null ? '<input id="nbtnd" class="diagbtncss" type="button" style="margin-left:10px;" value="' + n + '" />' : '') +
                            '</div></div></div>';
                        dialshowalt(htl);
                        $('#ybtnd').click(function () { if (yfn != null) yfn(); $get('dilgdivalt').style.display = "none"; });
                        $('#nbtnd').click(function () { if (nfn != null) nfn(); $get('dilgdivalt').style.display = "none"; });
                    }
                    function dialshow(htl, ths) {
                        $get('dilgdiv').style.display = "";
                        $get('dialcontdiv').innerHTML = htl;
                        $get('dialcontdiv').style.height = $get('dialcontdiv').firstChild.getBoundingClientRect().height + 15 + "px";
                    }
                    function dialshowalt(htl, ths) {
                        $get('dilgdivalt').style.display = "";
                        $get('dialcontdivalt').innerHTML = htl;
                        $get('dialcontdivalt').style.height = $get('dialcontdivalt').firstChild.getBoundingClientRect().height + 15 + "px";
                    }
                    function okck() {
                        var acptHF = document.getElementById('acptHF');
                        PageMethods.set_path('/home.aspx');
                        PageMethods.okcksv(onSucess, onError);
                        function onSucess(result) {
                            if (result.indexOf("sucesso") > -1) { $get('acptdiv').parentNode.style.display = 'none'; acptHF.value = "1"; }
                        }
                        function onError(result) { alert(result); }
                    }
                    function loadfrm() {
                        $('#lgn').html($('[id="lgnHF"]').val()
                            .replace('rere12t434;', '<i class="fa-solid fa-right-from-bracket fa-rotate-180"></i>')
                            .replace('fdf12df233;', '<i class="fa-solid fa-right-to-bracket"></i>'));
                        loadchildfrm();
                        if (window.location.pathname.indexOf('/procs') == -1) {
                            var host = document.getElementById('container') || document.body;
                            host.classList.add('is-ready');
                            host.classList.remove('is-hidden');
                        }
                    }
                    function chklg(fn) {
                        var idHF = document.getElementById('idHF');
                        if (idHF.value != "") { fn(); }
                        else { openmenu(this, 0, function () { opnfrm('frm1', function () { Form1Cn(1); }) }); }
                    }
                    function openmenu(crtl, index, fn) {
                        if (!crtl.disabled) {
                            showmenu(false);
                            var menuHF = document.getElementById('menuHF');
                            menuHF.value = index;
                        }
                        updatemenu();
                        if (fn != null) { var i = fn(); }
                    }
                    function updatemenu() {
                        var menuHF = document.getElementById('menuHF');
                        var ls = $get('menus') ? $get('menus').getElementsByTagName('a') : [];
                        for (var i = 0; i < ls.length; i++) {
                            var a = ls[i];
                            a.style.fontWeight = (parseInt(menuHF.value) == i) ? 'bold' : 'normal';
                        }
                    }
                    function opnfrm(frm, fn) {
                        for (var i = 2; i <= 3; i++) { $get('frmp' + i).style.display = 'none'; }
                        var frmHF = document.getElementById('frmHF');
                        frmHF.value = frm;
                        $get(frm).style.display = "";
                        if (fn != null) fn();
                    }
                    var closest = function (el, fn) { return el && (fn(el) ? el : closest(el.parentNode, fn)); }
                    function closest1(el, fn) { var bol = el && (fn(el) ? el : closest(el.parentNode, fn)); }
                    function lgot() { var lgtbtn = $("[id$=lgtbtn]").get(0); lgtbtn.click(); }
                    function closefrdivonly(fn) { $get('divframe').style.display = "none"; $get('frame1').src = ""; if (fn != null) { fn(); } }
                    function opendivframe(url, w, h) {
                        $get('shframe').style.height = h + 'px'; $get('shframe').style.width = w + '%'; $get('shframe').style.background = '#fff'; $get('frame1').style.top = '20px'; $get('divframe').style.display = ""; $get('frame1').style.height = h + 'px'; $get('frame1').src = url;
                        $("#shframe").css("width", "100%"); $("#shframe").css("left", "0px"); $("#shframe").css("top", "0px");
                        $get('frame1').style.maxHeight = (h - 20) + 'px';
                    }
                    function Close() { $get('divframe').style.display = "none"; $get('frame1').src = ""; }
                    function dloadreq(v) { var reqHF = document.getElementById('reqHF'); reqHF.value = v; var reqBtn = document.getElementById('reqBtn'); reqBtn.click(); }
                    function dloadcomp(v) { var idmarcHF = document.getElementById('idmarcHF'); idmarcHF.value = v; var compBtn = document.getElementById('compBtn'); compBtn.click(); }
                    function lockdiv(val, crtl) {  if (!val) { setTimeout(() => { $get('blockdiv').style.display = 'none'; }, 1000); return; } $get('blockdiv').style.display = ''; }
                    function cgetqr(qr) {
                        var qy = document.location.search; var res = "";
                        if (qy.split('?').length >= 2) {
                            var qy1 = qy.split('?')[1];
                            var i = 0; var hs = false;
                            while (i < qy1.split('&').length && !hs) {
                                if ((qy1.split('&')[i]).indexOf(qr + '\=') > -1) { res = qy1.split('&')[i]; hs = true; }
                                i++;
                            }
                        }
                        return decodeURIComponent(res != "" && res.split("=").length > 1 ? res.split("=")[1] : "");
                    }
                    function remqr(qr, qy1) {
                        var i = 0; var hs = false; var res = "";
                        var qy2 = qy1.split('&');
                        while (!hs && i < qy2.length) {
                            if ((qy2[i]).indexOf(qr + '\=') > -1) { qy2.splice(i, 1); hs = true; }
                            i++;
                        }
                        return decodeURIComponent(qy2.join('\&'));
                    }
                    function xmlval(xml) { return xml.length > 0 && xml[0].childNodes.length > 0 ? xml[0].childNodes[0].nodeValue : ""; }
                    function openMenu(ths) {
                        if ($(ths).find("i").eq(0).attr("class") != "fa-solid fa-bars") { closeMenu(); $(".screen1").hide(); $(ths).find("i").eq(0).attr("class", "fa-solid fa-bars"); return false; }
                        else { $(".screen1").show(); $(ths).find("i").eq(0).attr("class", "fa-solid fa-xmark"); }
                    }
                    function closeMenu() {
                        $('div.burger').removeClass('open');
                        $('div.x').removeClass('rotate45').addClass('rotate30');
                        $('div.z').removeClass('rotate135').addClass('rotate150');
                        $('div.circle').removeClass('expand');
                        $('.menu li').removeClass('animate');
                        setTimeout(function () { $('div.x').removeClass('rotate30'); $('div.z').removeClass('rotate150'); }, 50);
                        setTimeout(function () { $('div.y').show(); $('div.x, div.y, div.z').removeClass('collapse'); }, 70);
                    }
                    function getqr(qr) {
                        var qy = document.location.search; var res = "";
                        if (qy.split('?').length >= 2) {
                            var qy1 = qy.split('?')[1];
                            var i = 0; var hs = false;
                            while (i < qy1.split('&').length && !hs) {
                                if ((qy1.split('&')[i]).indexOf(qr + '\=') > -1) { res = qy1.split('&')[i]; hs = true; }
                                i++;
                            }
                        }
                        return decodeURIComponent(res);
                    }

                    // Reveal immediately for pages that don't use the /procs iframe flow.
                    (function () {
                        var isProcs = window.location.pathname.toLowerCase().indexOf('/procs') !== -1;
                        if (!isProcs) {
                            var host = document.getElementById('container') || document.body;
                            host.classList.remove('is-hidden');
                            host.classList.add('is-ready');
                        }
                    })();
                </script>
            
</div>

        <input type="submit" name="ctl00$compBtn" value="" id="compBtn" style="display:none" />
        <input type="submit" name="ctl00$dwnrpBtn" value="" id="dwnrpBtn" style="display:none;" />
    
 <script>loadfrm();;</script></form>
</body>
</html>
