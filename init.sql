--
-- PostgreSQL database dump
--

\restrict ukaQNHfVhRaSCcdHjOnJXYa7ADZWTCsfBS68CK9ohc1lygMztCEHVT02X1IXQIz

-- Dumped from database version 16.16
-- Dumped by pg_dump version 18.6

-- Started on 2026-12-08 02:48:47

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 7 (class 2615 OID 16537)
-- Name: blood; Type: SCHEMA; Schema: -; Owner: hopelink_admin
--

CREATE SCHEMA blood;


ALTER SCHEMA blood OWNER TO hopelink_admin;

--
-- TOC entry 6 (class 2615 OID 16389)
-- Name: core; Type: SCHEMA; Schema: -; Owner: hopelink_admin
--

CREATE SCHEMA core;


ALTER SCHEMA core OWNER TO hopelink_admin;

--
-- TOC entry 8 (class 2615 OID 16626)
-- Name: donations; Type: SCHEMA; Schema: -; Owner: hopelink_admin
--

CREATE SCHEMA donations;


ALTER SCHEMA donations OWNER TO hopelink_admin;

--
-- TOC entry 9 (class 2615 OID 16784)
-- Name: fulfillment; Type: SCHEMA; Schema: -; Owner: hopelink_admin
--

CREATE SCHEMA fulfillment;


ALTER SCHEMA fulfillment OWNER TO hopelink_admin;

--
-- TOC entry 919 (class 1247 OID 16539)
-- Name: blood_group_enum; Type: TYPE; Schema: blood; Owner: hopelink_admin
--

CREATE TYPE blood.blood_group_enum AS ENUM (
    'A',
    'B',
    'AB',
    'O'
);


ALTER TYPE blood.blood_group_enum OWNER TO hopelink_admin;

--
-- TOC entry 925 (class 1247 OID 16554)
-- Name: eligibility_status_enum; Type: TYPE; Schema: blood; Owner: hopelink_admin
--

CREATE TYPE blood.eligibility_status_enum AS ENUM (
    'Eligible',
    'Temporarily_Deferred',
    'Permanently_Deferred'
);


ALTER TYPE blood.eligibility_status_enum OWNER TO hopelink_admin;

--
-- TOC entry 928 (class 1247 OID 16562)
-- Name: full_blood_group_enum; Type: TYPE; Schema: blood; Owner: hopelink_admin
--

CREATE TYPE blood.full_blood_group_enum AS ENUM (
    'A+',
    'A-',
    'B+',
    'B-',
    'AB+',
    'AB-',
    'O+',
    'O-'
);


ALTER TYPE blood.full_blood_group_enum OWNER TO hopelink_admin;

--
-- TOC entry 922 (class 1247 OID 16548)
-- Name: rh_factor_enum; Type: TYPE; Schema: blood; Owner: hopelink_admin
--

CREATE TYPE blood.rh_factor_enum AS ENUM (
    '+',
    '-'
);


ALTER TYPE blood.rh_factor_enum OWNER TO hopelink_admin;

--
-- TOC entry 889 (class 1247 OID 16420)
-- Name: account_status_enum; Type: TYPE; Schema: core; Owner: hopelink_admin
--

CREATE TYPE core.account_status_enum AS ENUM (
    'Active',
    'Pending_Verification',
    'Suspended'
);


ALTER TYPE core.account_status_enum OWNER TO hopelink_admin;

--
-- TOC entry 904 (class 1247 OID 16478)
-- Name: document_type_enum; Type: TYPE; Schema: core; Owner: hopelink_admin
--

CREATE TYPE core.document_type_enum AS ENUM (
    'National_ID',
    'Social_Research',
    'Medical_Report',
    'Work_ID'
);


ALTER TYPE core.document_type_enum OWNER TO hopelink_admin;

--
-- TOC entry 880 (class 1247 OID 16391)
-- Name: facility_type_enum; Type: TYPE; Schema: core; Owner: hopelink_admin
--

CREATE TYPE core.facility_type_enum AS ENUM (
    'Hospital',
    'Blood_Bank',
    'Pharmacy',
    'Charity'
);


ALTER TYPE core.facility_type_enum OWNER TO hopelink_admin;

--
-- TOC entry 913 (class 1247 OID 16512)
-- Name: module_type_enum; Type: TYPE; Schema: core; Owner: hopelink_admin
--

CREATE TYPE core.module_type_enum AS ENUM (
    'Blood',
    'Medicine',
    'Device',
    'System'
);


ALTER TYPE core.module_type_enum OWNER TO hopelink_admin;

--
-- TOC entry 898 (class 1247 OID 16458)
-- Name: role_enum; Type: TYPE; Schema: core; Owner: hopelink_admin
--

CREATE TYPE core.role_enum AS ENUM (
    'Donor',
    'Beneficiary',
    'Facility_Staff',
    'Admin'
);


ALTER TYPE core.role_enum OWNER TO hopelink_admin;

--
-- TOC entry 907 (class 1247 OID 16488)
-- Name: verification_status_enum; Type: TYPE; Schema: core; Owner: hopelink_admin
--

CREATE TYPE core.verification_status_enum AS ENUM (
    'Pending',
    'Approved',
    'Rejected'
);


ALTER TYPE core.verification_status_enum OWNER TO hopelink_admin;

--
-- TOC entry 946 (class 1247 OID 16642)
-- Name: approval_stage_enum; Type: TYPE; Schema: donations; Owner: hopelink_admin
--

CREATE TYPE donations.approval_stage_enum AS ENUM (
    'AI_Checked',
    'Hospital_Review',
    'Cairo_Pending',
    'Approved',
    'Rejected'
);


ALTER TYPE donations.approval_stage_enum OWNER TO hopelink_admin;

--
-- TOC entry 940 (class 1247 OID 16628)
-- Name: category_enum; Type: TYPE; Schema: donations; Owner: hopelink_admin
--

CREATE TYPE donations.category_enum AS ENUM (
    'Medicine',
    'Medical_Device'
);


ALTER TYPE donations.category_enum OWNER TO hopelink_admin;

--
-- TOC entry 943 (class 1247 OID 16634)
-- Name: condition_status_enum; Type: TYPE; Schema: donations; Owner: hopelink_admin
--

CREATE TYPE donations.condition_status_enum AS ENUM (
    'New_Sealed',
    'Used_Like_New',
    'Used_Good'
);


ALTER TYPE donations.condition_status_enum OWNER TO hopelink_admin;

--
-- TOC entry 949 (class 1247 OID 16654)
-- Name: decision_status_enum; Type: TYPE; Schema: donations; Owner: hopelink_admin
--

CREATE TYPE donations.decision_status_enum AS ENUM (
    'Pending',
    'Approved',
    'Rejected'
);


ALTER TYPE donations.decision_status_enum OWNER TO hopelink_admin;

--
-- TOC entry 952 (class 1247 OID 16662)
-- Name: doc_type_enum; Type: TYPE; Schema: donations; Owner: hopelink_admin
--

CREATE TYPE donations.doc_type_enum AS ENUM (
    'Donation_Letter',
    'Warranty_Cert',
    'Package_Photo'
);


ALTER TYPE donations.doc_type_enum OWNER TO hopelink_admin;

--
-- TOC entry 982 (class 1247 OID 16814)
-- Name: delivery_status_enum; Type: TYPE; Schema: fulfillment; Owner: hopelink_admin
--

CREATE TYPE fulfillment.delivery_status_enum AS ENUM (
    'Pending_Pickup',
    'In_Transit',
    'Delivered',
    'Failed'
);


ALTER TYPE fulfillment.delivery_status_enum OWNER TO hopelink_admin;

--
-- TOC entry 985 (class 1247 OID 16824)
-- Name: doc_type_enum; Type: TYPE; Schema: fulfillment; Owner: hopelink_admin
--

CREATE TYPE fulfillment.doc_type_enum AS ENUM (
    'Prescription',
    'Medical_Report',
    'Hospital_Stamp'
);


ALTER TYPE fulfillment.doc_type_enum OWNER TO hopelink_admin;

--
-- TOC entry 991 (class 1247 OID 16840)
-- Name: match_status_enum; Type: TYPE; Schema: fulfillment; Owner: hopelink_admin
--

CREATE TYPE fulfillment.match_status_enum AS ENUM (
    'Suggested',
    'Accepted',
    'Declined',
    'Expired'
);


ALTER TYPE fulfillment.match_status_enum OWNER TO hopelink_admin;

--
-- TOC entry 976 (class 1247 OID 16794)
-- Name: priority_enum; Type: TYPE; Schema: fulfillment; Owner: hopelink_admin
--

CREATE TYPE fulfillment.priority_enum AS ENUM (
    'Normal',
    'Urgent',
    'Critical'
);


ALTER TYPE fulfillment.priority_enum OWNER TO hopelink_admin;

