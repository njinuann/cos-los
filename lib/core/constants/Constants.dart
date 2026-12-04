import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';

import '../utils/dropdown_data_helper.dart';

class Constants {
  /* Production url */
  // static const String url = kIsWeb
  //     ? "http://192.168.1.13:8100/orbit-lite/api/v1/agency/transaction"
  //     : "http://192.168.1.13:8100/orbit-lite/api/v1/agency/transaction";

  /* Production url */
  static const String url = kIsWeb
      ? "http://192.168.1.23:8100/orbit-lite/api/v1/agency/transaction"
      : "http://192.168.1.23:8100/orbit-lite/api/v1/agency/transaction";

  /* Test url - ngrok connection*/
  // static const String url = kIsWeb
  //     ? "https://d30e-41-139-143-66.ngrok-free.app/orbit-lite/api/v1/agency/transaction"
  //     : "https://d30e-41-139-143-66.ngrok-free.app/orbit-lite/api/v1/agency/transaction";
  /* Test url - ngrok connection ======== OLD URL */
  // static const String url = kIsWeb? "https://f51594e9b220.ngrok-free.app/EBC_OrbitLite_PortalxWS/ws/olHandler" :"https://f51594e9b220.ngrok-free.app/EBC_OrbitLite_PortalxWS/ws/olHandler";

  /*operation names*/
  static const String IDENTIFY_AGENT = "IA";
  static const String REGISTER_CUSTOMER = "RC";
  static const String CHANGE_DEVICE = "CD";
  static const String VALIDATE_CUSTOMER = "VC";
  static const String VERIFY_BIOMETRICS = "VB";
  static const String CHANGE_CREDENTIALS = "CC";
  static const String CHANGE_CREDENTIALS_OWN = "CCO";
  static const String LOGIN = "LO";
  static const String LOGOUT = "LGO";
  static const String FETCH_DEVICE_TXN_DATA = "FDT";
  static const String FETCH_GLOBAL_TXN_SUCCESS_RATE = "GSR";
  static const String FETCH_DAILY_TXN_SUCCESS_RATE = "DSR";
  static const String FETCH_TXNS_CASH_FLOWS = "TCS";
  static const String GET_DEPOSIT_ACCOUNTS = "GDA";
  static const String GET_BALANCE = "GB";
  static const String GET_STATEMENT = "GS";
  static const String GET_ACCOUNT_NAME = "GAN";
  static const String DO_CUSTOMER_DEPOSIT = "DCD";
  static const String DO_CUSTOMER_DEPOSIT_SHARES = "DCDS";
  static const String DO_CUSTOMER_WITHDRAWAL = "DCW";
  static const String DO_AGENT_TRANSACTION = "DAT";
  static const String DO_INTERNAL_TRANSFER_CUST_2_SEARCH = "DITS";
  static const String GET_CUSTOMER_CREATE_INPUTS = "GCI";
  static const String DO_CREATE_STANDING_ORDER = "CSO";
  static const String GET_STANDING_ORDERS = "GSO";
  static const String DO_REMOVE_STANDING_ORDER = "RSO";
  static const String DO_AIRTIME_PURCHASE = "DAP";
  static const String GET_BILL_TYPES = "GBTs";
  static const String GET_BILLERS = "GBLs";
  static const String GET_BILLER_AMOUNT = "GBA";
  static const String DO_BILL_PAYMENT = "DBP";
  static const String GET_LOAN_ACCOUNTS = "GLA";
  static const String GET_LOAN_INFO = "GLI";
  static const String GET_LOAN_SIMULATION = "GLS";
  static const String VALIDATE_LOAN_ACCOUNT_INFO = "VLAI";
  static const String DO_LOAN_REPAYMENT = "DLR";
  static const String GET_CURRENCIES = "GC";
  static const String FETCH_LOAN_WF_LIST = "FLL";
  static const String FETCH_LOAN_WF_ITEM = "FLW";
  static const String GET_TRANSACTIONS = "GT";
  static const String GET_OUTLET_DETAILS = "GoD";
  static const String GET_CURRENCY_RATE = "GCR";
  static const String GET_TRANSACTION_INFO = "GTI";
  static const String ADD_BENEFICIARY = "AB";
  static const String FETCH_BENEFICIARIES = "FB";
  static const String REMOVE_BENEFICIARY = "RB";
  static const String CHANGE_ALERT_LIMIT = "CAL";
  static const String REQUEST_CHEQUE_BOOK = "RCB";
  static const String ENQUIRE_CHEQUE = "EC";
  static const String STOP_CHEQUE = "SCC";
  static const String LOG_ANDROID_EXCEPTION = "LAE";
  static const String FETCH_CUSTOMER_WF_LIST = "FCL";
  static const String FETCH_CUSTOMER_WF_ITEM = "FCW";
  static const String FETCH_CUSTOMER_WF_IMAGES = "FCI";
  static const String CUSTOMER_WF = "CUSTOMER_WF";

