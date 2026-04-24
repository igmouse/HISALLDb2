// ************************************************************************ //
// The types declared in this file were generated from data read from the
// WSDL File described below:
// WSDL     : http://ucws.nhso.go.th/ucwstokenp1/UCWSTokenP1?wsdl
//  >Import : http://ucws.nhso.go.th/ucwstokenp1/UCWSTokenP1?wsdl>0
//  >Import : http://ucws.nhso.go.th:80/ucwstokenp1/UCWSTokenP1?xsd=1
// Encoding : UTF-8
// Version  : 1.0
// (9/8/2017 11:14:52 - - $Rev: 86412 $)
// ************************************************************************ //

unit UCWSTokenP11;

interface

uses InvokeRegistry, SOAPHTTPClient, Types, XSBuiltIns;

const
  IS_OPTN = $0001;
  IS_UNQL = $0008;


type

  // ************************************************************************ //
  // The following types, referred to in the WSDL document are not being represented
  // in this file. They are either aliases[@] of other types represented or were referred
  // to but never[!] declared in the document. The types from the latter category
  // typically map to predefined/known XML or Embarcadero types; however, they could also 
  // indicate incorrect WSDL documents that failed to declare or import a schema type.
  // ************************************************************************ //
  // !:dateTime        - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:string          - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:int             - "http://www.w3.org/2001/XMLSchema"[Gbl]

  nhsoDataSetC1        = class;                 { "http://tokenws.ucws.nhso.go.th/"[GblCplx] }



  // ************************************************************************ //
  // XML       : nhsoDataSetC1, global, <complexType>
  // Namespace : http://tokenws.ucws.nhso.go.th/
  // ************************************************************************ //
  nhsoDataSetC1 = class(TRemotable)
  private
    Fbirthdate: string;
    Fbirthdate_Specified: boolean;
    Fcardid: string;
    Fcardid_Specified: boolean;
    Fchat: string;
    Fchat_Specified: boolean;
    Fcount_select: Integer;
    Fexpdate: string;
    Fexpdate_Specified: boolean;
    Ffname: string;
    Ffname_Specified: boolean;
    Fhmain: string;
    Fhmain_Specified: boolean;
    Fhmain_name: string;
    Fhmain_name_Specified: boolean;
    Fhmain_op: string;
    Fhmain_op_Specified: boolean;
    Fhmain_op_name: string;
    Fhmain_op_name_Specified: boolean;
    Fhsub: string;
    Fhsub_Specified: boolean;
    Fhsub_name: string;
    Fhsub_name_Specified: boolean;
    Flname: string;
    Flname_Specified: boolean;
    Fmaininscl: string;
    Fmaininscl_Specified: boolean;
    Fmaininscl_main: string;
    Fmaininscl_main_Specified: boolean;
    Fmaininscl_name: string;
    Fmaininscl_name_Specified: boolean;
    Fmastercup_id: string;
    Fmastercup_id_Specified: boolean;
    Fnation: string;
    Fnation_Specified: boolean;
    Fnew_date_register: TXSDateTime;
    Fnew_date_register_Specified: boolean;
    Fnew_expdate: string;
    Fnew_expdate_Specified: boolean;
    Fnew_hmain: string;
    Fnew_hmain_Specified: boolean;
    Fnew_hmain_name: string;
    Fnew_hmain_name_Specified: boolean;
    Fnew_hmain_op: string;
    Fnew_hmain_op_Specified: boolean;
    Fnew_hmain_op_name: string;
    Fnew_hmain_op_name_Specified: boolean;
    Fnew_hsub: string;
    Fnew_hsub_Specified: boolean;
    Fnew_hsub_name: string;
    Fnew_hsub_name_Specified: boolean;
    Fnew_maininscl: string;
    Fnew_maininscl_Specified: boolean;
    Fnew_maininscl_name: string;
    Fnew_maininscl_name_Specified: boolean;
    Fnew_mastercup_id: string;
    Fnew_mastercup_id_Specified: boolean;
    Fnew_paid_model: string;
    Fnew_paid_model_Specified: boolean;
    Fnew_purchaseprovince: string;
    Fnew_purchaseprovince_Specified: boolean;
    Fnew_purchaseprovince_name: string;
    Fnew_purchaseprovince_name_Specified: boolean;
    Fnew_staffname: string;
    Fnew_staffname_Specified: boolean;
    Fnew_startdate: string;
    Fnew_startdate_Specified: boolean;
    Fnew_subinscl: string;
    Fnew_subinscl_Specified: boolean;
    Fnew_subinscl_name: string;
    Fnew_subinscl_name_Specified: boolean;
    Fnew_type_register: string;
    Fnew_type_register_Specified: boolean;
    Fnew_type_register_desc: string;
    Fnew_type_register_desc_Specified: boolean;
    Fpaid_model: string;
    Fpaid_model_Specified: boolean;
    Fperson_id: string;
    Fperson_id_Specified: boolean;
    Fprimary_amphur_name: string;
    Fprimary_amphur_name_Specified: boolean;
    Fprimary_moo: string;
    Fprimary_moo_Specified: boolean;
    Fprimary_mooban_name: string;
    Fprimary_mooban_name_Specified: boolean;
    Fprimary_province_name: string;
    Fprimary_province_name_Specified: boolean;
    Fprimary_tumbon_name: string;
    Fprimary_tumbon_name_Specified: boolean;
    Fprimaryprovince: string;
    Fprimaryprovince_Specified: boolean;
    Fpurchaseprovince: string;
    Fpurchaseprovince_Specified: boolean;
    Fpurchaseprovince_name: string;
    Fpurchaseprovince_name_Specified: boolean;
    Fsex: string;
    Fsex_Specified: boolean;
    Fstartdate: string;
    Fstartdate_Specified: boolean;
    Fstartdate_sss: string;
    Fstartdate_sss_Specified: boolean;
    Fstatus: string;
    Fstatus_Specified: boolean;
    Fstatus_desc: string;
    Fstatus_desc_Specified: boolean;
    Fsubinscl: string;
    Fsubinscl_Specified: boolean;
    Fsubinscl_name: string;
    Fsubinscl_name_Specified: boolean;
    Ftitle: string;
    Ftitle_Specified: boolean;
    Ftitle_name: string;
    Ftitle_name_Specified: boolean;
    Fws_data_source: string;
    Fws_data_source_Specified: boolean;
    Fws_date_request: TXSDateTime;
    Fws_date_request_Specified: boolean;
    Fws_status: string;
    Fws_status_Specified: boolean;
    Fws_status_desc: string;
    Fws_status_desc_Specified: boolean;
    Fwsid: string;
    Fwsid_Specified: boolean;
    Fwsid_batch: string;
    Fwsid_batch_Specified: boolean;
    procedure Setbirthdate(Index: Integer; const Astring: string);
    function  birthdate_Specified(Index: Integer): boolean;
    procedure Setcardid(Index: Integer; const Astring: string);
    function  cardid_Specified(Index: Integer): boolean;
    procedure Setchat(Index: Integer; const Astring: string);
    function  chat_Specified(Index: Integer): boolean;
    procedure Setexpdate(Index: Integer; const Astring: string);
    function  expdate_Specified(Index: Integer): boolean;
    procedure Setfname(Index: Integer; const Astring: string);
    function  fname_Specified(Index: Integer): boolean;
    procedure Sethmain(Index: Integer; const Astring: string);
    function  hmain_Specified(Index: Integer): boolean;
    procedure Sethmain_name(Index: Integer; const Astring: string);
    function  hmain_name_Specified(Index: Integer): boolean;
    procedure Sethmain_op(Index: Integer; const Astring: string);
    function  hmain_op_Specified(Index: Integer): boolean;
    procedure Sethmain_op_name(Index: Integer; const Astring: string);
    function  hmain_op_name_Specified(Index: Integer): boolean;
    procedure Sethsub(Index: Integer; const Astring: string);
    function  hsub_Specified(Index: Integer): boolean;
    procedure Sethsub_name(Index: Integer; const Astring: string);
    function  hsub_name_Specified(Index: Integer): boolean;
    procedure Setlname(Index: Integer; const Astring: string);
    function  lname_Specified(Index: Integer): boolean;
    procedure Setmaininscl(Index: Integer; const Astring: string);
    function  maininscl_Specified(Index: Integer): boolean;
    procedure Setmaininscl_main(Index: Integer; const Astring: string);
    function  maininscl_main_Specified(Index: Integer): boolean;
    procedure Setmaininscl_name(Index: Integer; const Astring: string);
    function  maininscl_name_Specified(Index: Integer): boolean;
    procedure Setmastercup_id(Index: Integer; const Astring: string);
    function  mastercup_id_Specified(Index: Integer): boolean;
    procedure Setnation(Index: Integer; const Astring: string);
    function  nation_Specified(Index: Integer): boolean;
    procedure Setnew_date_register(Index: Integer; const ATXSDateTime: TXSDateTime);
    function  new_date_register_Specified(Index: Integer): boolean;
    procedure Setnew_expdate(Index: Integer; const Astring: string);
    function  new_expdate_Specified(Index: Integer): boolean;
    procedure Setnew_hmain(Index: Integer; const Astring: string);
    function  new_hmain_Specified(Index: Integer): boolean;
    procedure Setnew_hmain_name(Index: Integer; const Astring: string);
    function  new_hmain_name_Specified(Index: Integer): boolean;
    procedure Setnew_hmain_op(Index: Integer; const Astring: string);
    function  new_hmain_op_Specified(Index: Integer): boolean;
    procedure Setnew_hmain_op_name(Index: Integer; const Astring: string);
    function  new_hmain_op_name_Specified(Index: Integer): boolean;
    procedure Setnew_hsub(Index: Integer; const Astring: string);
    function  new_hsub_Specified(Index: Integer): boolean;
    procedure Setnew_hsub_name(Index: Integer; const Astring: string);
    function  new_hsub_name_Specified(Index: Integer): boolean;
    procedure Setnew_maininscl(Index: Integer; const Astring: string);
    function  new_maininscl_Specified(Index: Integer): boolean;
    procedure Setnew_maininscl_name(Index: Integer; const Astring: string);
    function  new_maininscl_name_Specified(Index: Integer): boolean;
    procedure Setnew_mastercup_id(Index: Integer; const Astring: string);
    function  new_mastercup_id_Specified(Index: Integer): boolean;
    procedure Setnew_paid_model(Index: Integer; const Astring: string);
    function  new_paid_model_Specified(Index: Integer): boolean;
    procedure Setnew_purchaseprovince(Index: Integer; const Astring: string);
    function  new_purchaseprovince_Specified(Index: Integer): boolean;
    procedure Setnew_purchaseprovince_name(Index: Integer; const Astring: string);
    function  new_purchaseprovince_name_Specified(Index: Integer): boolean;
    procedure Setnew_staffname(Index: Integer; const Astring: string);
    function  new_staffname_Specified(Index: Integer): boolean;
    procedure Setnew_startdate(Index: Integer; const Astring: string);
    function  new_startdate_Specified(Index: Integer): boolean;
    procedure Setnew_subinscl(Index: Integer; const Astring: string);
    function  new_subinscl_Specified(Index: Integer): boolean;
    procedure Setnew_subinscl_name(Index: Integer; const Astring: string);
    function  new_subinscl_name_Specified(Index: Integer): boolean;
    procedure Setnew_type_register(Index: Integer; const Astring: string);
    function  new_type_register_Specified(Index: Integer): boolean;
    procedure Setnew_type_register_desc(Index: Integer; const Astring: string);
    function  new_type_register_desc_Specified(Index: Integer): boolean;
    procedure Setpaid_model(Index: Integer; const Astring: string);
    function  paid_model_Specified(Index: Integer): boolean;
    procedure Setperson_id(Index: Integer; const Astring: string);
    function  person_id_Specified(Index: Integer): boolean;
    procedure Setprimary_amphur_name(Index: Integer; const Astring: string);
    function  primary_amphur_name_Specified(Index: Integer): boolean;
    procedure Setprimary_moo(Index: Integer; const Astring: string);
    function  primary_moo_Specified(Index: Integer): boolean;
    procedure Setprimary_mooban_name(Index: Integer; const Astring: string);
    function  primary_mooban_name_Specified(Index: Integer): boolean;
    procedure Setprimary_province_name(Index: Integer; const Astring: string);
    function  primary_province_name_Specified(Index: Integer): boolean;
    procedure Setprimary_tumbon_name(Index: Integer; const Astring: string);
    function  primary_tumbon_name_Specified(Index: Integer): boolean;
    procedure Setprimaryprovince(Index: Integer; const Astring: string);
    function  primaryprovince_Specified(Index: Integer): boolean;
    procedure Setpurchaseprovince(Index: Integer; const Astring: string);
    function  purchaseprovince_Specified(Index: Integer): boolean;
    procedure Setpurchaseprovince_name(Index: Integer; const Astring: string);
    function  purchaseprovince_name_Specified(Index: Integer): boolean;
    procedure Setsex(Index: Integer; const Astring: string);
    function  sex_Specified(Index: Integer): boolean;
    procedure Setstartdate(Index: Integer; const Astring: string);
    function  startdate_Specified(Index: Integer): boolean;
    procedure Setstartdate_sss(Index: Integer; const Astring: string);
    function  startdate_sss_Specified(Index: Integer): boolean;
    procedure Setstatus(Index: Integer; const Astring: string);
    function  status_Specified(Index: Integer): boolean;
    procedure Setstatus_desc(Index: Integer; const Astring: string);
    function  status_desc_Specified(Index: Integer): boolean;
    procedure Setsubinscl(Index: Integer; const Astring: string);
    function  subinscl_Specified(Index: Integer): boolean;
    procedure Setsubinscl_name(Index: Integer; const Astring: string);
    function  subinscl_name_Specified(Index: Integer): boolean;
    procedure Settitle(Index: Integer; const Astring: string);
    function  title_Specified(Index: Integer): boolean;
    procedure Settitle_name(Index: Integer; const Astring: string);
    function  title_name_Specified(Index: Integer): boolean;
    procedure Setws_data_source(Index: Integer; const Astring: string);
    function  ws_data_source_Specified(Index: Integer): boolean;
    procedure Setws_date_request(Index: Integer; const ATXSDateTime: TXSDateTime);
    function  ws_date_request_Specified(Index: Integer): boolean;
    procedure Setws_status(Index: Integer; const Astring: string);
    function  ws_status_Specified(Index: Integer): boolean;
    procedure Setws_status_desc(Index: Integer; const Astring: string);
    function  ws_status_desc_Specified(Index: Integer): boolean;
    procedure Setwsid(Index: Integer; const Astring: string);
    function  wsid_Specified(Index: Integer): boolean;
    procedure Setwsid_batch(Index: Integer; const Astring: string);
    function  wsid_batch_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property birthdate:                 string       Index (IS_OPTN or IS_UNQL) read Fbirthdate write Setbirthdate stored birthdate_Specified;
    property cardid:                    string       Index (IS_OPTN or IS_UNQL) read Fcardid write Setcardid stored cardid_Specified;
    property chat:                      string       Index (IS_OPTN or IS_UNQL) read Fchat write Setchat stored chat_Specified;
    property count_select:              Integer      Index (IS_UNQL) read Fcount_select write Fcount_select;
    property expdate:                   string       Index (IS_OPTN or IS_UNQL) read Fexpdate write Setexpdate stored expdate_Specified;
    property fname:                     string       Index (IS_OPTN or IS_UNQL) read Ffname write Setfname stored fname_Specified;
    property hmain:                     string       Index (IS_OPTN or IS_UNQL) read Fhmain write Sethmain stored hmain_Specified;
    property hmain_name:                string       Index (IS_OPTN or IS_UNQL) read Fhmain_name write Sethmain_name stored hmain_name_Specified;
    property hmain_op:                  string       Index (IS_OPTN or IS_UNQL) read Fhmain_op write Sethmain_op stored hmain_op_Specified;
    property hmain_op_name:             string       Index (IS_OPTN or IS_UNQL) read Fhmain_op_name write Sethmain_op_name stored hmain_op_name_Specified;
    property hsub:                      string       Index (IS_OPTN or IS_UNQL) read Fhsub write Sethsub stored hsub_Specified;
    property hsub_name:                 string       Index (IS_OPTN or IS_UNQL) read Fhsub_name write Sethsub_name stored hsub_name_Specified;
    property lname:                     string       Index (IS_OPTN or IS_UNQL) read Flname write Setlname stored lname_Specified;
    property maininscl:                 string       Index (IS_OPTN or IS_UNQL) read Fmaininscl write Setmaininscl stored maininscl_Specified;
    property maininscl_main:            string       Index (IS_OPTN or IS_UNQL) read Fmaininscl_main write Setmaininscl_main stored maininscl_main_Specified;
    property maininscl_name:            string       Index (IS_OPTN or IS_UNQL) read Fmaininscl_name write Setmaininscl_name stored maininscl_name_Specified;
    property mastercup_id:              string       Index (IS_OPTN or IS_UNQL) read Fmastercup_id write Setmastercup_id stored mastercup_id_Specified;
    property nation:                    string       Index (IS_OPTN or IS_UNQL) read Fnation write Setnation stored nation_Specified;
    property new_date_register:         TXSDateTime  Index (IS_OPTN or IS_UNQL) read Fnew_date_register write Setnew_date_register stored new_date_register_Specified;
    property new_expdate:               string       Index (IS_OPTN or IS_UNQL) read Fnew_expdate write Setnew_expdate stored new_expdate_Specified;
    property new_hmain:                 string       Index (IS_OPTN or IS_UNQL) read Fnew_hmain write Setnew_hmain stored new_hmain_Specified;
    property new_hmain_name:            string       Index (IS_OPTN or IS_UNQL) read Fnew_hmain_name write Setnew_hmain_name stored new_hmain_name_Specified;
    property new_hmain_op:              string       Index (IS_OPTN or IS_UNQL) read Fnew_hmain_op write Setnew_hmain_op stored new_hmain_op_Specified;
    property new_hmain_op_name:         string       Index (IS_OPTN or IS_UNQL) read Fnew_hmain_op_name write Setnew_hmain_op_name stored new_hmain_op_name_Specified;
    property new_hsub:                  string       Index (IS_OPTN or IS_UNQL) read Fnew_hsub write Setnew_hsub stored new_hsub_Specified;
    property new_hsub_name:             string       Index (IS_OPTN or IS_UNQL) read Fnew_hsub_name write Setnew_hsub_name stored new_hsub_name_Specified;
    property new_maininscl:             string       Index (IS_OPTN or IS_UNQL) read Fnew_maininscl write Setnew_maininscl stored new_maininscl_Specified;
    property new_maininscl_name:        string       Index (IS_OPTN or IS_UNQL) read Fnew_maininscl_name write Setnew_maininscl_name stored new_maininscl_name_Specified;
    property new_mastercup_id:          string       Index (IS_OPTN or IS_UNQL) read Fnew_mastercup_id write Setnew_mastercup_id stored new_mastercup_id_Specified;
    property new_paid_model:            string       Index (IS_OPTN or IS_UNQL) read Fnew_paid_model write Setnew_paid_model stored new_paid_model_Specified;
    property new_purchaseprovince:      string       Index (IS_OPTN or IS_UNQL) read Fnew_purchaseprovince write Setnew_purchaseprovince stored new_purchaseprovince_Specified;
    property new_purchaseprovince_name: string       Index (IS_OPTN or IS_UNQL) read Fnew_purchaseprovince_name write Setnew_purchaseprovince_name stored new_purchaseprovince_name_Specified;
    property new_staffname:             string       Index (IS_OPTN or IS_UNQL) read Fnew_staffname write Setnew_staffname stored new_staffname_Specified;
    property new_startdate:             string       Index (IS_OPTN or IS_UNQL) read Fnew_startdate write Setnew_startdate stored new_startdate_Specified;
    property new_subinscl:              string       Index (IS_OPTN or IS_UNQL) read Fnew_subinscl write Setnew_subinscl stored new_subinscl_Specified;
    property new_subinscl_name:         string       Index (IS_OPTN or IS_UNQL) read Fnew_subinscl_name write Setnew_subinscl_name stored new_subinscl_name_Specified;
    property new_type_register:         string       Index (IS_OPTN or IS_UNQL) read Fnew_type_register write Setnew_type_register stored new_type_register_Specified;
    property new_type_register_desc:    string       Index (IS_OPTN or IS_UNQL) read Fnew_type_register_desc write Setnew_type_register_desc stored new_type_register_desc_Specified;
    property paid_model:                string       Index (IS_OPTN or IS_UNQL) read Fpaid_model write Setpaid_model stored paid_model_Specified;
    property person_id:                 string       Index (IS_OPTN or IS_UNQL) read Fperson_id write Setperson_id stored person_id_Specified;
    property primary_amphur_name:       string       Index (IS_OPTN or IS_UNQL) read Fprimary_amphur_name write Setprimary_amphur_name stored primary_amphur_name_Specified;
    property primary_moo:               string       Index (IS_OPTN or IS_UNQL) read Fprimary_moo write Setprimary_moo stored primary_moo_Specified;
    property primary_mooban_name:       string       Index (IS_OPTN or IS_UNQL) read Fprimary_mooban_name write Setprimary_mooban_name stored primary_mooban_name_Specified;
    property primary_province_name:     string       Index (IS_OPTN or IS_UNQL) read Fprimary_province_name write Setprimary_province_name stored primary_province_name_Specified;
    property primary_tumbon_name:       string       Index (IS_OPTN or IS_UNQL) read Fprimary_tumbon_name write Setprimary_tumbon_name stored primary_tumbon_name_Specified;
    property primaryprovince:           string       Index (IS_OPTN or IS_UNQL) read Fprimaryprovince write Setprimaryprovince stored primaryprovince_Specified;
    property purchaseprovince:          string       Index (IS_OPTN or IS_UNQL) read Fpurchaseprovince write Setpurchaseprovince stored purchaseprovince_Specified;
    property purchaseprovince_name:     string       Index (IS_OPTN or IS_UNQL) read Fpurchaseprovince_name write Setpurchaseprovince_name stored purchaseprovince_name_Specified;
    property sex:                       string       Index (IS_OPTN or IS_UNQL) read Fsex write Setsex stored sex_Specified;
    property startdate:                 string       Index (IS_OPTN or IS_UNQL) read Fstartdate write Setstartdate stored startdate_Specified;
    property startdate_sss:             string       Index (IS_OPTN or IS_UNQL) read Fstartdate_sss write Setstartdate_sss stored startdate_sss_Specified;
    property status:                    string       Index (IS_OPTN or IS_UNQL) read Fstatus write Setstatus stored status_Specified;
    property status_desc:               string       Index (IS_OPTN or IS_UNQL) read Fstatus_desc write Setstatus_desc stored status_desc_Specified;
    property subinscl:                  string       Index (IS_OPTN or IS_UNQL) read Fsubinscl write Setsubinscl stored subinscl_Specified;
    property subinscl_name:             string       Index (IS_OPTN or IS_UNQL) read Fsubinscl_name write Setsubinscl_name stored subinscl_name_Specified;
    property title:                     string       Index (IS_OPTN or IS_UNQL) read Ftitle write Settitle stored title_Specified;
    property title_name:                string       Index (IS_OPTN or IS_UNQL) read Ftitle_name write Settitle_name stored title_name_Specified;
    property ws_data_source:            string       Index (IS_OPTN or IS_UNQL) read Fws_data_source write Setws_data_source stored ws_data_source_Specified;
    property ws_date_request:           TXSDateTime  Index (IS_OPTN or IS_UNQL) read Fws_date_request write Setws_date_request stored ws_date_request_Specified;
    property ws_status:                 string       Index (IS_OPTN or IS_UNQL) read Fws_status write Setws_status stored ws_status_Specified;
    property ws_status_desc:            string       Index (IS_OPTN or IS_UNQL) read Fws_status_desc write Setws_status_desc stored ws_status_desc_Specified;
    property wsid:                      string       Index (IS_OPTN or IS_UNQL) read Fwsid write Setwsid stored wsid_Specified;
    property wsid_batch:                string       Index (IS_OPTN or IS_UNQL) read Fwsid_batch write Setwsid_batch stored wsid_batch_Specified;
  end;


  // ************************************************************************ //
  // Namespace : http://tokenws.ucws.nhso.go.th/
  // transport : http://schemas.xmlsoap.org/soap/http
  // style     : document
  // use       : literal
  // binding   : UCWSTokenP1PortBinding
  // service   : UCWSTokenP1
  // port      : UCWSTokenP1Port
  // URL       : http://ucws.nhso.go.th:80/ucwstokenp1/UCWSTokenP1
  // ************************************************************************ //
  UCWSTokenP1 = interface(IInvokable)
  ['{3A9CDFFF-2B82-51E6-70F8-8F46C15069F1}']
    function  searchCurrentByPID(const user_person_id: string; const smctoken: string; const person_id: string): nhsoDataSetC1; stdcall;
  end;