--
-- TOC entry 979 (class 1247 OID 16802)
-- Name: request_status_enum; Type: TYPE; Schema: fulfillment; Owner: hopelink_admin
--

CREATE TYPE fulfillment.request_status_enum AS ENUM (
    'Open',
    'Matched',
    'Partially_Fulfilled',
    'Completed',
    'Cancelled'
);


ALTER TYPE fulfillment.request_status_enum OWNER TO hopelink_admin;

--
-- TOC entry 973 (class 1247 OID 16786)
-- Name: request_type_enum; Type: TYPE; Schema: fulfillment; Owner: hopelink_admin
--

CREATE TYPE fulfillment.request_type_enum AS ENUM (
    'Blood',
    'Medicine',
    'Medical_Device'
);


ALTER TYPE fulfillment.request_type_enum OWNER TO hopelink_admin;

--
-- TOC entry 988 (class 1247 OID 16832)
-- Name: verification_status_enum; Type: TYPE; Schema: fulfillment; Owner: hopelink_admin
--

CREATE TYPE fulfillment.verification_status_enum AS ENUM (
    'Pending',
    'Approved',
    'Rejected'
);


ALTER TYPE fulfillment.verification_status_enum OWNER TO hopelink_admin;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 233 (class 1259 OID 16595)
-- Name: blood_assessments; Type: TABLE; Schema: blood; Owner: hopelink_admin
--

CREATE TABLE blood.blood_assessments (
    assessment_id integer NOT NULL,
    user_id integer NOT NULL,
    facility_id integer NOT NULL,
    questionnaire_answers jsonb NOT NULL,
    hemoglobin_level numeric(4,2) NOT NULL,
    blood_pressure character varying(20) NOT NULL,
    eligibility_status blood.eligibility_status_enum NOT NULL,
    next_eligible_date date
);


ALTER TABLE blood.blood_assessments OWNER TO hopelink_admin;

--
-- TOC entry 232 (class 1259 OID 16594)
-- Name: blood_assessments_assessment_id_seq; Type: SEQUENCE; Schema: blood; Owner: hopelink_admin
--

CREATE SEQUENCE blood.blood_assessments_assessment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE blood.blood_assessments_assessment_id_seq OWNER TO hopelink_admin;

--
-- TOC entry 3773 (class 0 OID 0)
-- Dependencies: 232
-- Name: blood_assessments_assessment_id_seq; Type: SEQUENCE OWNED BY; Schema: blood; Owner: hopelink_admin
--

ALTER SEQUENCE blood.blood_assessments_assessment_id_seq OWNED BY blood.blood_assessments.assessment_id;


--
-- TOC entry 235 (class 1259 OID 16614)
-- Name: blood_demand_forecasts; Type: TABLE; Schema: blood; Owner: hopelink_admin
--

CREATE TABLE blood.blood_demand_forecasts (
    forecast_id integer NOT NULL,
    facility_id integer NOT NULL,
    blood_group blood.full_blood_group_enum NOT NULL,
    forecast_date date NOT NULL,
    predicted_units integer NOT NULL,
    CONSTRAINT blood_demand_forecasts_predicted_units_check CHECK ((predicted_units >= 0))
);


ALTER TABLE blood.blood_demand_forecasts OWNER TO hopelink_admin;

--
-- TOC entry 234 (class 1259 OID 16613)
-- Name: blood_demand_forecasts_forecast_id_seq; Type: SEQUENCE; Schema: blood; Owner: hopelink_admin
--

CREATE SEQUENCE blood.blood_demand_forecasts_forecast_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE blood.blood_demand_forecasts_forecast_id_seq OWNER TO hopelink_admin;

--
-- TOC entry 3774 (class 0 OID 0)
-- Dependencies: 234
-- Name: blood_demand_forecasts_forecast_id_seq; Type: SEQUENCE OWNED BY; Schema: blood; Owner: hopelink_admin
--

ALTER SEQUENCE blood.blood_demand_forecasts_forecast_id_seq OWNED BY blood.blood_demand_forecasts.forecast_id;


--
-- TOC entry 231 (class 1259 OID 16580)
-- Name: blood_donor_profiles; Type: TABLE; Schema: blood; Owner: hopelink_admin
--

CREATE TABLE blood.blood_donor_profiles (
    profile_id integer NOT NULL,
    user_id integer NOT NULL,
    blood_group blood.blood_group_enum NOT NULL,
    rh_factor blood.rh_factor_enum NOT NULL,
    last_donation_date date,
    is_available boolean DEFAULT true
);


ALTER TABLE blood.blood_donor_profiles OWNER TO hopelink_admin;

--
-- TOC entry 230 (class 1259 OID 16579)
-- Name: blood_donor_profiles_profile_id_seq; Type: SEQUENCE; Schema: blood; Owner: hopelink_admin
--

CREATE SEQUENCE blood.blood_donor_profiles_profile_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE blood.blood_donor_profiles_profile_id_seq OWNER TO hopelink_admin;

--
-- TOC entry 3775 (class 0 OID 0)
-- Dependencies: 230
-- Name: blood_donor_profiles_profile_id_seq; Type: SEQUENCE OWNED BY; Schema: blood; Owner: hopelink_admin
--

ALTER SEQUENCE blood.blood_donor_profiles_profile_id_seq OWNED BY blood.blood_donor_profiles.profile_id;


--
-- TOC entry 220 (class 1259 OID 16400)
-- Name: facilities; Type: TABLE; Schema: core; Owner: hopelink_admin
--

CREATE TABLE core.facilities (
    facility_id integer NOT NULL,
    name character varying(150) NOT NULL,
    facility_type core.facility_type_enum NOT NULL,
    governorate character varying(100) NOT NULL,
    address text NOT NULL,
    latitude numeric(9,6),
    longitude numeric(9,6),
    is_verified boolean DEFAULT false
);


ALTER TABLE core.facilities OWNER TO hopelink_admin;

--
-- TOC entry 219 (class 1259 OID 16399)
-- Name: facilities_facility_id_seq; Type: SEQUENCE; Schema: core; Owner: hopelink_admin
--

CREATE SEQUENCE core.facilities_facility_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE core.facilities_facility_id_seq OWNER TO hopelink_admin;

--
-- TOC entry 3776 (class 0 OID 0)
-- Dependencies: 219
-- Name: facilities_facility_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: hopelink_admin
--

ALTER SEQUENCE core.facilities_facility_id_seq OWNED BY core.facilities.facility_id;


--
-- TOC entry 221 (class 1259 OID 16409)
-- Name: facility_phones; Type: TABLE; Schema: core; Owner: hopelink_admin
--

CREATE TABLE core.facility_phones (
    facility_id integer NOT NULL,
    contact_phone character varying(20) NOT NULL
);


ALTER TABLE core.facility_phones OWNER TO hopelink_admin;

--
-- TOC entry 229 (class 1259 OID 16522)
-- Name: notifications; Type: TABLE; Schema: core; Owner: hopelink_admin
--