  static const String SEARCH_AGENCY_CUSTOMER = "SAC";
  static const String SEND_OTP = "SOTP";
  static const String FUND_OUTLET = "FO";

  /*agent json object keys*/
  static const String FILTER_DATE = "FILTER_DATE";
  static const String AGENT = "AGENT";
  static const String OUTLET = "OUTLET";
  static const String DEVICE = "DEVICE";
  static const String AGENT_PHONE = "AGENT_PHONE";
  static const String OUTLET_PHONE = "OUTLET_PHONE";
  static const String OUTLET_CD = "OUTLET_CD";
  static const String AGENT_NAME = "AGENT_NAME";
  static const String OUTLET_NAME = "OUTLET_NAME";
  static const String CONTACT_PERSON = "CONTACT_PERSON";
  static const String OUTLET_TOWN = "OUTLET_TOWN";
  static const String OUTLET_LOCATION = "OUTLET_LOCATION";
  static const String AGENT_TYPE = "AGENT_TYPE";
  static const String AGENT_DAYS_TO_CHANGE_PSWD = "AGENT_DAYS_TO_CHANGE_PSWD";
  static const String AGENT_PSWD_CHANGE_NOTIFY_DAYS =
      "AGENT_PSWD_CHANGE_NOTIFY_DAYS";
  static const String AGENT_FLOAT_ACCOUNT = "AGENT_FLOAT_ACCOUNT";
  static const String AGENT_COMMISION_ACCOUNT = "AGENT_COMMISION_ACCOUNT";
  static const String AGENT_IS_STAFF = "AGENT_IS_STAFF";
  static const String FULL_STATEMENT_DURATION = "FULL_STATEMENT_DURATION";
  static const String AGENT_PERMISSIONS = "AGENT_PERMISSIONS";
  String SUBMIT_STATUS = "SUBMIT";
  String ACTIVE_STATUS = "ACTIVE";
  String INACTIVE_STATUS = "INACTIVE";
  String DECLINE_STATUS = "DECLINE";
  String NOT_REQUIRED = "NOT REQUIRED";

  static const String STAFF_AGENT_TYPE = "STAFF";
  static const String NON_STAFF_AGENT_TYPE = "NON-STAFF";
  static const String ROLE_NAME = "ROLE_NAME";
  static const String BRANCH = "BRANCH";
  static const String DRAWER_NO = "DRAWER_NO";
  static const String DRAWER_BALANCE = "DRAWER_BALANCE";
  static const String SEARCH_BY = "SEARCH_BY";
  static const String SEARCH_BY_VALUE = "SEARCH_BY_VALUE";
  static const String SEARCH_BY_CUST_NO = "CUSTOMER_NO";
  static const String SEARCH_BY_ID_NO = "ID_NO";
  static const String SEARCH_BY_PHONE_NO = "PHONE_NO";
  static const String OPERATION_AFTER_CUST_SEARCH =
      "OPERATION_AFTER_CUST_SEARCH";
  static const String SELECTED_CUSTOMER = "SELECTED_CUSTOMER";
  static const String TXN_TYPE_CD = "TXN_TYPE_CD";
  static const String TXN_TYPE_DESC = "TXN_TYPE_DESC";
  static const String GENDERS = "GENDERS";
  static const String GENDER = "GENDER";
  static const String MARITAL_STATUSES = "MARITAL_STATUSES";
  static const String MARITAL_STATUS = "MARITAL_STATUS";
  static const String CITIES = "CITIES";
  static const String CITY = "CITY";
  static const String CITY_SELECTION = "CITY_SELECTION";