function GetUCWSTokenP1(UseWSDL: Boolean=System.False; Addr: string=''; HTTPRIO: THTTPRIO = nil): UCWSTokenP1;


implementation
  uses SysUtils;

function GetUCWSTokenP1(UseWSDL: Boolean; Addr: string; HTTPRIO: THTTPRIO): UCWSTokenP1;
const
  defWSDL = 'http://ucws.nhso.go.th/ucwstokenp1/UCWSTokenP1?wsdl';
  defURL  = 'http://ucws.nhso.go.th:80/ucwstokenp1/UCWSTokenP1';
  defSvc  = 'UCWSTokenP1';
  defPrt  = 'UCWSTokenP1Port';
var
  RIO: THTTPRIO;
begin
  Result := nil;
  if (Addr = '') then
  begin
    if UseWSDL then
      Addr := defWSDL
    else
      Addr := defURL;
  end;
  if HTTPRIO = nil then
    RIO := THTTPRIO.Create(nil)
  else
    RIO := HTTPRIO;
  try
    Result := (RIO as UCWSTokenP1);
    if UseWSDL then
    begin
      RIO.WSDLLocation := Addr;
      RIO.Service := defSvc;
      RIO.Port := defPrt;
    end else
      RIO.URL := Addr;
  finally
    if (Result = nil) and (HTTPRIO = nil) then
      RIO.Free;
  end;