CREATE TABLE core.notifications (
    notification_id integer NOT NULL,
    user_id integer NOT NULL,
    title character varying(150) NOT NULL,
    body text NOT NULL,
    module_type core.module_type_enum NOT NULL,
    reference_id integer,
    is_read boolean DEFAULT false,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE core.notifications OWNER TO hopelink_admin;

--
-- TOC entry 228 (class 1259 OID 16521)
-- Name: notifications_notification_id_seq; Type: SEQUENCE; Schema: core; Owner: hopelink_admin
--

CREATE SEQUENCE core.notifications_notification_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE core.notifications_notification_id_seq OWNER TO hopelink_admin;

--
-- TOC entry 3777 (class 0 OID 0)
-- Dependencies: 228
-- Name: notifications_notification_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: hopelink_admin
--

ALTER SEQUENCE core.notifications_notification_id_seq OWNED BY core.notifications.notification_id;


--
-- TOC entry 227 (class 1259 OID 16496)
-- Name: user_documents; Type: TABLE; Schema: core; Owner: hopelink_admin
--

CREATE TABLE core.user_documents (
    document_id integer NOT NULL,
    user_id integer NOT NULL,
    document_type core.document_type_enum NOT NULL,
    file_url text NOT NULL,
    verification_status core.verification_status_enum DEFAULT 'Pending'::core.verification_status_enum,
    uploaded_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE core.user_documents OWNER TO hopelink_admin;

--
-- TOC entry 226 (class 1259 OID 16495)
-- Name: user_documents_document_id_seq; Type: SEQUENCE; Schema: core; Owner: hopelink_admin
--

CREATE SEQUENCE core.user_documents_document_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE core.user_documents_document_id_seq OWNER TO hopelink_admin;

--
-- TOC entry 3778 (class 0 OID 0)
-- Dependencies: 226
-- Name: user_documents_document_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: hopelink_admin
--

ALTER SEQUENCE core.user_documents_document_id_seq OWNED BY core.user_documents.document_id;


--
-- TOC entry 224 (class 1259 OID 16447)
-- Name: user_phones; Type: TABLE; Schema: core; Owner: hopelink_admin
--

CREATE TABLE core.user_phones (
    user_id integer NOT NULL,
    phone character varying(20) NOT NULL
);


ALTER TABLE core.user_phones OWNER TO hopelink_admin;

--
-- TOC entry 225 (class 1259 OID 16467)
-- Name: user_roles; Type: TABLE; Schema: core; Owner: hopelink_admin
--

CREATE TABLE core.user_roles (
    user_id integer NOT NULL,
    role core.role_enum NOT NULL
);


ALTER TABLE core.user_roles OWNER TO hopelink_admin;

--
-- TOC entry 223 (class 1259 OID 16428)
-- Name: users; Type: TABLE; Schema: core; Owner: hopelink_admin
--

CREATE TABLE core.users (
    user_id integer NOT NULL,
    first_name character varying(50) NOT NULL,
    last_name character varying(50) NOT NULL,
    email character varying(150) NOT NULL,
    password_hash text NOT NULL,
    national_id_hash character varying(255) NOT NULL,
    fcm_token text,
    account_status core.account_status_enum DEFAULT 'Pending_Verification'::core.account_status_enum,
    facility_id integer,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE core.users OWNER TO hopelink_admin;

--
-- TOC entry 222 (class 1259 OID 16427)
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: core; Owner: hopelink_admin
--

CREATE SEQUENCE core.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE core.users_user_id_seq OWNER TO hopelink_admin;

--
-- TOC entry 3779 (class 0 OID 0)
-- Dependencies: 222
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: hopelink_admin
--

ALTER SEQUENCE core.users_user_id_seq OWNED BY core.users.user_id;


--
-- TOC entry 245 (class 1259 OID 16742)
-- Name: device_specifications; Type: TABLE; Schema: donations; Owner: hopelink_admin
--

CREATE TABLE donations.device_specifications (
    spec_id integer NOT NULL,
    item_id integer NOT NULL,
    device_model character varying(150) NOT NULL,
    serial_number character varying(100),
    power_requirements character varying(100),
    accessories_included text
);


ALTER TABLE donations.device_specifications OWNER TO hopelink_admin;

--
-- TOC entry 244 (class 1259 OID 16741)
-- Name: device_specifications_spec_id_seq; Type: SEQUENCE; Schema: donations; Owner: hopelink_admin
--

CREATE SEQUENCE donations.device_specifications_spec_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE donations.device_specifications_spec_id_seq OWNER TO hopelink_admin;

--
-- TOC entry 3780 (class 0 OID 0)
-- Dependencies: 244
-- Name: device_specifications_spec_id_seq; Type: SEQUENCE OWNED BY; Schema: donations; Owner: hopelink_admin
--

ALTER SEQUENCE donations.device_specifications_spec_id_seq OWNED BY donations.device_specifications.spec_id;


--
-- TOC entry 241 (class 1259 OID 16709)
-- Name: donation_approvals; Type: TABLE; Schema: donations; Owner: hopelink_admin
--

CREATE TABLE donations.donation_approvals (
    approval_id integer NOT NULL,
    item_id integer NOT NULL,
    hospital_status donations.decision_status_enum DEFAULT 'Pending'::donations.decision_status_enum,
    cairo_ref_number character varying(100),
    cairo_status donations.decision_status_enum DEFAULT 'Pending'::donations.decision_status_enum,
    decision_date timestamp without time zone
);


ALTER TABLE donations.donation_approvals OWNER TO hopelink_admin;

--
-- TOC entry 240 (class 1259 OID 16708)
-- Name: donation_approvals_approval_id_seq; Type: SEQUENCE; Schema: donations; Owner: hopelink_admin
--

CREATE SEQUENCE donations.donation_approvals_approval_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE donations.donation_approvals_approval_id_seq OWNER TO hopelink_admin;

--
-- TOC entry 3781 (class 0 OID 0)
-- Dependencies: 240
-- Name: donation_approvals_approval_id_seq; Type: SEQUENCE OWNED BY; Schema: donations; Owner: hopelink_admin
--

ALTER SEQUENCE donations.donation_approvals_approval_id_seq OWNED BY donations.donation_approvals.approval_id;


--
-- TOC entry 243 (class 1259 OID 16727)
-- Name: donation_documents; Type: TABLE; Schema: donations; Owner: hopelink_admin
--

CREATE TABLE donations.donation_documents (
    doc_id integer NOT NULL,
    item_id integer NOT NULL,
    doc_type donations.doc_type_enum NOT NULL,
    file_url text NOT NULL,
    uploaded_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE donations.donation_documents OWNER TO hopelink_admin;

--
-- TOC entry 242 (class 1259 OID 16726)
-- Name: donation_documents_doc_id_seq; Type: SEQUENCE; Schema: donations; Owner: hopelink_admin
--

CREATE SEQUENCE donations.donation_documents_doc_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE donations.donation_documents_doc_id_seq OWNER TO hopelink_admin;

--
-- TOC entry 3782 (class 0 OID 0)
-- Dependencies: 242
-- Name: donation_documents_doc_id_seq; Type: SEQUENCE OWNED BY; Schema: donations; Owner: hopelink_admin
--

ALTER SEQUENCE donations.donation_documents_doc_id_seq OWNED BY donations.donation_documents.doc_id;


--
-- TOC entry 237 (class 1259 OID 16670)
-- Name: donation_items; Type: TABLE; Schema: donations; Owner: hopelink_admin
--

CREATE TABLE donations.donation_items (
    item_id integer NOT NULL,
    donor_id integer NOT NULL,
    facility_id integer,
    category donations.category_enum NOT NULL,
    title character varying(150) NOT NULL,
    description text,
    quantity integer NOT NULL,
    condition_status donations.condition_status_enum NOT NULL,
    expiry_date date,
    batch_number character varying(100),
    approval_stage donations.approval_stage_enum DEFAULT 'AI_Checked'::donations.approval_stage_enum,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT donation_items_quantity_check CHECK ((quantity > 0))
);


ALTER TABLE donations.donation_items OWNER TO hopelink_admin;

--
-- TOC entry 236 (class 1259 OID 16669)
-- Name: donation_items_item_id_seq; Type: SEQUENCE; Schema: donations; Owner: hopelink_admin
--

CREATE SEQUENCE donations.donation_items_item_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE donations.donation_items_item_id_seq OWNER TO hopelink_admin;

--
-- TOC entry 3783 (class 0 OID 0)
-- Dependencies: 236
-- Name: donation_items_item_id_seq; Type: SEQUENCE OWNED BY; Schema: donations; Owner: hopelink_admin
--

ALTER SEQUENCE donations.donation_items_item_id_seq OWNED BY donations.donation_items.item_id;


--
-- TOC entry 247 (class 1259 OID 16758)
-- Name: item_inspections; Type: TABLE; Schema: donations; Owner: hopelink_admin
--

CREATE TABLE donations.item_inspections (
    inspection_id integer NOT NULL,
    item_id integer NOT NULL,
    inspector_id integer NOT NULL,
    has_warranty boolean DEFAULT false,
    warranty_expiry date,
    functional_score integer,
    inspector_notes text,
    inspected_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT item_inspections_functional_score_check CHECK (((functional_score >= 0) AND (functional_score <= 100)))
);


ALTER TABLE donations.item_inspections OWNER TO hopelink_admin;

--
-- TOC entry 246 (class 1259 OID 16757)
-- Name: item_inspections_inspection_id_seq; Type: SEQUENCE; Schema: donations; Owner: hopelink_admin
--

CREATE SEQUENCE donations.item_inspections_inspection_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE donations.item_inspections_inspection_id_seq OWNER TO hopelink_admin;

--
-- TOC entry 3784 (class 0 OID 0)
-- Dependencies: 246
-- Name: item_inspections_inspection_id_seq; Type: SEQUENCE OWNED BY; Schema: donations; Owner: hopelink_admin
--

ALTER SEQUENCE donations.item_inspections_inspection_id_seq OWNED BY donations.item_inspections.inspection_id;


--
-- TOC entry 239 (class 1259 OID 16692)
-- Name: medicine_ocr_logs; Type: TABLE; Schema: donations; Owner: hopelink_admin
--

CREATE TABLE donations.medicine_ocr_logs (
    ocr_id integer NOT NULL,
    item_id integer NOT NULL,
    extracted_name character varying(150),
    extracted_expiry date,
    extracted_batch character varying(100),
    confidence_score numeric(5,2),
    is_expired_flag boolean DEFAULT false,
    processed_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT medicine_ocr_logs_confidence_score_check CHECK (((confidence_score >= (0)::numeric) AND (confidence_score <= (100)::numeric)))
);


ALTER TABLE donations.medicine_ocr_logs OWNER TO hopelink_admin;

--
-- TOC entry 238 (class 1259 OID 16691)
-- Name: medicine_ocr_logs_ocr_id_seq; Type: SEQUENCE; Schema: donations; Owner: hopelink_admin
--

CREATE SEQUENCE donations.medicine_ocr_logs_ocr_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE donations.medicine_ocr_logs_ocr_id_seq OWNER TO hopelink_admin;

--
-- TOC entry 3785 (class 0 OID 0)
-- Dependencies: 238
-- Name: medicine_ocr_logs_ocr_id_seq; Type: SEQUENCE OWNED BY; Schema: donations; Owner: hopelink_admin
--

ALTER SEQUENCE donations.medicine_ocr_logs_ocr_id_seq OWNED BY donations.medicine_ocr_logs.ocr_id;


--
-- TOC entry 251 (class 1259 OID 16864)
-- Name: deliveries; Type: TABLE; Schema: fulfillment; Owner: hopelink_admin
--

CREATE TABLE fulfillment.deliveries (
    delivery_id integer NOT NULL,
    request_id integer NOT NULL,
    facility_id integer,
    item_id integer,
    delivery_status fulfillment.delivery_status_enum DEFAULT 'Pending_Pickup'::fulfillment.delivery_status_enum,
    proof_of_receipt_url text,
    delivered_at timestamp without time zone
);


ALTER TABLE fulfillment.deliveries OWNER TO hopelink_admin;

--
-- TOC entry 250 (class 1259 OID 16863)
-- Name: deliveries_delivery_id_seq; Type: SEQUENCE; Schema: fulfillment; Owner: hopelink_admin
--

CREATE SEQUENCE fulfillment.deliveries_delivery_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE fulfillment.deliveries_delivery_id_seq OWNER TO hopelink_admin;

--
-- TOC entry 3786 (class 0 OID 0)
-- Dependencies: 250
-- Name: deliveries_delivery_id_seq; Type: SEQUENCE OWNED BY; Schema: fulfillment; Owner: hopelink_admin
--

ALTER SEQUENCE fulfillment.deliveries_delivery_id_seq OWNED BY fulfillment.deliveries.delivery_id;


--
-- TOC entry 253 (class 1259 OID 16889)
-- Name: request_documents; Type: TABLE; Schema: fulfillment; Owner: hopelink_admin
--

CREATE TABLE fulfillment.request_documents (
    doc_id integer NOT NULL,
    request_id integer NOT NULL,
    document_type fulfillment.doc_type_enum NOT NULL,
    file_url text NOT NULL,
    verification_status fulfillment.verification_status_enum DEFAULT 'Pending'::fulfillment.verification_status_enum
);


ALTER TABLE fulfillment.request_documents OWNER TO hopelink_admin;

--
-- TOC entry 252 (class 1259 OID 16888)
-- Name: request_documents_doc_id_seq; Type: SEQUENCE; Schema: fulfillment; Owner: hopelink_admin
--

CREATE SEQUENCE fulfillment.request_documents_doc_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE fulfillment.request_documents_doc_id_seq OWNER TO hopelink_admin;

--
-- TOC entry 3787 (class 0 OID 0)
-- Dependencies: 252
-- Name: request_documents_doc_id_seq; Type: SEQUENCE OWNED BY; Schema: fulfillment; Owner: hopelink_admin
--

ALTER SEQUENCE fulfillment.request_documents_doc_id_seq OWNED BY fulfillment.request_documents.doc_id;


--
-- TOC entry 249 (class 1259 OID 16850)
-- Name: requests; Type: TABLE; Schema: fulfillment; Owner: hopelink_admin
--

CREATE TABLE fulfillment.requests (
    request_id integer NOT NULL,
    user_id integer NOT NULL,
    request_type fulfillment.request_type_enum NOT NULL,
    priority fulfillment.priority_enum DEFAULT 'Normal'::fulfillment.priority_enum,
    status fulfillment.request_status_enum DEFAULT 'Open'::fulfillment.request_status_enum,
    latitude numeric(9,6),
    longitude numeric(9,6)
);


ALTER TABLE fulfillment.requests OWNER TO hopelink_admin;

--
-- TOC entry 248 (class 1259 OID 16849)
-- Name: requests_request_id_seq; Type: SEQUENCE; Schema: fulfillment; Owner: hopelink_admin
--

CREATE SEQUENCE fulfillment.requests_request_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE fulfillment.requests_request_id_seq OWNER TO hopelink_admin;

--
-- TOC entry 3788 (class 0 OID 0)
-- Dependencies: 248
-- Name: requests_request_id_seq; Type: SEQUENCE OWNED BY; Schema: fulfillment; Owner: hopelink_admin
--

ALTER SEQUENCE fulfillment.requests_request_id_seq OWNED BY fulfillment.requests.request_id;


--
-- TOC entry 255 (class 1259 OID 16904)
-- Name: smart_matches; Type: TABLE; Schema: fulfillment; Owner: hopelink_admin
--

CREATE TABLE fulfillment.smart_matches (
    match_id integer NOT NULL,
    request_id integer NOT NULL,
    match_score numeric(5,2) NOT NULL,
    distance_km numeric(8,2) NOT NULL,
    match_status fulfillment.match_status_enum DEFAULT 'Suggested'::fulfillment.match_status_enum,
    CONSTRAINT smart_matches_distance_km_check CHECK ((distance_km >= (0)::numeric)),
    CONSTRAINT smart_matches_match_score_check CHECK (((match_score >= (0)::numeric) AND (match_score <= (100)::numeric)))
);


ALTER TABLE fulfillment.smart_matches OWNER TO hopelink_admin;

--
-- TOC entry 254 (class 1259 OID 16903)
-- Name: smart_matches_match_id_seq; Type: SEQUENCE; Schema: fulfillment; Owner: hopelink_admin
--

CREATE SEQUENCE fulfillment.smart_matches_match_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE fulfillment.smart_matches_match_id_seq OWNER TO hopelink_admin;

--
-- TOC entry 3789 (class 0 OID 0)
-- Dependencies: 254
-- Name: smart_matches_match_id_seq; Type: SEQUENCE OWNED BY; Schema: fulfillment; Owner: hopelink_admin
--

ALTER SEQUENCE fulfillment.smart_matches_match_id_seq OWNED BY fulfillment.smart_matches.match_id;


--
-- TOC entry 3476 (class 2604 OID 16598)
-- Name: blood_assessments assessment_id; Type: DEFAULT; Schema: blood; Owner: hopelink_admin
--

ALTER TABLE ONLY blood.blood_assessments ALTER COLUMN assessment_id SET DEFAULT nextval('blood.blood_assessments_assessment_id_seq'::regclass);


--
-- TOC entry 3477 (class 2604 OID 16617)
-- Name: blood_demand_forecasts forecast_id; Type: DEFAULT; Schema: blood; Owner: hopelink_admin
--

ALTER TABLE ONLY blood.blood_demand_forecasts ALTER COLUMN forecast_id SET DEFAULT nextval('blood.blood_demand_forecasts_forecast_id_seq'::regclass);


--
-- TOC entry 3474 (class 2604 OID 16583)
-- Name: blood_donor_profiles profile_id; Type: DEFAULT; Schema: blood; Owner: hopelink_admin
--

ALTER TABLE ONLY blood.blood_donor_profiles ALTER COLUMN profile_id SET DEFAULT nextval('blood.blood_donor_profiles_profile_id_seq'::regclass);


--
-- TOC entry 3463 (class 2604 OID 16403)
-- Name: facilities facility_id; Type: DEFAULT; Schema: core; Owner: hopelink_admin
--

ALTER TABLE ONLY core.facilities ALTER COLUMN facility_id SET DEFAULT nextval('core.facilities_facility_id_seq'::regclass);


--
-- TOC entry 3471 (class 2604 OID 16525)
-- Name: notifications notification_id; Type: DEFAULT; Schema: core; Owner: hopelink_admin
--

ALTER TABLE ONLY core.notifications ALTER COLUMN notification_id SET DEFAULT nextval('core.notifications_notification_id_seq'::regclass);


--
-- TOC entry 3468 (class 2604 OID 16499)
-- Name: user_documents document_id; Type: DEFAULT; Schema: core; Owner: hopelink_admin
--

ALTER TABLE ONLY core.user_documents ALTER COLUMN document_id SET DEFAULT nextval('core.user_documents_document_id_seq'::regclass);


--
-- TOC entry 3465 (class 2604 OID 16431)
-- Name: users user_id; Type: DEFAULT; Schema: core; Owner: hopelink_admin
--

ALTER TABLE ONLY core.users ALTER COLUMN user_id SET DEFAULT nextval('core.users_user_id_seq'::regclass);


--
-- TOC entry 3489 (class 2604 OID 16745)
-- Name: device_specifications spec_id; Type: DEFAULT; Schema: donations; Owner: hopelink_admin
--

ALTER TABLE ONLY donations.device_specifications ALTER COLUMN spec_id SET DEFAULT nextval('donations.device_specifications_spec_id_seq'::regclass);


--
-- TOC entry 3484 (class 2604 OID 16712)
-- Name: donation_approvals approval_id; Type: DEFAULT; Schema: donations; Owner: hopelink_admin
--

ALTER TABLE ONLY donations.donation_approvals ALTER COLUMN approval_id SET DEFAULT nextval('donations.donation_approvals_approval_id_seq'::regclass);


--
-- TOC entry 3487 (class 2604 OID 16730)
-- Name: donation_documents doc_id; Type: DEFAULT; Schema: donations; Owner: hopelink_admin
--

ALTER TABLE ONLY donations.donation_documents ALTER COLUMN doc_id SET DEFAULT nextval('donations.donation_documents_doc_id_seq'::regclass);


--
-- TOC entry 3478 (class 2604 OID 16673)
-- Name: donation_items item_id; Type: DEFAULT; Schema: donations; Owner: hopelink_admin
--

ALTER TABLE ONLY donations.donation_items ALTER COLUMN item_id SET DEFAULT nextval('donations.donation_items_item_id_seq'::regclass);


--
-- TOC entry 3490 (class 2604 OID 16761)
-- Name: item_inspections inspection_id; Type: DEFAULT; Schema: donations; Owner: hopelink_admin
--

ALTER TABLE ONLY donations.item_inspections ALTER COLUMN inspection_id SET DEFAULT nextval('donations.item_inspections_inspection_id_seq'::regclass);


--
-- TOC entry 3481 (class 2604 OID 16695)
-- Name: medicine_ocr_logs ocr_id; Type: DEFAULT; Schema: donations; Owner: hopelink_admin
--

ALTER TABLE ONLY donations.medicine_ocr_logs ALTER COLUMN ocr_id SET DEFAULT nextval('donations.medicine_ocr_logs_ocr_id_seq'::regclass);


--
-- TOC entry 3496 (class 2604 OID 16867)
-- Name: deliveries delivery_id; Type: DEFAULT; Schema: fulfillment; Owner: hopelink_admin
--

ALTER TABLE ONLY fulfillment.deliveries ALTER COLUMN delivery_id SET DEFAULT nextval('fulfillment.deliveries_delivery_id_seq'::regclass);


--
-- TOC entry 3498 (class 2604 OID 16892)
-- Name: request_documents doc_id; Type: DEFAULT; Schema: fulfillment; Owner: hopelink_admin
--

ALTER TABLE ONLY fulfillment.request_documents ALTER COLUMN doc_id SET DEFAULT nextval('fulfillment.request_documents_doc_id_seq'::regclass);


--
-- TOC entry 3493 (class 2604 OID 16853)
-- Name: requests request_id; Type: DEFAULT; Schema: fulfillment; Owner: hopelink_admin
--

ALTER TABLE ONLY fulfillment.requests ALTER COLUMN request_id SET DEFAULT nextval('fulfillment.requests_request_id_seq'::regclass);


--
-- TOC entry 3500 (class 2604 OID 16907)
-- Name: smart_matches match_id; Type: DEFAULT; Schema: fulfillment; Owner: hopelink_admin
--

ALTER TABLE ONLY fulfillment.smart_matches ALTER COLUMN match_id SET DEFAULT nextval('fulfillment.smart_matches_match_id_seq'::regclass);


--
-- TOC entry 3745 (class 0 OID 16595)
-- Dependencies: 233
-- Data for Name: blood_assessments; Type: TABLE DATA; Schema: blood; Owner: hopelink_admin
--

COPY blood.blood_assessments (assessment_id, user_id, facility_id, questionnaire_answers, hemoglobin_level, blood_pressure, eligibility_status, next_eligible_date) FROM stdin;
\.


--
-- TOC entry 3747 (class 0 OID 16614)
-- Dependencies: 235
-- Data for Name: blood_demand_forecasts; Type: TABLE DATA; Schema: blood; Owner: hopelink_admin
--

COPY blood.blood_demand_forecasts (forecast_id, facility_id, blood_group, forecast_date, predicted_units) FROM stdin;
\.


--
-- TOC entry 3743 (class 0 OID 16580)
-- Dependencies: 231
-- Data for Name: blood_donor_profiles; Type: TABLE DATA; Schema: blood; Owner: hopelink_admin
--

COPY blood.blood_donor_profiles (profile_id, user_id, blood_group, rh_factor, last_donation_date, is_available) FROM stdin;
\.


--
-- TOC entry 3732 (class 0 OID 16400)
-- Dependencies: 220
-- Data for Name: facilities; Type: TABLE DATA; Schema: core; Owner: hopelink_admin
--

COPY core.facilities (facility_id, name, facility_type, governorate, address, latitude, longitude, is_verified) FROM stdin;
\.


--
-- TOC entry 3733 (class 0 OID 16409)
-- Dependencies: 221
-- Data for Name: facility_phones; Type: TABLE DATA; Schema: core; Owner: hopelink_admin
--

COPY core.facility_phones (facility_id, contact_phone) FROM stdin;
\.


--
-- TOC entry 3741 (class 0 OID 16522)
-- Dependencies: 229
-- Data for Name: notifications; Type: TABLE DATA; Schema: core; Owner: hopelink_admin
--

COPY core.notifications (notification_id, user_id, title, body, module_type, reference_id, is_read, created_at) FROM stdin;
\.


--
-- TOC entry 3739 (class 0 OID 16496)
-- Dependencies: 227
-- Data for Name: user_documents; Type: TABLE DATA; Schema: core; Owner: hopelink_admin
--

COPY core.user_documents (document_id, user_id, document_type, file_url, verification_status, uploaded_at) FROM stdin;
\.


--
-- TOC entry 3736 (class 0 OID 16447)
-- Dependencies: 224
-- Data for Name: user_phones; Type: TABLE DATA; Schema: core; Owner: hopelink_admin
--

COPY core.user_phones (user_id, phone) FROM stdin;
\.


--
-- TOC entry 3737 (class 0 OID 16467)
-- Dependencies: 225
-- Data for Name: user_roles; Type: TABLE DATA; Schema: core; Owner: hopelink_admin
--

COPY core.user_roles (user_id, role) FROM stdin;
\.


--
-- TOC entry 3735 (class 0 OID 16428)
-- Dependencies: 223
-- Data for Name: users; Type: TABLE DATA; Schema: core; Owner: hopelink_admin
--

COPY core.users (user_id, first_name, last_name, email, password_hash, national_id_hash, fcm_token, account_status, facility_id, created_at) FROM stdin;
\.


--
-- TOC entry 3757 (class 0 OID 16742)
-- Dependencies: 245
-- Data for Name: device_specifications; Type: TABLE DATA; Schema: donations; Owner: hopelink_admin
--

COPY donations.device_specifications (spec_id, item_id, device_model, serial_number, power_requirements, accessories_included) FROM stdin;
\.


--
-- TOC entry 3753 (class 0 OID 16709)
-- Dependencies: 241
-- Data for Name: donation_approvals; Type: TABLE DATA; Schema: donations; Owner: hopelink_admin
--

COPY donations.donation_approvals (approval_id, item_id, hospital_status, cairo_ref_number, cairo_status, decision_date) FROM stdin;
\.


--
-- TOC entry 3755 (class 0 OID 16727)
-- Dependencies: 243
-- Data for Name: donation_documents; Type: TABLE DATA; Schema: donations; Owner: hopelink_admin
--

COPY donations.donation_documents (doc_id, item_id, doc_type, file_url, uploaded_at) FROM stdin;
\.


--
-- TOC entry 3749 (class 0 OID 16670)
-- Dependencies: 237
-- Data for Name: donation_items; Type: TABLE DATA; Schema: donations; Owner: hopelink_admin
--

COPY donations.donation_items (item_id, donor_id, facility_id, category, title, description, quantity, condition_status, expiry_date, batch_number, approval_stage, created_at) FROM stdin;
\.


--
-- TOC entry 3759 (class 0 OID 16758)
-- Dependencies: 247
-- Data for Name: item_inspections; Type: TABLE DATA; Schema: donations; Owner: hopelink_admin
--

COPY donations.item_inspections (inspection_id, item_id, inspector_id, has_warranty, warranty_expiry, functional_score, inspector_notes, inspected_at) FROM stdin;
\.


--
-- TOC entry 3751 (class 0 OID 16692)
-- Dependencies: 239
-- Data for Name: medicine_ocr_logs; Type: TABLE DATA; Schema: donations; Owner: hopelink_admin
--

COPY donations.medicine_ocr_logs (ocr_id, item_id, extracted_name, extracted_expiry, extracted_batch, confidence_score, is_expired_flag, processed_at) FROM stdin;
\.


--
-- TOC entry 3763 (class 0 OID 16864)
-- Dependencies: 251
-- Data for Name: deliveries; Type: TABLE DATA; Schema: fulfillment; Owner: hopelink_admin
--

COPY fulfillment.deliveries (delivery_id, request_id, facility_id, item_id, delivery_status, proof_of_receipt_url, delivered_at) FROM stdin;
\.


--
-- TOC entry 3765 (class 0 OID 16889)
-- Dependencies: 253
-- Data for Name: request_documents; Type: TABLE DATA; Schema: fulfillment; Owner: hopelink_admin
--

COPY fulfillment.request_documents (doc_id, request_id, document_type, file_url, verification_status) FROM stdin;
\.


--
-- TOC entry 3761 (class 0 OID 16850)
-- Dependencies: 249
-- Data for Name: requests; Type: TABLE DATA; Schema: fulfillment; Owner: hopelink_admin
--

COPY fulfillment.requests (request_id, user_id, request_type, priority, status, latitude, longitude) FROM stdin;
\.


--
-- TOC entry 3767 (class 0 OID 16904)
-- Dependencies: 255
-- Data for Name: smart_matches; Type: TABLE DATA; Schema: fulfillment; Owner: hopelink_admin
--

COPY fulfillment.smart_matches (match_id, request_id, match_score, distance_km, match_status) FROM stdin;
\.


--
-- TOC entry 3790 (class 0 OID 0)
-- Dependencies: 232
-- Name: blood_assessments_assessment_id_seq; Type: SEQUENCE SET; Schema: blood; Owner: hopelink_admin
--

SELECT pg_catalog.setval('blood.blood_assessments_assessment_id_seq', 1, false);


--
-- TOC entry 3791 (class 0 OID 0)
-- Dependencies: 234
-- Name: blood_demand_forecasts_forecast_id_seq; Type: SEQUENCE SET; Schema: blood; Owner: hopelink_admin
--

SELECT pg_catalog.setval('blood.blood_demand_forecasts_forecast_id_seq', 1, false);


--
-- TOC entry 3792 (class 0 OID 0)
-- Dependencies: 230
-- Name: blood_donor_profiles_profile_id_seq; Type: SEQUENCE SET; Schema: blood; Owner: hopelink_admin
--

SELECT pg_catalog.setval('blood.blood_donor_profiles_profile_id_seq', 1, false);


--
-- TOC entry 3793 (class 0 OID 0)
-- Dependencies: 219
-- Name: facilities_facility_id_seq; Type: SEQUENCE SET; Schema: core; Owner: hopelink_admin
--

SELECT pg_catalog.setval('core.facilities_facility_id_seq', 1, false);


--
-- TOC entry 3794 (class 0 OID 0)
-- Dependencies: 228
-- Name: notifications_notification_id_seq; Type: SEQUENCE SET; Schema: core; Owner: hopelink_admin
--

SELECT pg_catalog.setval('core.notifications_notification_id_seq', 1, false);


--
-- TOC entry 3795 (class 0 OID 0)
-- Dependencies: 226
-- Name: user_documents_document_id_seq; Type: SEQUENCE SET; Schema: core; Owner: hopelink_admin
--

SELECT pg_catalog.setval('core.user_documents_document_id_seq', 1, false);


--
-- TOC entry 3796 (class 0 OID 0)
-- Dependencies: 222
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: core; Owner: hopelink_admin
--

SELECT pg_catalog.setval('core.users_user_id_seq', 1, false);


--
-- TOC entry 3797 (class 0 OID 0)
-- Dependencies: 244
-- Name: device_specifications_spec_id_seq; Type: SEQUENCE SET; Schema: donations; Owner: hopelink_admin
--

SELECT pg_catalog.setval('donations.device_specifications_spec_id_seq', 1, false);


--
-- TOC entry 3798 (class 0 OID 0)
-- Dependencies: 240
-- Name: donation_approvals_approval_id_seq; Type: SEQUENCE SET; Schema: donations; Owner: hopelink_admin
--

SELECT pg_catalog.setval('donations.donation_approvals_approval_id_seq', 1, false);


--
-- TOC entry 3799 (class 0 OID 0)
-- Dependencies: 242
-- Name: donation_documents_doc_id_seq; Type: SEQUENCE SET; Schema: donations; Owner: hopelink_admin
--

SELECT pg_catalog.setval('donations.donation_documents_doc_id_seq', 1, false);


--
-- TOC entry 3800 (class 0 OID 0)
-- Dependencies: 236
-- Name: donation_items_item_id_seq; Type: SEQUENCE SET; Schema: donations; Owner: hopelink_admin
--

SELECT pg_catalog.setval('donations.donation_items_item_id_seq', 1, false);


--
-- TOC entry 3801 (class 0 OID 0)
-- Dependencies: 246
-- Name: item_inspections_inspection_id_seq; Type: SEQUENCE SET; Schema: donations; Owner: hopelink_admin
--

SELECT pg_catalog.setval('donations.item_inspections_inspection_id_seq', 1, false);


--
-- TOC entry 3802 (class 0 OID 0)
-- Dependencies: 238
-- Name: medicine_ocr_logs_ocr_id_seq; Type: SEQUENCE SET; Schema: donations; Owner: hopelink_admin
--

SELECT pg_catalog.setval('donations.medicine_ocr_logs_ocr_id_seq', 1, false);


--
-- TOC entry 3803 (class 0 OID 0)
-- Dependencies: 250
-- Name: deliveries_delivery_id_seq; Type: SEQUENCE SET; Schema: fulfillment; Owner: hopelink_admin
--

SELECT pg_catalog.setval('fulfillment.deliveries_delivery_id_seq', 1, false);


--
-- TOC entry 3804 (class 0 OID 0)
-- Dependencies: 252
-- Name: request_documents_doc_id_seq; Type: SEQUENCE SET; Schema: fulfillment; Owner: hopelink_admin
--

SELECT pg_catalog.setval('fulfillment.request_documents_doc_id_seq', 1, false);


--
-- TOC entry 3805 (class 0 OID 0)
-- Dependencies: 248
-- Name: requests_request_id_seq; Type: SEQUENCE SET; Schema: fulfillment; Owner: hopelink_admin
--

SELECT pg_catalog.setval('fulfillment.requests_request_id_seq', 1, false);


--
-- TOC entry 3806 (class 0 OID 0)
-- Dependencies: 254
-- Name: smart_matches_match_id_seq; Type: SEQUENCE SET; Schema: fulfillment; Owner: hopelink_admin
--

SELECT pg_catalog.setval('fulfillment.smart_matches_match_id_seq', 1, false);


--
-- TOC entry 3531 (class 2606 OID 16602)
-- Name: blood_assessments blood_assessments_pkey; Type: CONSTRAINT; Schema: blood; Owner: hopelink_admin
--

ALTER TABLE ONLY blood.blood_assessments
    ADD CONSTRAINT blood_assessments_pkey PRIMARY KEY (assessment_id);


--
-- TOC entry 3533 (class 2606 OID 16620)
-- Name: blood_demand_forecasts blood_demand_forecasts_pkey; Type: CONSTRAINT; Schema: blood; Owner: hopelink_admin
--

ALTER TABLE ONLY blood.blood_demand_forecasts
    ADD CONSTRAINT blood_demand_forecasts_pkey PRIMARY KEY (forecast_id);


--
-- TOC entry 3527 (class 2606 OID 16586)
-- Name: blood_donor_profiles blood_donor_profiles_pkey; Type: CONSTRAINT; Schema: blood; Owner: hopelink_admin
--

ALTER TABLE ONLY blood.blood_donor_profiles
    ADD CONSTRAINT blood_donor_profiles_pkey PRIMARY KEY (profile_id);


--
-- TOC entry 3529 (class 2606 OID 16588)
-- Name: blood_donor_profiles blood_donor_profiles_user_id_key; Type: CONSTRAINT; Schema: blood; Owner: hopelink_admin
--

ALTER TABLE ONLY blood.blood_donor_profiles
    ADD CONSTRAINT blood_donor_profiles_user_id_key UNIQUE (user_id);


--
-- TOC entry 3509 (class 2606 OID 16408)
-- Name: facilities facilities_pkey; Type: CONSTRAINT; Schema: core; Owner: hopelink_admin
--

ALTER TABLE ONLY core.facilities
    ADD CONSTRAINT facilities_pkey PRIMARY KEY (facility_id);


--
-- TOC entry 3511 (class 2606 OID 16413)
-- Name: facility_phones facility_phones_pkey; Type: CONSTRAINT; Schema: core; Owner: hopelink_admin
--

ALTER TABLE ONLY core.facility_phones
    ADD CONSTRAINT facility_phones_pkey PRIMARY KEY (facility_id, contact_phone);


--
-- TOC entry 3525 (class 2606 OID 16531)
-- Name: notifications notifications_pkey; Type: CONSTRAINT; Schema: core; Owner: hopelink_admin
--

ALTER TABLE ONLY core.notifications
    ADD CONSTRAINT notifications_pkey PRIMARY KEY (notification_id);


--
-- TOC entry 3523 (class 2606 OID 16505)
-- Name: user_documents user_documents_pkey; Type: CONSTRAINT; Schema: core; Owner: hopelink_admin
--

ALTER TABLE ONLY core.user_documents
    ADD CONSTRAINT user_documents_pkey PRIMARY KEY (document_id);


--
-- TOC entry 3519 (class 2606 OID 16451)
-- Name: user_phones user_phones_pkey; Type: CONSTRAINT; Schema: core; Owner: hopelink_admin
--

ALTER TABLE ONLY core.user_phones
    ADD CONSTRAINT user_phones_pkey PRIMARY KEY (user_id, phone);


--
-- TOC entry 3521 (class 2606 OID 16471)
-- Name: user_roles user_roles_pkey; Type: CONSTRAINT; Schema: core; Owner: hopelink_admin
--

ALTER TABLE ONLY core.user_roles
    ADD CONSTRAINT user_roles_pkey PRIMARY KEY (user_id, role);


--
-- TOC entry 3513 (class 2606 OID 16439)
-- Name: users users_email_key; Type: CONSTRAINT; Schema: core; Owner: hopelink_admin
--

ALTER TABLE ONLY core.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- TOC entry 3515 (class 2606 OID 16441)
-- Name: users users_national_id_hash_key; Type: CONSTRAINT; Schema: core; Owner: hopelink_admin
--

ALTER TABLE ONLY core.users
    ADD CONSTRAINT users_national_id_hash_key UNIQUE (national_id_hash);


--
-- TOC entry 3517 (class 2606 OID 16437)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: core; Owner: hopelink_admin
--

ALTER TABLE ONLY core.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- TOC entry 3549 (class 2606 OID 16751)
-- Name: device_specifications device_specifications_item_id_key; Type: CONSTRAINT; Schema: donations; Owner: hopelink_admin
--

ALTER TABLE ONLY donations.device_specifications
    ADD CONSTRAINT device_specifications_item_id_key UNIQUE (item_id);


--
-- TOC entry 3551 (class 2606 OID 16749)
-- Name: device_specifications device_specifications_pkey; Type: CONSTRAINT; Schema: donations; Owner: hopelink_admin
--

ALTER TABLE ONLY donations.device_specifications
    ADD CONSTRAINT device_specifications_pkey PRIMARY KEY (spec_id);


--
-- TOC entry 3541 (class 2606 OID 16720)
-- Name: donation_approvals donation_approvals_cairo_ref_number_key; Type: CONSTRAINT; Schema: donations; Owner: hopelink_admin
--

ALTER TABLE ONLY donations.donation_approvals
    ADD CONSTRAINT donation_approvals_cairo_ref_number_key UNIQUE (cairo_ref_number);


--
-- TOC entry 3543 (class 2606 OID 16718)
-- Name: donation_approvals donation_approvals_item_id_key; Type: CONSTRAINT; Schema: donations; Owner: hopelink_admin
--

ALTER TABLE ONLY donations.donation_approvals
    ADD CONSTRAINT donation_approvals_item_id_key UNIQUE (item_id);


--
-- TOC entry 3545 (class 2606 OID 16716)
-- Name: donation_approvals donation_approvals_pkey; Type: CONSTRAINT; Schema: donations; Owner: hopelink_admin
--

ALTER TABLE ONLY donations.donation_approvals
    ADD CONSTRAINT donation_approvals_pkey PRIMARY KEY (approval_id);


--
-- TOC entry 3547 (class 2606 OID 16735)
-- Name: donation_documents donation_documents_pkey; Type: CONSTRAINT; Schema: donations; Owner: hopelink_admin
--

ALTER TABLE ONLY donations.donation_documents
    ADD CONSTRAINT donation_documents_pkey PRIMARY KEY (doc_id);


--
-- TOC entry 3535 (class 2606 OID 16680)
-- Name: donation_items donation_items_pkey; Type: CONSTRAINT; Schema: donations; Owner: hopelink_admin
--

ALTER TABLE ONLY donations.donation_items
    ADD CONSTRAINT donation_items_pkey PRIMARY KEY (item_id);


--
-- TOC entry 3553 (class 2606 OID 16770)
-- Name: item_inspections item_inspections_item_id_key; Type: CONSTRAINT; Schema: donations; Owner: hopelink_admin
--

ALTER TABLE ONLY donations.item_inspections
    ADD CONSTRAINT item_inspections_item_id_key UNIQUE (item_id);


--
-- TOC entry 3555 (class 2606 OID 16768)
-- Name: item_inspections item_inspections_pkey; Type: CONSTRAINT; Schema: donations; Owner: hopelink_admin
--

ALTER TABLE ONLY donations.item_inspections
    ADD CONSTRAINT item_inspections_pkey PRIMARY KEY (inspection_id);


--
-- TOC entry 3537 (class 2606 OID 16702)
-- Name: medicine_ocr_logs medicine_ocr_logs_item_id_key; Type: CONSTRAINT; Schema: donations; Owner: hopelink_admin
--

ALTER TABLE ONLY donations.medicine_ocr_logs
    ADD CONSTRAINT medicine_ocr_logs_item_id_key UNIQUE (item_id);


--
-- TOC entry 3539 (class 2606 OID 16700)
-- Name: medicine_ocr_logs medicine_ocr_logs_pkey; Type: CONSTRAINT; Schema: donations; Owner: hopelink_admin
--

ALTER TABLE ONLY donations.medicine_ocr_logs
    ADD CONSTRAINT medicine_ocr_logs_pkey PRIMARY KEY (ocr_id);


--
-- TOC entry 3559 (class 2606 OID 16872)
-- Name: deliveries deliveries_pkey; Type: CONSTRAINT; Schema: fulfillment; Owner: hopelink_admin
--

ALTER TABLE ONLY fulfillment.deliveries
    ADD CONSTRAINT deliveries_pkey PRIMARY KEY (delivery_id);


--
-- TOC entry 3561 (class 2606 OID 16897)
-- Name: request_documents request_documents_pkey; Type: CONSTRAINT; Schema: fulfillment; Owner: hopelink_admin
--

ALTER TABLE ONLY fulfillment.request_documents
    ADD CONSTRAINT request_documents_pkey PRIMARY KEY (doc_id);


--
-- TOC entry 3557 (class 2606 OID 16857)
-- Name: requests requests_pkey; Type: CONSTRAINT; Schema: fulfillment; Owner: hopelink_admin
--

ALTER TABLE ONLY fulfillment.requests
    ADD CONSTRAINT requests_pkey PRIMARY KEY (request_id);


--
-- TOC entry 3563 (class 2606 OID 16912)
-- Name: smart_matches smart_matches_pkey; Type: CONSTRAINT; Schema: fulfillment; Owner: hopelink_admin
--

ALTER TABLE ONLY fulfillment.smart_matches
    ADD CONSTRAINT smart_matches_pkey PRIMARY KEY (match_id);


--
-- TOC entry 3571 (class 2606 OID 16608)
-- Name: blood_assessments fk_assessments_facility; Type: FK CONSTRAINT; Schema: blood; Owner: hopelink_admin
--

ALTER TABLE ONLY blood.blood_assessments
    ADD CONSTRAINT fk_assessments_facility FOREIGN KEY (facility_id) REFERENCES core.facilities(facility_id) ON DELETE RESTRICT;


--
-- TOC entry 3572 (class 2606 OID 16603)
-- Name: blood_assessments fk_assessments_user; Type: FK CONSTRAINT; Schema: blood; Owner: hopelink_admin
--

ALTER TABLE ONLY blood.blood_assessments
    ADD CONSTRAINT fk_assessments_user FOREIGN KEY (user_id) REFERENCES core.users(user_id) ON DELETE CASCADE;


--
-- TOC entry 3570 (class 2606 OID 16589)
-- Name: blood_donor_profiles fk_donor_profiles_user; Type: FK CONSTRAINT; Schema: blood; Owner: hopelink_admin
--

ALTER TABLE ONLY blood.blood_donor_profiles
    ADD CONSTRAINT fk_donor_profiles_user FOREIGN KEY (user_id) REFERENCES core.users(user_id) ON DELETE CASCADE;


--
-- TOC entry 3573 (class 2606 OID 16621)
-- Name: blood_demand_forecasts fk_forecasts_facility; Type: FK CONSTRAINT; Schema: blood; Owner: hopelink_admin
--

ALTER TABLE ONLY blood.blood_demand_forecasts
    ADD CONSTRAINT fk_forecasts_facility FOREIGN KEY (facility_id) REFERENCES core.facilities(facility_id) ON DELETE CASCADE;


--
-- TOC entry 3564 (class 2606 OID 16414)
-- Name: facility_phones fk_facility_phones_facility; Type: FK CONSTRAINT; Schema: core; Owner: hopelink_admin
--

ALTER TABLE ONLY core.facility_phones
    ADD CONSTRAINT fk_facility_phones_facility FOREIGN KEY (facility_id) REFERENCES core.facilities(facility_id) ON DELETE CASCADE;


--
-- TOC entry 3569 (class 2606 OID 16532)
-- Name: notifications fk_notifications_user; Type: FK CONSTRAINT; Schema: core; Owner: hopelink_admin
--

ALTER TABLE ONLY core.notifications
    ADD CONSTRAINT fk_notifications_user FOREIGN KEY (user_id) REFERENCES core.users(user_id) ON DELETE CASCADE;


--
-- TOC entry 3568 (class 2606 OID 16506)
-- Name: user_documents fk_user_documents_user; Type: FK CONSTRAINT; Schema: core; Owner: hopelink_admin
--

ALTER TABLE ONLY core.user_documents
    ADD CONSTRAINT fk_user_documents_user FOREIGN KEY (user_id) REFERENCES core.users(user_id) ON DELETE CASCADE;


--
-- TOC entry 3566 (class 2606 OID 16452)
-- Name: user_phones fk_user_phones_user; Type: FK CONSTRAINT; Schema: core; Owner: hopelink_admin
--

ALTER TABLE ONLY core.user_phones
    ADD CONSTRAINT fk_user_phones_user FOREIGN KEY (user_id) REFERENCES core.users(user_id) ON DELETE CASCADE;


--
-- TOC entry 3567 (class 2606 OID 16472)
-- Name: user_roles fk_user_roles_user; Type: FK CONSTRAINT; Schema: core; Owner: hopelink_admin
--

ALTER TABLE ONLY core.user_roles
    ADD CONSTRAINT fk_user_roles_user FOREIGN KEY (user_id) REFERENCES core.users(user_id) ON DELETE CASCADE;


--
-- TOC entry 3565 (class 2606 OID 16442)
-- Name: users fk_users_facility; Type: FK CONSTRAINT; Schema: core; Owner: hopelink_admin
--

ALTER TABLE ONLY core.users
    ADD CONSTRAINT fk_users_facility FOREIGN KEY (facility_id) REFERENCES core.facilities(facility_id) ON DELETE SET NULL;


--
-- TOC entry 3577 (class 2606 OID 16721)
-- Name: donation_approvals fk_approvals_item; Type: FK CONSTRAINT; Schema: donations; Owner: hopelink_admin
--

ALTER TABLE ONLY donations.donation_approvals
    ADD CONSTRAINT fk_approvals_item FOREIGN KEY (item_id) REFERENCES donations.donation_items(item_id) ON DELETE CASCADE;


--
-- TOC entry 3579 (class 2606 OID 16752)
-- Name: device_specifications fk_device_specs_item; Type: FK CONSTRAINT; Schema: donations; Owner: hopelink_admin
--

ALTER TABLE ONLY donations.device_specifications
    ADD CONSTRAINT fk_device_specs_item FOREIGN KEY (item_id) REFERENCES donations.donation_items(item_id) ON DELETE CASCADE;


--
-- TOC entry 3578 (class 2606 OID 16736)
-- Name: donation_documents fk_donation_docs_item; Type: FK CONSTRAINT; Schema: donations; Owner: hopelink_admin
--

ALTER TABLE ONLY donations.donation_documents
    ADD CONSTRAINT fk_donation_docs_item FOREIGN KEY (item_id) REFERENCES donations.donation_items(item_id) ON DELETE CASCADE;


--
-- TOC entry 3574 (class 2606 OID 16681)
-- Name: donation_items fk_donation_items_donor; Type: FK CONSTRAINT; Schema: donations; Owner: hopelink_admin
--

ALTER TABLE ONLY donations.donation_items
    ADD CONSTRAINT fk_donation_items_donor FOREIGN KEY (donor_id) REFERENCES core.users(user_id) ON DELETE RESTRICT;


--
-- TOC entry 3575 (class 2606 OID 16686)
-- Name: donation_items fk_donation_items_facility; Type: FK CONSTRAINT; Schema: donations; Owner: hopelink_admin
--

ALTER TABLE ONLY donations.donation_items
    ADD CONSTRAINT fk_donation_items_facility FOREIGN KEY (facility_id) REFERENCES core.facilities(facility_id) ON DELETE SET NULL;


--
-- TOC entry 3580 (class 2606 OID 16776)
-- Name: item_inspections fk_inspections_inspector; Type: FK CONSTRAINT; Schema: donations; Owner: hopelink_admin
--

ALTER TABLE ONLY donations.item_inspections
    ADD CONSTRAINT fk_inspections_inspector FOREIGN KEY (inspector_id) REFERENCES core.users(user_id) ON DELETE RESTRICT;


--
-- TOC entry 3581 (class 2606 OID 16771)
-- Name: item_inspections fk_inspections_item; Type: FK CONSTRAINT; Schema: donations; Owner: hopelink_admin
--

ALTER TABLE ONLY donations.item_inspections
    ADD CONSTRAINT fk_inspections_item FOREIGN KEY (item_id) REFERENCES donations.donation_items(item_id) ON DELETE CASCADE;


--
-- TOC entry 3576 (class 2606 OID 16703)
-- Name: medicine_ocr_logs fk_ocr_logs_item; Type: FK CONSTRAINT; Schema: donations; Owner: hopelink_admin
--

ALTER TABLE ONLY donations.medicine_ocr_logs
    ADD CONSTRAINT fk_ocr_logs_item FOREIGN KEY (item_id) REFERENCES donations.donation_items(item_id) ON DELETE CASCADE;


--
-- TOC entry 3583 (class 2606 OID 16878)
-- Name: deliveries fk_deliveries_facility; Type: FK CONSTRAINT; Schema: fulfillment; Owner: hopelink_admin
--

ALTER TABLE ONLY fulfillment.deliveries
    ADD CONSTRAINT fk_deliveries_facility FOREIGN KEY (facility_id) REFERENCES core.facilities(facility_id) ON DELETE SET NULL;


--
-- TOC entry 3584 (class 2606 OID 16883)
-- Name: deliveries fk_deliveries_item; Type: FK CONSTRAINT; Schema: fulfillment; Owner: hopelink_admin
--

ALTER TABLE ONLY fulfillment.deliveries
    ADD CONSTRAINT fk_deliveries_item FOREIGN KEY (item_id) REFERENCES donations.donation_items(item_id) ON DELETE SET NULL;


--
-- TOC entry 3585 (class 2606 OID 16873)
-- Name: deliveries fk_deliveries_request; Type: FK CONSTRAINT; Schema: fulfillment; Owner: hopelink_admin
--

ALTER TABLE ONLY fulfillment.deliveries
    ADD CONSTRAINT fk_deliveries_request FOREIGN KEY (request_id) REFERENCES fulfillment.requests(request_id) ON DELETE CASCADE;


--
-- TOC entry 3586 (class 2606 OID 16898)
-- Name: request_documents fk_request_docs_request; Type: FK CONSTRAINT; Schema: fulfillment; Owner: hopelink_admin
--

ALTER TABLE ONLY fulfillment.request_documents
    ADD CONSTRAINT fk_request_docs_request FOREIGN KEY (request_id) REFERENCES fulfillment.requests(request_id) ON DELETE CASCADE;


--
-- TOC entry 3582 (class 2606 OID 16858)
-- Name: requests fk_requests_user; Type: FK CONSTRAINT; Schema: fulfillment; Owner: hopelink_admin
--

ALTER TABLE ONLY fulfillment.requests
    ADD CONSTRAINT fk_requests_user FOREIGN KEY (user_id) REFERENCES core.users(user_id) ON DELETE RESTRICT;


--
-- TOC entry 3587 (class 2606 OID 16913)
-- Name: smart_matches fk_smart_matches_request; Type: FK CONSTRAINT; Schema: fulfillment; Owner: hopelink_admin
--

ALTER TABLE ONLY fulfillment.smart_matches
    ADD CONSTRAINT fk_smart_matches_request FOREIGN KEY (request_id) REFERENCES fulfillment.requests(request_id) ON DELETE CASCADE;


-- Completed on 2026-12-08 02:48:48

--
-- PostgreSQL database dump complete
--

\unrestrict ukaQNHfVhRaSCcdHjOnJXYa7ADZWTCsfBS68CK9ohc1lygMztCEHVT02X1IXQIz