  static const String TITLES = "TITLES";
  static const String TITLE = "TITLE";
  static const String NATIONALITIES = "NATIONALITIES";
  static const String NATIONALITY = "NATIONALITY";
  static const String INDUSTRIES = "INDUSTRIES";
  static const String INDUSTRY = "INDUSTRY";
  static const String INDUSTRY_TYPE_SELECTION = "INDUSTRY_TYPE_SELECTION";
  static const String PROPERTY_TYPES = "PROPERTY_TYPES";
  static const String PROPERTY_TYPE = "PROPERTY_TYPE";
  static const String PROPERTY_TYPE_SELECTION = "PROPERTY_TYPE_SELECTION";
  static const String ADDRESS_TYPES = "ADDRESS_TYPES";
  static const String ADDRESS_TYPE = "ADDRESS_TYPE";
  static const String ADDRESS_TYPE_SELECTION = "ADDRESS_TYPE_SELECTION";
  static const String COUNTRIES = "COUNTRIES";
  static const String COUNTRY = "COUNTRY";
  static const String COUNTRY_SELECTION = "COUNTRY_SELECTION";
  static const String STATES = "STATES";
  static const String STATE = "STATE";
  static const String STATE_SELECTION = "STATE_SELECTION";
  static const String OPENING_REASONS = "OPENING_REASONS";
  static const String OPENING_REASON = "OPENING_REASON";
  static const String OPENING_REASON_SELECTION = "OPENING_REASON_SELECTION";
  static const String MARKETING_REASONS = "MARKETING_REASONS";
  static const String MARKETING_REASON = "MARKETING_REASON";
  static const String CONTROL_CREDIT_LIMIT = "CTRL_CR_LIMIT";
  static const String MARKETING_REASON_SELECTION = "MARKETING_REASON_SELECTION";
  static const String TAX_EXEMPT_TYPES = "TAX_EXEMPT_TYPES";
  static const String TAX_EXEMPT_TYPE = "TAX_EXEMPT_TYPE";
  static const String TAX_EXEMPT_TYPE_SELECTION = "TAX_EXEMPT_TYPE_SELECTION";
  static const String DISTRICTS = "DISTRICTS";
  static const String DISTRICT = "DISTRICT";
  static const String DISTRICT_SELECTION = "DISTRICT_SELECTION";

  static const String FIRST_NAME = "FIRST_NAME";
  static const String LAST_NAME = "LAST_NAME";
  static const String MIDDLE_NAME = "MIDDLE_NAME";
  static const String DOB = "DOB";
  static const String NATIONAL_ID = "NATIONAL_ID";
  static const String NATIONAL_ID_ISSUE_DT = "NATIONAL_ID_ISSUE_DT";
  static const String TAX_ID_NUMBER = "TAX_ID_NUMBER";
  static const String SPOUSE_NAME = "SPOUSE_NAME";
  static const String MOBILE_PHONE = "MOBILE_PHONE";
  static const String EMAIL_ADDRESS = "EMAIL_ADDRESS";
  static const String CURRENT_HOME = "CURRENT_HOME";
  static const String PO_BOX = "PO_BOX";
  static const String ADDRESS_FROM_DATE = "ADDRESS_FROM_DATE";
  static const String PHOTO = "PHOTO";
  static const String DOCUMENTS = "DOCUMENTS";
  static const String ID_TYPE = "ID_TYPE";
  static const String ID_IMAGE_FRONT = "ID_IMAGE_FRONT";
  static const String ID_IMAGE_BACK = "ID_IMAGE_BACK";
  static const String SIGNATURE = "SIGNATURE";
  static const String LEFT_THUMB_TEMPLATE = "LEFT_THUMB_TEMPLATE";
  static const String RIGHT_THUMB_TEMPLATE = "RIGHT_THUMB_TEMPLATE";
  static const String FIRST_DEPOSIT = "FIRST_DEPOSIT";

  static const String CUSTOMER_ID = "CUSTOMER_ID";
  static const String CUSTOMER_NO = "CUSTOMER_NO";
  static const String CUSTOMER_NATIONAL_ID = "CUSTOMER_NATIONAL_ID";
  static const String CUSTOMER_PHONE = "CUSTOMER_PHONE";
  static const String CUSTOMER_EMAIL = "CUSTOMER_EMAIL";
  static const String CUSTOMER_PHOTO = "CUSTOMER_PHOTO";
  static const String CUSTOMER_HAS_PHOTO = "CUSTOMER_HAS_PHOTO";
  static const String CUSTOMERS = "CUSTOMERS";
  static const String CUSTOMER = "CUSTOMER";

  static const String OPERATION = "OPERATION";
  static const String TRAN_ID = "TRAN_ID";
  static const String DEVICE_ID = "DEVICE_ID";
  static const String FIREBASE_DEVICE_TOKEN = "FIREBASE_DEVICE_TOKEN";
  static const String OTP = "OTP";
  static const String OLD_CREDENTIAL = "OLD_CREDENTIAL";
  static const String CREDENTIAL = "CREDENTIAL";
  static const String CREDENTIAL_TYPE = "CREDENTIAL_TYPE";
  static const String CUSTOMER_NAME = "CUSTOMER_NAME";
  static const String USERNAME = "USERNAME";
  static const String PASSWORD = "PASSWORD";
  static const String SECURITY_CODE = "SECURITY_CODE";
  static const String REGISTRATION_PHONE = "REGISTRATION_PHONE";
  static const String ACCOUNT1 = "ACCOUNT1";
  static const String ACCOUNT2 = "ACCOUNT2";
  static const String AIRTIME_RECIPIENT_PHONE = "AIRTIME_RECIPIENT_PHONE";
  static const String AIRTIME_SCHEME = "AIRTIME_SCHEME";
  static const String BILLER = "BILLER";
  static const String BILLER_ID = "BILLER_ID";
  static const String BILLER_CD = "BILLER_CD";
  static const String BILLER_NAME = "BILLER_NAME";
  static const String BILLER_AMOUNT = "BILLER_AMOUNT";
  static const String BILLER_ACCOUNT = "BILLER_ACCOUNT";
  static const String BILLERS = "BILLERS";
  static const String BILL_TYPE = "BILL_TYPE";
  static const String BILL_TYPES = "BILL_TYPES";
  static const String BILL_ACCOUNT_ID = "BILL_ACCOUNT_ID";
  static const String BILL_SERVICE = "BILL_SERVICE";
  static const String DOCUMENT_TYPES = "DOCUMENT_TYPES";
  static const String DOC_TYPE = "DOC_TYPE";
  static const String DOC_TYPE_DESC = "DOC_TYPE_DESC";