end;


destructor nhsoDataSetC1.Destroy;
begin
  SysUtils.FreeAndNil(Fnew_date_register);
  SysUtils.FreeAndNil(Fws_date_request);
  inherited Destroy;
end;

procedure nhsoDataSetC1.Setbirthdate(Index: Integer; const Astring: string);
begin
  Fbirthdate := Astring;
  Fbirthdate_Specified := True;
end;

function nhsoDataSetC1.birthdate_Specified(Index: Integer): boolean;
begin
  Result := Fbirthdate_Specified;
end;

procedure nhsoDataSetC1.Setcardid(Index: Integer; const Astring: string);
begin
  Fcardid := Astring;
  Fcardid_Specified := True;
end;

function nhsoDataSetC1.cardid_Specified(Index: Integer): boolean;
begin
  Result := Fcardid_Specified;
end;

procedure nhsoDataSetC1.Setchat(Index: Integer; const Astring: string);
begin
  Fchat := Astring;
  Fchat_Specified := True;
end;

function nhsoDataSetC1.chat_Specified(Index: Integer): boolean;
begin
  Result := Fchat_Specified;
end;

procedure nhsoDataSetC1.Setexpdate(Index: Integer; const Astring: string);
begin
  Fexpdate := Astring;
  Fexpdate_Specified := True;
end;

function nhsoDataSetC1.expdate_Specified(Index: Integer): boolean;
begin
  Result := Fexpdate_Specified;
end;

procedure nhsoDataSetC1.Setfname(Index: Integer; const Astring: string);
begin
  Ffname := Astring;
  Ffname_Specified := True;
end;

function nhsoDataSetC1.fname_Specified(Index: Integer): boolean;
begin
  Result := Ffname_Specified;
end;

procedure nhsoDataSetC1.Sethmain(Index: Integer; const Astring: string);
begin
  Fhmain := Astring;
  Fhmain_Specified := True;
end;

function nhsoDataSetC1.hmain_Specified(Index: Integer): boolean;
begin
  Result := Fhmain_Specified;
end;

procedure nhsoDataSetC1.Sethmain_name(Index: Integer; const Astring: string);
begin
  Fhmain_name := Astring;
  Fhmain_name_Specified := True;
end;

function nhsoDataSetC1.hmain_name_Specified(Index: Integer): boolean;
begin
  Result := Fhmain_name_Specified;
end;

procedure nhsoDataSetC1.Sethmain_op(Index: Integer; const Astring: string);
begin
  Fhmain_op := Astring;
  Fhmain_op_Specified := True;
end;

function nhsoDataSetC1.hmain_op_Specified(Index: Integer): boolean;
begin
  Result := Fhmain_op_Specified;