  static const String BILL_ID = "BILL_ID";
  static const String BILL_MANIFEST_ID = "BILL_MANIFEST_ID";
  static const String BILL_DESC = "BILL_DESC";
  static const String BILL_DUE_DATE = "BILL_DUE_DATE";
  static const String BILL_REASON = "BILL_REASON";

  static const String TEMPLATE_BASE_64 = "TEMPLATE_BASE_64";

  static const String TRAN_AMOUNT = "TRAN_AMOUNT";
  static const String FORMATTED_TRAN_AMOUNT = "FORMATTED_TRAN_AMOUNT";
  static const String TRAN_DATE = "TRAN_DATE";
  static const String TRAN_TIME = "TRAN_TIME";
  static const String VALIDATED_AMOUNT = "VALIDATED_AMOUNT";
  static const String TRAN_DESCRIPTION = "TRAN_DESCRIPTION";
  static const String ALL_TXNS_TOTAL = "ALL_TXNS_TOTAL";
  static const String TOTAL_TXNS = "TOTAL_TXNS";
  static const String PERC_TOTAL_TXNS = "PERC_TOTAL_TXNS";
  static const String SUCCESS_TXNS = "SUCCESS_TXNS";
  static const String PERC_SUCCESS_TXNS = "PERC_SUCCESS_TXNS";
  static const String FAILED_TXNS = "FAILED_TXNS";
  static const String PERC_FAILED_TXNS = "PERC_FAILED_TXNS";
  static const String DEVICES_TXNS_SUMMARY = "DEVICES_TXNS_SUMMARY";

  static const String HOW_MANY = "HOW_MANY";
  static const String ERR_PERC = "ERR_PERC";
  static const String MIN_TIME = "MIN_TIME";
  static const String AVG_TIME = "AVG_TIME";
  static const String MAX_TIME = "MAX_TIME";
  static const String DAYS_ACTIVE = "DAYS_ACTIVE";
  static const String TXNS_PER_DAY = "TXNS_PER_DAY";
  static const String GLOBAL_TXNS_SUCCESS_RATE = "GLOBAL_SUCCESS_RATE";
  static const String DAILY_TXNS_SUCCESS_RATE = "DAILY_TXNS_SUCCESS_RATE";

  static const String FULL_TOTAL_AMT = "FULL_TOTAL_AMT";
  static const String FULL_TOTAL_CHARGE = "FULL_TOTAL_CHARGE";
  static const String FULL_TOTAL_COMMISSION = "FULL_TOTAL_COMMISSION";
  static const String FULL_TOTAL_EXCISE_DUTY = "FULL_TOTAL_EXCISE_DUTY";
  static const String TOTAL_AMT = "TOTAL_AMT";
  static const String TOTAL_CHARGE = "TOTAL_CHARGE";
  static const String TOTAL_COMMISSION = "TOTAL_COMMISSION";
  static const String TOTAL_EXCISE_DUTY = "TOTAL_EXCISE_DUTY";
  static const String TXNS_CASH_FLOW = "TXNS_CASH_FLOW";

  static const String DEPOSITOR_NAME = "DEPOSITOR_NAME";
  static const String ACCOUNT_TYPE = "ACCOUNT_TYPE";
  static const String LEDGER_BALANCE = "LEDGER_BALANCE";
  static const String AVAILABLE_BALANCE = "AVAILABLE_BALANCE";
  static const String BALANCE_DATE = "BALANCE_DATE";
  static const String BALANCE_CURRENCY = "BALANCE_CURRENCY";
  static const String ACCOUNT = "ACCOUNT";
  static const String LOAN_PRODUCT_LIST = "LOAN_PRODUCT_LIST";
  static const String LOAN_PRODUCT_CODE = "LOAN_PRODUCT_CODE";
  static const String LOAN_PRODUCT_DESC = "LOAN_PRODUCT_DESC";
  static const String DO_CREATE_LOAN = "DCL";
  static const String DO_APPROVE_LOAN = "DAL";