end;

procedure nhsoDataSetC1.Sethmain_op_name(Index: Integer; const Astring: string);
begin
  Fhmain_op_name := Astring;
  Fhmain_op_name_Specified := True;
end;

function nhsoDataSetC1.hmain_op_name_Specified(Index: Integer): boolean;
begin
  Result := Fhmain_op_name_Specified;
end;

procedure nhsoDataSetC1.Sethsub(Index: Integer; const Astring: string);
begin
  Fhsub := Astring;
  Fhsub_Specified := True;
end;

function nhsoDataSetC1.hsub_Specified(Index: Integer): boolean;
begin
  Result := Fhsub_Specified;
end;

procedure nhsoDataSetC1.Sethsub_name(Index: Integer; const Astring: string);
begin
  Fhsub_name := Astring;
  Fhsub_name_Specified := True;
end;

function nhsoDataSetC1.hsub_name_Specified(Index: Integer): boolean;
begin
  Result := Fhsub_name_Specified;
end;

procedure nhsoDataSetC1.Setlname(Index: Integer; const Astring: string);
begin
  Flname := Astring;
  Flname_Specified := True;
end;

function nhsoDataSetC1.lname_Specified(Index: Integer): boolean;
begin
  Result := Flname_Specified;
end;

procedure nhsoDataSetC1.Setmaininscl(Index: Integer; const Astring: string);
begin
  Fmaininscl := Astring;
  Fmaininscl_Specified := True;
end;

function nhsoDataSetC1.maininscl_Specified(Index: Integer): boolean;
begin
  Result := Fmaininscl_Specified;
end;

procedure nhsoDataSetC1.Setmaininscl_main(Index: Integer; const Astring: string);
begin
  Fmaininscl_main := Astring;
  Fmaininscl_main_Specified := True;
end;

function nhsoDataSetC1.maininscl_main_Specified(Index: Integer): boolean;
begin
  Result := Fmaininscl_main_Specified;
end;

procedure nhsoDataSetC1.Setmaininscl_name(Index: Integer; const Astring: string);
begin
  Fmaininscl_name := Astring;
  Fmaininscl_name_Specified := True;
end;

function nhsoDataSetC1.maininscl_name_Specified(Index: Integer): boolean;
begin
  Result := Fmaininscl_name_Specified;
end;

procedure nhsoDataSetC1.Setmastercup_id(Index: Integer; const Astring: string);
begin
  Fmastercup_id := Astring;
  Fmastercup_id_Specified := True;
end;

function nhsoDataSetC1.mastercup_id_Specified(Index: Integer): boolean;
begin
  Result := Fmastercup_id_Specified;
end;

procedure nhsoDataSetC1.Setnation(Index: Integer; const Astring: string);
begin
  Fnation := Astring;
  Fnation_Specified := True;
end;

function nhsoDataSetC1.nation_Specified(Index: Integer): boolean;
begin
  Result := Fnation_Specified;
end;

procedure nhsoDataSetC1.Setnew_date_register(Index: Integer; const ATXSDateTime: TXSDateTime);
begin
  Fnew_date_register := ATXSDateTime;
  Fnew_date_register_Specified := True;
end;

function nhsoDataSetC1.new_date_register_Specified(Index: Integer): boolean;
begin
  Result := Fnew_date_register_Specified;
end;

procedure nhsoDataSetC1.Setnew_expdate(Index: Integer; const Astring: string);
begin
  Fnew_expdate := Astring;
  Fnew_expdate_Specified := True;
end;

function nhsoDataSetC1.new_expdate_Specified(Index: Integer): boolean;
begin
  Result := Fnew_expdate_Specified;
end;

procedure nhsoDataSetC1.Setnew_hmain(Index: Integer; const Astring: string);
begin
  Fnew_hmain := Astring;
  Fnew_hmain_Specified := True;
end;

function nhsoDataSetC1.new_hmain_Specified(Index: Integer): boolean;
begin
  Result := Fnew_hmain_Specified;
end;

procedure nhsoDataSetC1.Setnew_hmain_name(Index: Integer; const Astring: string);
begin
  Fnew_hmain_name := Astring;
  Fnew_hmain_name_Specified := True;
end;

function nhsoDataSetC1.new_hmain_name_Specified(Index: Integer): boolean;
begin
  Result := Fnew_hmain_name_Specified;
end;

procedure nhsoDataSetC1.Setnew_hmain_op(Index: Integer; const Astring: string);
begin
  Fnew_hmain_op := Astring;
  Fnew_hmain_op_Specified := True;
end;

function nhsoDataSetC1.new_hmain_op_Specified(Index: Integer): boolean;
begin
  Result := Fnew_hmain_op_Specified;
end;

procedure nhsoDataSetC1.Setnew_hmain_op_name(Index: Integer; const Astring: string);
begin
  Fnew_hmain_op_name := Astring;
  Fnew_hmain_op_name_Specified := True;
end;

function nhsoDataSetC1.new_hmain_op_name_Specified(Index: Integer): boolean;
begin
  Result := Fnew_hmain_op_name_Specified;
end;

procedure nhsoDataSetC1.Setnew_hsub(Index: Integer; const Astring: string);
begin
  Fnew_hsub := Astring;
  Fnew_hsub_Specified := True;
end;

function nhsoDataSetC1.new_hsub_Specified(Index: Integer): boolean;
begin
  Result := Fnew_hsub_Specified;
end;

procedure nhsoDataSetC1.Setnew_hsub_name(Index: Integer; const Astring: string);
begin
  Fnew_hsub_name := Astring;
  Fnew_hsub_name_Specified := True;
end;

function nhsoDataSetC1.new_hsub_name_Specified(Index: Integer): boolean;
begin
  Result := Fnew_hsub_name_Specified;
end;

procedure nhsoDataSetC1.Setnew_maininscl(Index: Integer; const Astring: string);
begin
  Fnew_maininscl := Astring;
  Fnew_maininscl_Specified := True;
end;

function nhsoDataSetC1.new_maininscl_Specified(Index: Integer): boolean;
begin
  Result := Fnew_maininscl_Specified;
end;

procedure nhsoDataSetC1.Setnew_maininscl_name(Index: Integer; const Astring: string);
begin
  Fnew_maininscl_name := Astring;
  Fnew_maininscl_name_Specified := True;
end;

function nhsoDataSetC1.new_maininscl_name_Specified(Index: Integer): boolean;
begin
  Result := Fnew_maininscl_name_Specified;
end;

procedure nhsoDataSetC1.Setnew_mastercup_id(Index: Integer; const Astring: string);
begin
  Fnew_mastercup_id := Astring;
  Fnew_mastercup_id_Specified := True;
end;

function nhsoDataSetC1.new_mastercup_id_Specified(Index: Integer): boolean;
begin
  Result := Fnew_mastercup_id_Specified;
end;