  static const String LOAN_TERM_CODE_LIST = "LOAN_TERM_CODE_LIST";
  static const String LOAN_TERM_CODE = "LOAN_TERM_CODE";
  static const String LOAN_TERM_VALUE = "LOAN_TERM_VALUE";
  static const String LOAN_TERM_CODE_DESC = "LOAN_TERM_CODE_DESC";

  static const String PRODUCT_NAME = "PRODUCT_NAME";
  static const String PRODUCT_TYPE = "PRODUCT_TYPE";
  static const String IS_DEBIT_ALLOWED = "IS_DEBIT_ALLOWED";
  static const String IS_SHARE_ACCOUNT = "IS_SHARE_ACCOUNT";
  static const String CHEQUE_ACCOUNT = "CHEQUE_ACCOUNT";
  static const String CREDIT_SMS_LIMIT = "CREDIT_SMS_LIMIT";
  static const String DEBIT_SMS_LIMIT = "DEBIT_SMS_LIMIT";
  static const String ACCOUNTS = "ACCOUNTS";
  static const String LOAN_ACCOUNTS = "LOAN_ACCOUNTS";
  static const String STANDING_ORDERS = "STANDING_ORDERS";
  static const String STANDING_ORDER = "STANDING_ORDER";
  static const String DATE = "DATE";
  static const String TRAN_TYPE = "TRAN_TYPE";
  static const String TRAN_TYPE_CD = "TRAN_TYPE_CD";
  static const String MINI_STATEMENT_TRANS = "MINI_STATEMENT_TRANS";
  static const String STATEMENT_TYPE = "STATEMENT_TYPE";
  static const String STATEMENT_FROM_DT = "STATEMENT_FROM_DT";
  static const String STATEMENT_TO_DT = "STATEMENT_TO_DT";
  static const String ACCOUNT_NAME = "ACCOUNT_NAME";
  static const String TRAN_REFERENCE = "TRAN_REFERENCE";
  static const String SO_NUMBER_OF_TRANSFERS = "SO_NUMBER_OF_TRANSFERS";
  static const String SO_FREQUENCY = "SO_FREQUESNCY";
  static const String SO_ID = "SO_ID";
  static const String CHARGE_ACCOUNT = "CHARGE_ACCOUNT";
  static const String CHARGE_AMOUNT = "CHARGE_AMOUNT";
  static const String PROCESSING_DATE = "PROCESSING_DATE";
  static const String PAYMENT_DUE_DATE = "PAYMENT_DUE_DATE";
  static const String REPAYMENT_AMOUNT = "REPAYMENT_AMOUNT";
  static const String UNPAID_AMOUNT = "UNPAID_AMOUNT";
  static const String CLEARED_BALANCE = "CLEARED_BALANCE";
  static const String CURRENCY_CODE = "CURRENCY_CODE";
  static const String CURRENCY_NAME = "CURRENCY_NAME";
  static const String CURRENT_DATE = "CURRENT_DATE";
  static const String CURRENCY = "CURRENCY";
  static const String CURRENCIES = "CURRENCIES";
  static const String BUY_RATE = "BUY_RATE";
  static const String SELL_RATE = "SELL_RATE";
  static const String BENEFICIARY_ID = "BENEFICIARY_ID";
  static const String BENEFICIARY = "BENEFICIARY";
  static const String BENEFICIARIES = "BENEFICIARIES";
  static const String BENEFICIARY_NAME = "BENEFICIARY_NAME";
  static const String BENEFICIARY_ACCOUNT = "BENEFICIARY_ACCOUNT";
  static const String WITHDRAWAL_ALERT_AMOUNT = "WITHDRAWAL_ALERT_AMOUNT";
  static const String DEPOSIT_ALERT_AMOUNT = "DEPOSIT_ALERT_AMOUNT";
  static const String NUMBER_OF_LEAVES = "NUMBER_OF_LEAVES";
  static const String NUMBER_OF_BOOKS = "NUMBER_OF_BOOKS";
  static const String CHEQUE_NO = "CHEQUE_NO";
  static const String STOP_CHEQUE_REASON = "STOP_CHEQUE_REASON";
  static const String CHEQUE_NUMBER = "CHEQUE_NUMBER";
  static const String CHEQUE_STATUS = "CHEQUE_STATUS";
  static const String CHEQUE_AMOUNT = "CHEQUE_AMOUNT";
  static const String CHEQUE_STATUS_DATE = "CHEQUE_STATUS_DATE";
  static const String PARTNER_OUTLETS = "PARTNER_OUTLETS";
  static const String DEPOSIT_ACCOUNT_LENGTH = "DEPOSIT_ACCOUNT_LENGTH";
  static const String LOAN_ACCOUNT_LENGTH = "LOAN_ACCOUNT_LENGTH";
  static const String FINISH = "FINISH";
  static const String CRASH_REPORT = "CRASH_REPORT";
  static const String EXCEPTION = "EXCEPTION";
  static const String PAY_OFF_BALANCE = "PAY_OFF_BALANCE";

  static const String TRANSACTION = "TRANSACTION";
  static const String TRANSACTIONS = "TRANSACTIONS";
  static const String OPENING_BALANCE = "OPENING_BALANCE";
  static const String CLOSING_BALANCE = "CLOSING_BALANCE";

  static const String RESPONSE_CODE = "RESPONSE_CODE";
  static const String RESPONSE_MSG = "RESPONSE_MSG";

  /*General SMS Codes*/
  static const String AGENT_SMS_CD = "ATS";
  static const String OUTLET_SMS_CD = "OTS";
  static const String CREDIT_SMS_CD = "CRS";
  static const String DEBIT_SMS_CD = "DRS";
  static const String PRIMARY_ACCOUNT = "PRIMARY_ACCOUNT";
  static const String SECONDARY_ACCOUNT = "SECONDARY_ACCOUNT";
  static const String SIGNATORY = "SIGNATORY";
  static const String REVERSAL = "REVERSAL";

  /*transaction codes*/
  static const String BALANCE_ENQUIRY_TXN_CD = "BI";
  static const String CASH_DEPOSIT_TXN_CD = "CD";
  static const String SHARES_DEPOSIT_TXN_CD = "SD";
  static const String CASH_WITHDRAWAL_TXN_CD = "CW";
  static const String MINI_STATEMENT_TXN_CD = "MS";
  static const String FULL_STATEMENT_TXN_CD = "FS";
  static const String INTERNAL_FUNDS_TRANSFER_TXN_CODE = "FT";
  static const String LOAN_REPAYMENT_TXN_CD = "LR";
  static const String LOAN_REQUEST_TXN_CD = "LQ";
  static const String LOAN_INFO_TXN_CD = "GLI";
  static const String OTP_TXN_CD = "OTP";
  static const String CORE_OTP_TXN_CD = "COTP";
  static const String CORE_SMS_TXN_CD = "CSMS";
  static const String AGENT_PASSWORD_CHANGE_TXN_CD = "APC";
  static const String AGENT_REGISTRATION_TXN_CD = "ARG";
  static const String DO_CUSTOMER_CREATION = "DCC";
  static const String DO_CUSTOMER_CREATION_TXN_CD_FOR_ZREPORT = "DC";
  static const String BILL_PAYMENT_ACCOUNT_TXN_CODE = "BP";
  static const String BILL_PAYMENT_CASH_TXN_CODE = "BC";
  static const String SMS_LIMIT_NOTIFICATION_CODE = "SLF";
  static const String STANDING_ORDER_TXN_CODE = "SO";
  static const String REMOVE_STANDING_ORDER_CODE = "ST";
  static const String AIRTIME_PURCHASE_CODE = "AT";
  static const String LOAN_ENQUIRY_CODE = "LE";
  static const String FOREIGN_EXCHANGE_ENQUIRY_CODE = "FE";
  static const String CHEQUE_BOOK_ORDER_CODE = "CO";
  static const String CHEQUE_ENQUIRY_CODE = "CE";
  static const String STOP_CHEQUE_CODE = "SC";
  static const String ADD_BENEFICIARY_CODE = "AB";
  static const String REMOVE_BENEFICIARY_CODE = "RB";
  static const String PIN_CHANGE_CODE = "PC";
  static const String PUK_CHANGE_CODE = "EC";
  static const String EXTERNAL_BILL_ENQUIRY_CODE = "EE";
  static const String INTERNAL_BILL_ENQUIRY_CODE = "IE";
  static const String EXTERNAL_BILL_PAYMENT_CODE = "EP";
  static const String INTERNAL_BILL_PAYMENT_CODE = "IP";
  static const String REVERSE_AGENT_TRANSACTION = "RAT";

  /*transaction descriptions*/
  static const String BALANCE_INQUIRY_DESC = "AGENT BALANCE ENQUIRY";
  static const String MINI_STATEMENT_INQUIRY_DESC =
      "AGENT MINI-STATEMENT INQUIRY";
  static const String FULL_STATEMENT_INQUIRY_DESC =
      "AGENT FULL-STATEMENT INQUIRY";
  static const String LOAN_INQUIRY_DESC = "AGENT LOAN ENQUIRY";
  static const String EXCHANGE_RATE_DESC = "AGENT EXCHANGE RATE";
  static const String CHEQUE_BOOK_ORDER_DESC = "AGENT CHEQUE BOOK ORDER";
  static const String CHEQUE_ENQUIRY_DESC = "AGENT CHEQUE ENQUIRY";
  static const String STOP_CHEQUE_DESC = "AGENT STOP CHEQUE";
  static const String BILL_ENQUIRY_DESC = "AGENT BILL ENQUIRY";