procedure nhsoDataSetC1.Setnew_paid_model(Index: Integer; const Astring: string);
begin
  Fnew_paid_model := Astring;
  Fnew_paid_model_Specified := True;
end;

function nhsoDataSetC1.new_paid_model_Specified(Index: Integer): boolean;
begin
  Result := Fnew_paid_model_Specified;
end;

procedure nhsoDataSetC1.Setnew_purchaseprovince(Index: Integer; const Astring: string);
begin
  Fnew_purchaseprovince := Astring;
  Fnew_purchaseprovince_Specified := True;
end;

function nhsoDataSetC1.new_purchaseprovince_Specified(Index: Integer): boolean;
begin
  Result := Fnew_purchaseprovince_Specified;
end;

procedure nhsoDataSetC1.Setnew_purchaseprovince_name(Index: Integer; const Astring: string);
begin
  Fnew_purchaseprovince_name := Astring;
  Fnew_purchaseprovince_name_Specified := True;
end;

function nhsoDataSetC1.new_purchaseprovince_name_Specified(Index: Integer): boolean;
begin
  Result := Fnew_purchaseprovince_name_Specified;
end;

procedure nhsoDataSetC1.Setnew_staffname(Index: Integer; const Astring: string);
begin
  Fnew_staffname := Astring;
  Fnew_staffname_Specified := True;
end;

function nhsoDataSetC1.new_staffname_Specified(Index: Integer): boolean;
begin
  Result := Fnew_staffname_Specified;
end;

procedure nhsoDataSetC1.Setnew_startdate(Index: Integer; const Astring: string);
begin
  Fnew_startdate := Astring;
  Fnew_startdate_Specified := True;
end;

function nhsoDataSetC1.new_startdate_Specified(Index: Integer): boolean;
begin
  Result := Fnew_startdate_Specified;
end;

procedure nhsoDataSetC1.Setnew_subinscl(Index: Integer; const Astring: string);
begin
  Fnew_subinscl := Astring;
  Fnew_subinscl_Specified := True;
end;

function nhsoDataSetC1.new_subinscl_Specified(Index: Integer): boolean;
begin
  Result := Fnew_subinscl_Specified;
end;

procedure nhsoDataSetC1.Setnew_subinscl_name(Index: Integer; const Astring: string);
begin
  Fnew_subinscl_name := Astring;
  Fnew_subinscl_name_Specified := True;
end;

function nhsoDataSetC1.new_subinscl_name_Specified(Index: Integer): boolean;
begin
  Result := Fnew_subinscl_name_Specified;
end;

procedure nhsoDataSetC1.Setnew_type_register(Index: Integer; const Astring: string);
begin
  Fnew_type_register := Astring;
  Fnew_type_register_Specified := True;
end;

function nhsoDataSetC1.new_type_register_Specified(Index: Integer): boolean;
begin
  Result := Fnew_type_register_Specified;
end;

procedure nhsoDataSetC1.Setnew_type_register_desc(Index: Integer; const Astring: string);
begin
  Fnew_type_register_desc := Astring;
  Fnew_type_register_desc_Specified := True;
end;

function nhsoDataSetC1.new_type_register_desc_Specified(Index: Integer): boolean;
begin
  Result := Fnew_type_register_desc_Specified;
end;

procedure nhsoDataSetC1.Setpaid_model(Index: Integer; const Astring: string);
begin
  Fpaid_model := Astring;
  Fpaid_model_Specified := True;
end;

function nhsoDataSetC1.paid_model_Specified(Index: Integer): boolean;
begin
  Result := Fpaid_model_Specified;
end;

procedure nhsoDataSetC1.Setperson_id(Index: Integer; const Astring: string);
begin
  Fperson_id := Astring;
  Fperson_id_Specified := True;
end;

function nhsoDataSetC1.person_id_Specified(Index: Integer): boolean;
begin
  Result := Fperson_id_Specified;
end;

procedure nhsoDataSetC1.Setprimary_amphur_name(Index: Integer; const Astring: string);
begin
  Fprimary_amphur_name := Astring;
  Fprimary_amphur_name_Specified := True;
end;

function nhsoDataSetC1.primary_amphur_name_Specified(Index: Integer): boolean;
begin
  Result := Fprimary_amphur_name_Specified;
end;

procedure nhsoDataSetC1.Setprimary_moo(Index: Integer; const Astring: string);
begin
  Fprimary_moo := Astring;
  Fprimary_moo_Specified := True;
end;

function nhsoDataSetC1.primary_moo_Specified(Index: Integer): boolean;
begin
  Result := Fprimary_moo_Specified;
end;

procedure nhsoDataSetC1.Setprimary_mooban_name(Index: Integer; const Astring: string);
begin
  Fprimary_mooban_name := Astring;
  Fprimary_mooban_name_Specified := True;
end;

function nhsoDataSetC1.primary_mooban_name_Specified(Index: Integer): boolean;
begin
  Result := Fprimary_mooban_name_Specified;
end;

procedure nhsoDataSetC1.Setprimary_province_name(Index: Integer; const Astring: string);
begin
  Fprimary_province_name := Astring;
  Fprimary_province_name_Specified := True;
end;

function nhsoDataSetC1.primary_province_name_Specified(Index: Integer): boolean;
begin
  Result := Fprimary_province_name_Specified;
end;

procedure nhsoDataSetC1.Setprimary_tumbon_name(Index: Integer; const Astring: string);
begin
  Fprimary_tumbon_name := Astring;
  Fprimary_tumbon_name_Specified := True;
end;

function nhsoDataSetC1.primary_tumbon_name_Specified(Index: Integer): boolean;
begin
  Result := Fprimary_tumbon_name_Specified;
end;

procedure nhsoDataSetC1.Setprimaryprovince(Index: Integer; const Astring: string);
begin
  Fprimaryprovince := Astring;
  Fprimaryprovince_Specified := True;
end;

function nhsoDataSetC1.primaryprovince_Specified(Index: Integer): boolean;
begin
  Result := Fprimaryprovince_Specified;
end;