  /*json statics*/
  static const int JSON_INDENT_FACTOR = 2;
  static const String UTF8_CHAR_SET = "utf-8";

  /*error codes*/
  static const String XAPI_APPROVED = "00";
  static const String ERR_OTP_EXPIRED = "AD_001";
  static const String ERR_OTP_MISMATCH = "AD_002";
  static const String ERR_DEVICE_NOT_REGISTERED = "AD_003";
  static const String ERR_DEVICE_ALREADY_REGISTERED = "AD_004";
  static const String ERR_INVALID_PIN = "AD_005";
  static const String ERR_INVALID_LOAN_ACCOUNT = "AD_006";
  static const String ERR_LOAN_PAYMENT_NOT_DUE = "AD_007";
  static const String ERR_ACCOUNT_LOCKED = "AD_008";
  static const String ERR_INVALID_SECURITY_CODE = "AD_009";
  static const String ERR_LOGIN_EXCEEDED = "AD_010";
  static const String ERR_RESET_PASSWORD = "AD_011";
  static const String ERR_BENEFICIARY_EXISTS = "AD_012";
  static const String ERR_INVALID_OLD_PIN = "AD_013";
  static const String ERR_INVALID_OLD_SECURITY_CODE = "AD_014";
  static const String ERR_INVALID_CHEQUE_NUMBER_FOR_ACCOUNT = "AD_015";
  static const String ERR_NO_ENROLLED_DEPOSIT_ACCOUNTS = "AD_016";
  static const String ERR_NO_LOAN_ACCOUNTS = "AD_017";
  static const String ERR_NO_UTILITIES_FOUND = "AD_018";
  static const String ERR_BILL_SUBMITTED_FOR_PAYMENT = "AD_019";
  static const String ERR_NO_TRANSACTIONS_FOUND = "AD_020";
  static const String ERR_SEQUENTIAL_PIN = "AD_021";
  static const String ERR_REPEATING_PIN = "AD_022";
  static const String ERR_SEQUENTIAL_SECURITY_CODE = "AD_023";
  static const String ERR_REPEATING_SECURITY_CODE = "AD_024";
  static const String ERR_INVALID_NUM_SO_TRANSFERS = "AD_025";
  static const String ERR_MAXIMUM_TRANSFER_DAILY_LIMIT_REACHED = "AD_026";
  static const String ERR_MAXIMUM_STANDING_ORDER_AMOUNT_EXCEEDED = "AD_027";

  static const String ERR_NO_OPEN_DRAWER = "AD_028";
  static const String ERR_INVALID_LOGIN_CREDENTIALS = "AD_029";
  static const String ERR_NO_CUSTOMER_FOUND = "AD_030";
  static const String ERR_PASSWORD_EXPIRED = "AD_031";
  static const String ERR_WEAK_PASSWORD = "AD_032";
  static const String ERR_TRAN_AMT_LESS_MIN = "AD_033";
  static const String ERR_TRAN_AMT_MORE_MAX = "AD_034";
  static const String ERR_DAILY_MAX_AMT_REACHED = "AD_035";
  static const String ERR_DAILY_MAX_AMT_WILL_BE_EXCEEDED = "AD_036";
  static const String ERR_INVALID_CHARGE_ACCOUNT = "AD_037";
  static const String ERR_BILLERS_NOT_CONFIGURED_FOR_BILL_TYPE = "AD_038";
  static const String ERR_FINGER_NOT_IDENTIFIED = "AD_039";
  static const String ERR_FINGER_NOT_MATCHED = "AD_040";
  static const String ERR_SERVER_AUTO_LOG_OUT = "AD_041";
  static const String INSUFFICIENT_AGENT_FUNDS_FOR_FIRST_DEPOSIT = "AD_042";
  static const String ERR_AGENT_SELF_SEARCH_NOT_ALLOWED = "AD_043";
  static const String ERR_FIRST_DP_PDT_NOT_IN_CUST_CREATE_DP_PDT_LIST =
      "AD_044";
  static const String ERR_CUSTOMER_CREATED_NOT_APPROVED = "AD_045";
  static const String ERR_CUSTOMER_ACCOUNT_CREATED_NOT_APPROVED = "AD_046";
  static const String ERR_INVALID_LICENSE = "AD_047";
  static const String ERR_INVALID_SOURCE_IP = "AD_048";

  static const String ERR_TRANSACTION_ERROR = "AD_999";
  static const String INVALID_INPUT = "ACCOUNT_0046";
  static const String INVALID_ACCOUNT_STATUS = "ACCOUNT_0096";
  static const String ACCOUNT_CANNOT_TRANSACT_1 = "ACCOUNT_0145";
  static const String INVALID_ACCOUNT = "PE_0200";
  static const String INSUFFICIENT_FUNDS_1 = "PE_0910";
  static const String INSUFFICIENT_FUNDS_2 = "PE_2042";
  static const String ACCOUNT_CANNOT_TRANSACT_2 = "PE_1113";
  static const String ACCOUNT_NOT_FOUND = "ACCOUNT_0002";

  static const String REVERSAL_MAIN_TRANSACTION_FAIL = "FTR001";
  static const String REVERSAL_MAIN_TRANSACTION = "TR001";
  static const String REVERSAL_MAIN_TRANSACTION_PLUS_CHARGE = "TR002";
  static const String REVERSAL_MAIN_TRANSACTION_PLUS_CHARGE_COMMISSION =
      "TR003";
  static const String REVERSAL_MAIN_TRANSACTION_PLUS_CHARGE_COMMISSION_EXCISE =
      "TR004";

  /*Web service Codes*/
  static const String INVALID_PHONE_FOR_CUSTOMER = "WS_3001";
  static const String INVALID_EMAIL_FOR_CUSTOMER = "WS_3002";
  static const String CUSTOMER_NOT_FOUND = "WS_3003";
  static const String INVALID_CUST_TYPE = "WS_3004";
  static const String INVALID_DOB = "WS_3005";
  static const String CUST_SAME_NAME_DOB_EXISTS = "WS_3006";
  static const String IDENTITY_VALIDATION_FAILED = "WS_3007";
  static const String INVALID_IMAGE = "WS_3008";
  static const String INVALID_IMAGE_FORMAT = "WS_3009";
  static const String IMAGE_NOT_ALLOWED = "WS_3010";
  static const String INVALID_PHONE_NO = "WS_3011";
  static const String INVALID_NAME = "WS_3012";
  static const String INVALID_GENDER = "WS_3013";
  static const String INVALID_MARITAL_STATUS = "WS_3014";
  static const String CUSTOMER_CREATED_ACCOUNT_NOT_CREATED = "WS_3015";
  static const String INVALID_FIRST_DEPOSIT = "WS_3016";
  static const String CREDIT_APP_NOT_APPROVED = "WS_3017";
  static const String CREDIT_APP_NOT_CREATED = "WS_3018";
  static const String LOAN_ACCT_NOT_CREATED = "WS_3019";
  static const String CREDIT_APP_NOT_FOUND = "WS_3020";
  static const String LOAN_ACCT_NOT_FOUND = "WS_3021";
  static const String INVALID_LOAN_AMOUNT = "WS_3022";
  static const String NO_LOAN_ACCT_FOUND = "WS_3023";
  static const String LOAN_ACCOUNT_NOT_FOR_CUST = "WS_3024";
  static const String CUST_NOT_LOAN_ELIGIBLE_SAL_MONTHS = "WS_3025";
  static const String CUST_NOT_LOAN_ELIGIBLE_EXISTING_LOAN = "WS_3026";
  static const String CUST_NOT_LOAN_ELIGIBLE_CYCLE_NOT_DEFINED = "WS_3027";
  static const String ACCOUNT_CREATED_FIRST_DEPOSIT_FAILED = "WS_3028";
  static const String TRAN_AMOUNT_GREATER_THAN_LOAN_BALANCE = "WS_3029";
  static const String LOAN_REPAYMENT_ACCT_NOT_FOUND = "WS_3030";

  /*UI STATICS*/
  static const double TOOL_BAR_TEXT_SIZE = 20;
  static const String TOOL_BAR_TYPE_FACE_FONT = "sans-serif-smallcaps";
  static const String AUTO_LOG_OUT_PERIOD_MS_STR = "AUTO_LOG_OUT_PERIOD_MS_STR";
  static const int VOLLEY_TIMEOUT_OUT_PERIOD_MS = 90000;
  static const String PREFERRED_LANGUAGE = "PREFERRED_LANGUAGE";
  static const int CUSTOMER_NUMBER_LENGTH = 10;

  static const double SNACK_BAR_TEXT_SIZE = 20;
  static const String SNACK_BAR_TYPE_FACE_FONT = "sans-serif-smallcaps";

  /*BT Printer Switchers*/
  static const String EVOLUTE_PRINTER_NAME = "ESB";

  /*Others*/
  static const String BU_ROLE_NAME = "BU_ROLE_NAME";
  static const String BU_NAME = "BU_NAME";
  static const String ACTION = "ACTION";
  static const String SUBMIT = "SUBMIT";
  static const String DOCUMENT = "DOCUMENT";
  static const String DOCUMENT_TYPE = "DOCUMENT_TYPE";
  static const String SEARCH_CUSTOMER_BY_NAME = "SAN";
  static const String NEXT_OF_KIN = "NEXT_OF_KIN";
  static const String COLLATERAL = "COLLATERAL";


  static DropdownDataHelper dropdowns(BuildContext context) => DropdownDataHelper(context);
}