procedure nhsoDataSetC1.Setpurchaseprovince(Index: Integer; const Astring: string);
begin
  Fpurchaseprovince := Astring;
  Fpurchaseprovince_Specified := True;
end;

function nhsoDataSetC1.purchaseprovince_Specified(Index: Integer): boolean;
begin
  Result := Fpurchaseprovince_Specified;
end;

procedure nhsoDataSetC1.Setpurchaseprovince_name(Index: Integer; const Astring: string);
begin
  Fpurchaseprovince_name := Astring;
  Fpurchaseprovince_name_Specified := True;
end;

function nhsoDataSetC1.purchaseprovince_name_Specified(Index: Integer): boolean;
begin
  Result := Fpurchaseprovince_name_Specified;
end;

procedure nhsoDataSetC1.Setsex(Index: Integer; const Astring: string);
begin
  Fsex := Astring;
  Fsex_Specified := True;
end;

function nhsoDataSetC1.sex_Specified(Index: Integer): boolean;
begin
  Result := Fsex_Specified;
end;

procedure nhsoDataSetC1.Setstartdate(Index: Integer; const Astring: string);
begin
  Fstartdate := Astring;
  Fstartdate_Specified := True;
end;

function nhsoDataSetC1.startdate_Specified(Index: Integer): boolean;
begin
  Result := Fstartdate_Specified;
end;

procedure nhsoDataSetC1.Setstartdate_sss(Index: Integer; const Astring: string);
begin
  Fstartdate_sss := Astring;
  Fstartdate_sss_Specified := True;
end;

function nhsoDataSetC1.startdate_sss_Specified(Index: Integer): boolean;
begin
  Result := Fstartdate_sss_Specified;
end;

procedure nhsoDataSetC1.Setstatus(Index: Integer; const Astring: string);
begin
  Fstatus := Astring;
  Fstatus_Specified := True;
end;

function nhsoDataSetC1.status_Specified(Index: Integer): boolean;
begin
  Result := Fstatus_Specified;
end;

procedure nhsoDataSetC1.Setstatus_desc(Index: Integer; const Astring: string);
begin
  Fstatus_desc := Astring;
  Fstatus_desc_Specified := True;
end;

function nhsoDataSetC1.status_desc_Specified(Index: Integer): boolean;
begin
  Result := Fstatus_desc_Specified;
end;

procedure nhsoDataSetC1.Setsubinscl(Index: Integer; const Astring: string);
begin
  Fsubinscl := Astring;
  Fsubinscl_Specified := True;
end;

function nhsoDataSetC1.subinscl_Specified(Index: Integer): boolean;
begin
  Result := Fsubinscl_Specified;
end;

procedure nhsoDataSetC1.Setsubinscl_name(Index: Integer; const Astring: string);
begin
  Fsubinscl_name := Astring;
  Fsubinscl_name_Specified := True;
end;

function nhsoDataSetC1.subinscl_name_Specified(Index: Integer): boolean;
begin
  Result := Fsubinscl_name_Specified;
end;

procedure nhsoDataSetC1.Settitle(Index: Integer; const Astring: string);
begin
  Ftitle := Astring;
  Ftitle_Specified := True;
end;

function nhsoDataSetC1.title_Specified(Index: Integer): boolean;
begin
  Result := Ftitle_Specified;
end;

procedure nhsoDataSetC1.Settitle_name(Index: Integer; const Astring: string);
begin
  Ftitle_name := Astring;
  Ftitle_name_Specified := True;
end;

function nhsoDataSetC1.title_name_Specified(Index: Integer): boolean;
begin
  Result := Ftitle_name_Specified;
end;

procedure nhsoDataSetC1.Setws_data_source(Index: Integer; const Astring: string);
begin
  Fws_data_source := Astring;
  Fws_data_source_Specified := True;
end;

function nhsoDataSetC1.ws_data_source_Specified(Index: Integer): boolean;
begin
  Result := Fws_data_source_Specified;
end;

procedure nhsoDataSetC1.Setws_date_request(Index: Integer; const ATXSDateTime: TXSDateTime);
begin
  Fws_date_request := ATXSDateTime;
  Fws_date_request_Specified := True;
end;

function nhsoDataSetC1.ws_date_request_Specified(Index: Integer): boolean;
begin
  Result := Fws_date_request_Specified;
end;

procedure nhsoDataSetC1.Setws_status(Index: Integer; const Astring: string);
begin
  Fws_status := Astring;
  Fws_status_Specified := True;
end;

function nhsoDataSetC1.ws_status_Specified(Index: Integer): boolean;
begin
  Result := Fws_status_Specified;
end;

procedure nhsoDataSetC1.Setws_status_desc(Index: Integer; const Astring: string);
begin
  Fws_status_desc := Astring;
  Fws_status_desc_Specified := True;
end;

function nhsoDataSetC1.ws_status_desc_Specified(Index: Integer): boolean;
begin
  Result := Fws_status_desc_Specified;
end;

procedure nhsoDataSetC1.Setwsid(Index: Integer; const Astring: string);
begin
  Fwsid := Astring;
  Fwsid_Specified := True;
end;

function nhsoDataSetC1.wsid_Specified(Index: Integer): boolean;
begin
  Result := Fwsid_Specified;
end;

procedure nhsoDataSetC1.Setwsid_batch(Index: Integer; const Astring: string);
begin
  Fwsid_batch := Astring;
  Fwsid_batch_Specified := True;
end;

function nhsoDataSetC1.wsid_batch_Specified(Index: Integer): boolean;
begin
  Result := Fwsid_batch_Specified;
end;

initialization
  { UCWSTokenP1 }
  InvRegistry.RegisterInterface(TypeInfo(UCWSTokenP1), 'http://tokenws.ucws.nhso.go.th/', 'UTF-8');
  InvRegistry.RegisterDefaultSOAPAction(TypeInfo(UCWSTokenP1), '');
  InvRegistry.RegisterInvokeOptions(TypeInfo(UCWSTokenP1), ioHasDefaultSOAPAction);
//  InvRegistry.RegisterInvokeOptions(TypeInfo(UCWSTokenP1), ioHasUDDIInfo);


end.