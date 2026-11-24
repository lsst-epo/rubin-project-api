--
-- PostgreSQL database dump
--

-- Dumped from database version 13.14
-- Dumped by pg_dump version 13.14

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: addresses; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.addresses (
    id integer NOT NULL,
    "primaryOwnerId" integer,
    "countryCode" character varying(255) NOT NULL,
    "administrativeArea" character varying(255),
    locality character varying(255),
    "dependentLocality" character varying(255),
    "postalCode" character varying(255),
    "sortingCode" character varying(255),
    "addressLine1" character varying(255),
    "addressLine2" character varying(255),
    organization character varying(255),
    "organizationTaxId" character varying(255),
    "fullName" character varying(255),
    "firstName" character varying(255),
    "lastName" character varying(255),
    latitude character varying(255),
    longitude character varying(255),
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    "fieldId" integer,
    "addressLine3" character varying(255)
);


ALTER TABLE public.addresses OWNER TO craft;

--
-- Name: announcements; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.announcements (
    id integer NOT NULL,
    "userId" integer NOT NULL,
    "pluginId" integer,
    heading character varying(255) NOT NULL,
    body text NOT NULL,
    unread boolean DEFAULT true NOT NULL,
    "dateRead" timestamp(0) without time zone,
    "dateCreated" timestamp(0) without time zone NOT NULL
);


ALTER TABLE public.announcements OWNER TO craft;

--
-- Name: announcements_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.announcements_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.announcements_id_seq OWNER TO craft;

--
-- Name: announcements_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.announcements_id_seq OWNED BY public.announcements.id;


--
-- Name: assetindexdata; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.assetindexdata (
    id integer NOT NULL,
    "volumeId" integer NOT NULL,
    uri text,
    size bigint,
    "timestamp" timestamp(0) without time zone,
    "recordId" integer,
    "inProgress" boolean DEFAULT false,
    completed boolean DEFAULT false,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL,
    "sessionId" integer NOT NULL,
    "isDir" boolean DEFAULT false,
    "isSkipped" boolean DEFAULT false
);


ALTER TABLE public.assetindexdata OWNER TO craft;

--
-- Name: assetindexdata_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.assetindexdata_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.assetindexdata_id_seq OWNER TO craft;

--
-- Name: assetindexdata_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.assetindexdata_id_seq OWNED BY public.assetindexdata.id;


--
-- Name: assetindexingsessions; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.assetindexingsessions (
    id integer NOT NULL,
    "indexedVolumes" text,
    "totalEntries" integer,
    "processedEntries" integer DEFAULT 0 NOT NULL,
    "cacheRemoteImages" boolean,
    "isCli" boolean DEFAULT false,
    "actionRequired" boolean DEFAULT false,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL,
    "processIfRootEmpty" boolean DEFAULT false,
    "listEmptyFolders" boolean DEFAULT false
);


ALTER TABLE public.assetindexingsessions OWNER TO craft;

--
-- Name: assetindexingsessions_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.assetindexingsessions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.assetindexingsessions_id_seq OWNER TO craft;

--
-- Name: assetindexingsessions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.assetindexingsessions_id_seq OWNED BY public.assetindexingsessions.id;


--
-- Name: assets; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.assets (
    id integer NOT NULL,
    "volumeId" integer,
    "folderId" integer NOT NULL,
    "uploaderId" integer,
    filename character varying(255) NOT NULL,
    kind character varying(50) DEFAULT 'unknown'::character varying NOT NULL,
    width integer,
    height integer,
    size bigint,
    "focalPoint" character varying(13) DEFAULT NULL::character varying,
    "deletedWithVolume" boolean,
    "keptFile" boolean,
    "dateModified" timestamp(0) without time zone,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    alt text,
    "mimeType" character varying(255)
);


ALTER TABLE public.assets OWNER TO craft;

--
-- Name: assets_sites; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.assets_sites (
    "assetId" integer NOT NULL,
    "siteId" integer NOT NULL,
    alt text
);


ALTER TABLE public.assets_sites OWNER TO craft;

--
-- Name: authenticator; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.authenticator (
    id integer NOT NULL,
    "userId" integer NOT NULL,
    "auth2faSecret" character varying(255) DEFAULT NULL::character varying,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    "oldTimestamp" integer
);


ALTER TABLE public.authenticator OWNER TO craft;

--
-- Name: authenticator_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.authenticator_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.authenticator_id_seq OWNER TO craft;

--
-- Name: authenticator_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.authenticator_id_seq OWNED BY public.authenticator.id;


--
-- Name: bulkopevents; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.bulkopevents (
    key character(10) NOT NULL,
    "senderClass" character varying(255) NOT NULL,
    "eventName" character varying(255) NOT NULL,
    "timestamp" timestamp(0) without time zone NOT NULL
);


ALTER TABLE public.bulkopevents OWNER TO craft;

--
-- Name: categories; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.categories (
    id integer NOT NULL,
    "groupId" integer NOT NULL,
    "parentId" integer,
    "deletedWithGroup" boolean,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL
);


ALTER TABLE public.categories OWNER TO craft;

--
-- Name: categorygroups; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.categorygroups (
    id integer NOT NULL,
    "structureId" integer NOT NULL,
    "fieldLayoutId" integer,
    name character varying(255) NOT NULL,
    handle character varying(255) NOT NULL,
    "defaultPlacement" character varying(255) DEFAULT 'end'::character varying NOT NULL,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    "dateDeleted" timestamp(0) without time zone DEFAULT NULL::timestamp without time zone,
    uid character(36) DEFAULT '0'::bpchar NOT NULL,
    CONSTRAINT "categorygroups_defaultPlacement_check" CHECK ((("defaultPlacement")::text = ANY (ARRAY[('beginning'::character varying)::text, ('end'::character varying)::text])))
);


ALTER TABLE public.categorygroups OWNER TO craft;

--
-- Name: categorygroups_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.categorygroups_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.categorygroups_id_seq OWNER TO craft;

--
-- Name: categorygroups_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.categorygroups_id_seq OWNED BY public.categorygroups.id;


--
-- Name: categorygroups_sites; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.categorygroups_sites (
    id integer NOT NULL,
    "groupId" integer NOT NULL,
    "siteId" integer NOT NULL,
    "hasUrls" boolean DEFAULT true NOT NULL,
    "uriFormat" text,
    template character varying(500),
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.categorygroups_sites OWNER TO craft;

--
-- Name: categorygroups_sites_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.categorygroups_sites_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.categorygroups_sites_id_seq OWNER TO craft;

--
-- Name: categorygroups_sites_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.categorygroups_sites_id_seq OWNED BY public.categorygroups_sites.id;


--
-- Name: changedattributes; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.changedattributes (
    "elementId" integer NOT NULL,
    "siteId" integer NOT NULL,
    attribute character varying(255) NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    propagated boolean NOT NULL,
    "userId" integer
);


ALTER TABLE public.changedattributes OWNER TO craft;

--
-- Name: changedfields; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.changedfields (
    "elementId" integer NOT NULL,
    "siteId" integer NOT NULL,
    "fieldId" integer NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    propagated boolean NOT NULL,
    "userId" integer,
    "layoutElementUid" character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.changedfields OWNER TO craft;

--
-- Name: ckeditor_references; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.ckeditor_references (
    id integer NOT NULL,
    "fieldId" integer NOT NULL,
    "fieldInstanceUid" character(36) DEFAULT '0'::bpchar NOT NULL,
    "sourceId" integer NOT NULL,
    "sourceSiteId" integer,
    "targetId" integer NOT NULL
);


ALTER TABLE public.ckeditor_references OWNER TO craft;

--
-- Name: ckeditor_references_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.ckeditor_references_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.ckeditor_references_id_seq OWNER TO craft;

--
-- Name: ckeditor_references_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.ckeditor_references_id_seq OWNED BY public.ckeditor_references.id;


--
-- Name: content; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.content (
    id integer NOT NULL,
    "elementId" integer NOT NULL,
    "siteId" integer NOT NULL,
    title character varying(255),
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL,
    field_description_gnysmpyf text,
    "field_hideTitle_uwgsrdeu" boolean,
    "field_siteDescription_agyxnjfo" text,
    "field_siteTitle_afenfvjx" text,
    field_text_shxbyxan text,
    "field_pageType_lmrzoxas" character varying(255)
);


ALTER TABLE public.content OWNER TO craft;

--
-- Name: content_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.content_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.content_id_seq OWNER TO craft;

--
-- Name: content_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.content_id_seq OWNED BY public.content.id;


--
-- Name: contentblocks; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.contentblocks (
    id integer NOT NULL,
    "primaryOwnerId" integer,
    "fieldId" integer
);


ALTER TABLE public.contentblocks OWNER TO craft;

--
-- Name: craftidtokens; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.craftidtokens (
    id integer NOT NULL,
    "userId" integer NOT NULL,
    "accessToken" text NOT NULL,
    "expiryDate" timestamp(0) without time zone,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.craftidtokens OWNER TO craft;

--
-- Name: craftidtokens_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.craftidtokens_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.craftidtokens_id_seq OWNER TO craft;

--
-- Name: craftidtokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.craftidtokens_id_seq OWNED BY public.craftidtokens.id;


--
-- Name: deprecationerrors; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.deprecationerrors (
    id integer NOT NULL,
    key character varying(255) NOT NULL,
    fingerprint character varying(255) NOT NULL,
    "lastOccurrence" timestamp(0) without time zone NOT NULL,
    file character varying(255) NOT NULL,
    line smallint,
    message text,
    traces jsonb,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.deprecationerrors OWNER TO craft;

--
-- Name: deprecationerrors_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.deprecationerrors_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.deprecationerrors_id_seq OWNER TO craft;

--
-- Name: deprecationerrors_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.deprecationerrors_id_seq OWNED BY public.deprecationerrors.id;


--
-- Name: drafts; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.drafts (
    id integer NOT NULL,
    "canonicalId" integer,
    "creatorId" integer,
    provisional boolean DEFAULT false NOT NULL,
    name character varying(255) NOT NULL,
    notes text,
    "trackChanges" boolean DEFAULT false NOT NULL,
    "dateLastMerged" timestamp(0) without time zone,
    saved boolean DEFAULT true NOT NULL
);


ALTER TABLE public.drafts OWNER TO craft;

--
-- Name: drafts_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.drafts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.drafts_id_seq OWNER TO craft;

--
-- Name: drafts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.drafts_id_seq OWNED BY public.drafts.id;


--
-- Name: elementactivity; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.elementactivity (
    "elementId" integer NOT NULL,
    "userId" integer NOT NULL,
    "siteId" integer NOT NULL,
    "draftId" integer,
    type character varying(255) NOT NULL,
    "timestamp" timestamp(0) without time zone
);


ALTER TABLE public.elementactivity OWNER TO craft;

--
-- Name: elements; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.elements (
    id integer NOT NULL,
    "canonicalId" integer,
    "draftId" integer,
    "revisionId" integer,
    "fieldLayoutId" integer,
    type character varying(255) NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    archived boolean DEFAULT false NOT NULL,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    "dateLastMerged" timestamp(0) without time zone DEFAULT NULL::timestamp without time zone,
    "dateDeleted" timestamp(0) without time zone DEFAULT NULL::timestamp without time zone,
    uid character(36) DEFAULT '0'::bpchar NOT NULL,
    "deletedWithOwner" boolean
);


ALTER TABLE public.elements OWNER TO craft;

--
-- Name: elements_bulkops; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.elements_bulkops (
    "elementId" integer NOT NULL,
    key character(10) NOT NULL,
    "timestamp" timestamp(0) without time zone NOT NULL
);


ALTER TABLE public.elements_bulkops OWNER TO craft;

--
-- Name: elements_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.elements_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.elements_id_seq OWNER TO craft;

--
-- Name: elements_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.elements_id_seq OWNED BY public.elements.id;


--
-- Name: elements_owners; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.elements_owners (
    "elementId" integer NOT NULL,
    "ownerId" integer NOT NULL,
    "sortOrder" smallint NOT NULL
);


ALTER TABLE public.elements_owners OWNER TO craft;

--
-- Name: elements_sites; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.elements_sites (
    id integer NOT NULL,
    "elementId" integer NOT NULL,
    "siteId" integer NOT NULL,
    slug character varying(255),
    uri character varying(255),
    enabled boolean DEFAULT true NOT NULL,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL,
    title character varying(255),
    content jsonb
);


ALTER TABLE public.elements_sites OWNER TO craft;

--
-- Name: elements_sites_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.elements_sites_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.elements_sites_id_seq OWNER TO craft;

--
-- Name: elements_sites_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.elements_sites_id_seq OWNED BY public.elements_sites.id;


--
-- Name: entries; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.entries (
    id integer NOT NULL,
    "sectionId" integer,
    "parentId" integer,
    "typeId" integer NOT NULL,
    "postDate" timestamp(0) without time zone,
    "expiryDate" timestamp(0) without time zone,
    "deletedWithEntryType" boolean,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    "primaryOwnerId" integer,
    "fieldId" integer,
    "deletedWithSection" boolean,
    status character varying(255) DEFAULT 'live'::character varying NOT NULL,
    CONSTRAINT entries_status_check CHECK (((status)::text = ANY ((ARRAY['live'::character varying, 'pending'::character varying, 'expired'::character varying])::text[])))
);


ALTER TABLE public.entries OWNER TO craft;

--
-- Name: entries_authors; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.entries_authors (
    "entryId" integer NOT NULL,
    "authorId" integer NOT NULL,
    "sortOrder" smallint NOT NULL
);


ALTER TABLE public.entries_authors OWNER TO craft;

--
-- Name: entrytypes; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.entrytypes (
    id integer NOT NULL,
    "fieldLayoutId" integer,
    name character varying(255) NOT NULL,
    handle character varying(255) NOT NULL,
    "hasTitleField" boolean DEFAULT true NOT NULL,
    "titleTranslationMethod" character varying(255) DEFAULT 'site'::character varying NOT NULL,
    "titleTranslationKeyFormat" text,
    "titleFormat" character varying(255),
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    "dateDeleted" timestamp(0) without time zone DEFAULT NULL::timestamp without time zone,
    uid character(36) DEFAULT '0'::bpchar NOT NULL,
    "showStatusField" boolean DEFAULT true,
    "slugTranslationMethod" character varying(255) DEFAULT 'site'::character varying NOT NULL,
    "slugTranslationKeyFormat" text,
    "showSlugField" boolean DEFAULT true,
    icon character varying(255),
    color character varying(255),
    description text,
    "uiLabelFormat" character varying(255) DEFAULT '{title}'::character varying NOT NULL,
    "allowLineBreaksInTitles" boolean DEFAULT false NOT NULL
);


ALTER TABLE public.entrytypes OWNER TO craft;

--
-- Name: entrytypes_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.entrytypes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.entrytypes_id_seq OWNER TO craft;

--
-- Name: entrytypes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.entrytypes_id_seq OWNED BY public.entrytypes.id;


--
-- Name: fieldlayouts; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.fieldlayouts (
    id integer NOT NULL,
    type character varying(255) NOT NULL,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    "dateDeleted" timestamp(0) without time zone DEFAULT NULL::timestamp without time zone,
    uid character(36) DEFAULT '0'::bpchar NOT NULL,
    config jsonb
);


ALTER TABLE public.fieldlayouts OWNER TO craft;

--
-- Name: fieldlayouts_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.fieldlayouts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.fieldlayouts_id_seq OWNER TO craft;

--
-- Name: fieldlayouts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.fieldlayouts_id_seq OWNED BY public.fieldlayouts.id;


--
-- Name: fields; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.fields (
    id integer NOT NULL,
    name text NOT NULL,
    handle character varying(64) NOT NULL,
    context character varying(255) DEFAULT 'global'::character varying NOT NULL,
    "columnSuffix" character(8),
    instructions text,
    searchable boolean DEFAULT true NOT NULL,
    "translationMethod" character varying(255) DEFAULT 'none'::character varying NOT NULL,
    "translationKeyFormat" text,
    type character varying(255) NOT NULL,
    settings text,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL,
    "dateDeleted" timestamp(0) without time zone DEFAULT NULL::timestamp without time zone,
    tip text,
    warning text
);


ALTER TABLE public.fields OWNER TO craft;

--
-- Name: fields_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.fields_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.fields_id_seq OWNER TO craft;

--
-- Name: fields_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.fields_id_seq OWNED BY public.fields.id;


--
-- Name: globalsets; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.globalsets (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    handle character varying(255) NOT NULL,
    "fieldLayoutId" integer,
    "sortOrder" smallint,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.globalsets OWNER TO craft;

--
-- Name: globalsets_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.globalsets_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.globalsets_id_seq OWNER TO craft;

--
-- Name: globalsets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.globalsets_id_seq OWNED BY public.globalsets.id;


--
-- Name: gqlschemas; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.gqlschemas (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    scope jsonb,
    "isPublic" boolean DEFAULT false NOT NULL,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.gqlschemas OWNER TO craft;

--
-- Name: gqlschemas_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.gqlschemas_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.gqlschemas_id_seq OWNER TO craft;

--
-- Name: gqlschemas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.gqlschemas_id_seq OWNED BY public.gqlschemas.id;


--
-- Name: gqltokens; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.gqltokens (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    "accessToken" character varying(255) NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    "expiryDate" timestamp(0) without time zone,
    "lastUsed" timestamp(0) without time zone,
    "schemaId" integer,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.gqltokens OWNER TO craft;

--
-- Name: gqltokens_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.gqltokens_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.gqltokens_id_seq OWNER TO craft;

--
-- Name: gqltokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.gqltokens_id_seq OWNED BY public.gqltokens.id;


--
-- Name: imagetransformindex; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.imagetransformindex (
    id integer NOT NULL,
    "assetId" integer NOT NULL,
    filename character varying(255),
    format character varying(255),
    "transformString" character varying(255) NOT NULL,
    "fileExists" boolean DEFAULT false NOT NULL,
    "inProgress" boolean DEFAULT false NOT NULL,
    error boolean DEFAULT false NOT NULL,
    "dateIndexed" timestamp(0) without time zone,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL,
    transformer character varying(255) DEFAULT NULL::character varying
);


ALTER TABLE public.imagetransformindex OWNER TO craft;

--
-- Name: imagetransformindex_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.imagetransformindex_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.imagetransformindex_id_seq OWNER TO craft;

--
-- Name: imagetransformindex_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.imagetransformindex_id_seq OWNED BY public.imagetransformindex.id;


--
-- Name: imagetransforms; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.imagetransforms (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    handle character varying(255) NOT NULL,
    mode character varying(255) DEFAULT 'crop'::character varying NOT NULL,
    "position" character varying(255) DEFAULT 'center-center'::character varying NOT NULL,
    width integer,
    height integer,
    format character varying(255),
    quality integer,
    interlace character varying(255) DEFAULT 'none'::character varying NOT NULL,
    "parameterChangeTime" timestamp(0) without time zone,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL,
    fill character varying(11) DEFAULT NULL::character varying,
    upscale boolean DEFAULT true NOT NULL,
    CONSTRAINT assettransforms_interlace_check CHECK (((interlace)::text = ANY (ARRAY[('none'::character varying)::text, ('line'::character varying)::text, ('plane'::character varying)::text, ('partition'::character varying)::text]))),
    CONSTRAINT assettransforms_position_check CHECK ((("position")::text = ANY (ARRAY[('top-left'::character varying)::text, ('top-center'::character varying)::text, ('top-right'::character varying)::text, ('center-left'::character varying)::text, ('center-center'::character varying)::text, ('center-right'::character varying)::text, ('bottom-left'::character varying)::text, ('bottom-center'::character varying)::text, ('bottom-right'::character varying)::text]))),
    CONSTRAINT imagetransforms_mode_check CHECK (((mode)::text = ANY (ARRAY[('stretch'::character varying)::text, ('fit'::character varying)::text, ('crop'::character varying)::text, ('letterbox'::character varying)::text])))
);


ALTER TABLE public.imagetransforms OWNER TO craft;

--
-- Name: imagetransforms_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.imagetransforms_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.imagetransforms_id_seq OWNER TO craft;

--
-- Name: imagetransforms_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.imagetransforms_id_seq OWNED BY public.imagetransforms.id;


--
-- Name: info; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.info (
    id integer NOT NULL,
    version character varying(50) NOT NULL,
    "schemaVersion" character varying(15) NOT NULL,
    maintenance boolean DEFAULT false NOT NULL,
    "configVersion" character(12) DEFAULT '000000000000'::bpchar NOT NULL,
    "fieldVersion" character(12) DEFAULT '000000000000'::bpchar NOT NULL,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.info OWNER TO craft;

--
-- Name: info_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.info_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.info_id_seq OWNER TO craft;

--
-- Name: info_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.info_id_seq OWNED BY public.info.id;


--
-- Name: migrations; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.migrations (
    id integer NOT NULL,
    track character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    "applyTime" timestamp(0) without time zone NOT NULL,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.migrations OWNER TO craft;

--
-- Name: migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.migrations_id_seq OWNER TO craft;

--
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- Name: neoblocks; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.neoblocks (
    id integer NOT NULL,
    "primaryOwnerId" integer NOT NULL,
    "fieldId" integer NOT NULL,
    "typeId" integer NOT NULL,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL
);


ALTER TABLE public.neoblocks OWNER TO craft;

--
-- Name: neoblockstructures; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.neoblockstructures (
    id integer NOT NULL,
    "structureId" integer NOT NULL,
    "ownerId" integer NOT NULL,
    "siteId" integer,
    "fieldId" integer NOT NULL,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.neoblockstructures OWNER TO craft;

--
-- Name: neoblockstructures_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.neoblockstructures_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.neoblockstructures_id_seq OWNER TO craft;

--
-- Name: neoblockstructures_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.neoblockstructures_id_seq OWNED BY public.neoblockstructures.id;


--
-- Name: neoblocktypegroups; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.neoblocktypegroups (
    id integer NOT NULL,
    "fieldId" integer NOT NULL,
    name character varying(255) NOT NULL,
    "sortOrder" smallint,
    "alwaysShowDropdown" boolean,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.neoblocktypegroups OWNER TO craft;

--
-- Name: neoblocktypegroups_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.neoblocktypegroups_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.neoblocktypegroups_id_seq OWNER TO craft;

--
-- Name: neoblocktypegroups_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.neoblocktypegroups_id_seq OWNED BY public.neoblocktypegroups.id;


--
-- Name: neoblocktypes; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.neoblocktypes (
    id integer NOT NULL,
    "fieldId" integer NOT NULL,
    "fieldLayoutId" integer,
    "groupId" integer,
    name character varying(255) NOT NULL,
    handle character varying(255) NOT NULL,
    description character varying(255),
    "iconId" integer,
    enabled boolean DEFAULT true NOT NULL,
    "minBlocks" smallint DEFAULT 0,
    "maxBlocks" smallint,
    "minSiblingBlocks" smallint DEFAULT 0,
    "maxSiblingBlocks" smallint DEFAULT 0,
    "minChildBlocks" smallint DEFAULT 0,
    "maxChildBlocks" smallint,
    "groupChildBlockTypes" boolean DEFAULT true NOT NULL,
    "childBlocks" text,
    "topLevel" boolean DEFAULT true NOT NULL,
    "ignorePermissions" boolean DEFAULT true NOT NULL,
    "sortOrder" smallint,
    conditions text,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL,
    "iconFilename" character varying(255),
    color character varying(255),
    "entryTypeId" integer
);


ALTER TABLE public.neoblocktypes OWNER TO craft;

--
-- Name: neoblocktypes_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.neoblocktypes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.neoblocktypes_id_seq OWNER TO craft;

--
-- Name: neoblocktypes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.neoblocktypes_id_seq OWNED BY public.neoblocktypes.id;


--
-- Name: oauth_access_tokens; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.oauth_access_tokens (
    id character(80) NOT NULL,
    user_id integer,
    client_id character(36) NOT NULL,
    name character varying(255),
    scopes text,
    revoked boolean NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    expires_at timestamp(0) without time zone
);


ALTER TABLE public.oauth_access_tokens OWNER TO craft;

--
-- Name: oauth_auth_codes; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.oauth_auth_codes (
    id character(80) NOT NULL,
    user_id integer NOT NULL,
    client_id character(36) NOT NULL,
    scopes text,
    revoked boolean NOT NULL,
    expires_at timestamp(0) without time zone
);


ALTER TABLE public.oauth_auth_codes OWNER TO craft;

--
-- Name: oauth_clients; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.oauth_clients (
    id character(36) NOT NULL,
    owner_type character varying(255),
    owner_id bigint,
    name character varying(255) NOT NULL,
    secret character varying(255),
    provider character varying(255),
    redirect_uris text NOT NULL,
    grant_types text NOT NULL,
    scopes text,
    revoked boolean NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.oauth_clients OWNER TO craft;

--
-- Name: oauth_refresh_tokens; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.oauth_refresh_tokens (
    id character(80) NOT NULL,
    access_token_id character(80) NOT NULL,
    revoked boolean NOT NULL,
    expires_at timestamp(0) without time zone
);


ALTER TABLE public.oauth_refresh_tokens OWNER TO craft;

--
-- Name: plugins; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.plugins (
    id integer NOT NULL,
    handle character varying(255) NOT NULL,
    version character varying(255) NOT NULL,
    "schemaVersion" character varying(255) NOT NULL,
    "installDate" timestamp(0) without time zone NOT NULL,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.plugins OWNER TO craft;

--
-- Name: plugins_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.plugins_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.plugins_id_seq OWNER TO craft;

--
-- Name: plugins_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.plugins_id_seq OWNED BY public.plugins.id;


--
-- Name: projectconfig; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.projectconfig (
    path character varying(255) NOT NULL,
    value text NOT NULL
);


ALTER TABLE public.projectconfig OWNER TO craft;

--
-- Name: queue; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.queue (
    id integer NOT NULL,
    channel character varying(255) DEFAULT 'queue'::character varying NOT NULL,
    job bytea NOT NULL,
    description text,
    "timePushed" integer NOT NULL,
    ttr integer NOT NULL,
    delay integer DEFAULT 0 NOT NULL,
    priority integer DEFAULT 1024 NOT NULL,
    "dateReserved" timestamp(0) without time zone,
    "timeUpdated" integer,
    progress smallint DEFAULT 0 NOT NULL,
    "progressLabel" character varying(255),
    attempt integer,
    fail boolean DEFAULT false,
    "dateFailed" timestamp(0) without time zone,
    error text
);


ALTER TABLE public.queue OWNER TO craft;

--
-- Name: queue_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.queue_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.queue_id_seq OWNER TO craft;

--
-- Name: queue_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.queue_id_seq OWNED BY public.queue.id;


--
-- Name: recoverycodes; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.recoverycodes (
    id integer NOT NULL,
    "userId" integer NOT NULL,
    "recoveryCodes" text,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL
);


ALTER TABLE public.recoverycodes OWNER TO craft;

--
-- Name: recoverycodes_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.recoverycodes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.recoverycodes_id_seq OWNER TO craft;

--
-- Name: recoverycodes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.recoverycodes_id_seq OWNED BY public.recoverycodes.id;


--
-- Name: relations; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.relations (
    id integer NOT NULL,
    "fieldId" integer NOT NULL,
    "sourceId" integer NOT NULL,
    "sourceSiteId" integer,
    "targetId" integer NOT NULL,
    "sortOrder" smallint,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.relations OWNER TO craft;

--
-- Name: relations_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.relations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.relations_id_seq OWNER TO craft;

--
-- Name: relations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.relations_id_seq OWNED BY public.relations.id;


--
-- Name: resourcepaths; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.resourcepaths (
    hash character varying(255) NOT NULL,
    path character varying(255) NOT NULL
);


ALTER TABLE public.resourcepaths OWNER TO craft;

--
-- Name: revisions; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.revisions (
    id integer NOT NULL,
    "canonicalId" integer NOT NULL,
    "creatorId" integer,
    num integer NOT NULL,
    notes text
);


ALTER TABLE public.revisions OWNER TO craft;

--
-- Name: revisions_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.revisions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.revisions_id_seq OWNER TO craft;

--
-- Name: revisions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.revisions_id_seq OWNED BY public.revisions.id;


--
-- Name: searchindex; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.searchindex (
    "elementId" integer NOT NULL,
    attribute character varying(25) NOT NULL,
    "fieldId" integer NOT NULL,
    "siteId" integer NOT NULL,
    keywords text NOT NULL,
    keywords_vector tsvector NOT NULL
);


ALTER TABLE public.searchindex OWNER TO craft;

--
-- Name: searchindexqueue; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.searchindexqueue (
    id integer NOT NULL,
    "elementId" integer NOT NULL,
    "siteId" integer NOT NULL,
    reserved boolean DEFAULT false NOT NULL
);


ALTER TABLE public.searchindexqueue OWNER TO craft;

--
-- Name: searchindexqueue_fields; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.searchindexqueue_fields (
    "jobId" integer NOT NULL,
    "fieldHandle" character varying(255) NOT NULL
);


ALTER TABLE public.searchindexqueue_fields OWNER TO craft;

--
-- Name: searchindexqueue_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.searchindexqueue_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.searchindexqueue_id_seq OWNER TO craft;

--
-- Name: searchindexqueue_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.searchindexqueue_id_seq OWNED BY public.searchindexqueue.id;


--
-- Name: sections; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.sections (
    id integer NOT NULL,
    "structureId" integer,
    name character varying(255) NOT NULL,
    handle character varying(255) NOT NULL,
    type character varying(255) DEFAULT 'channel'::character varying NOT NULL,
    "enableVersioning" boolean DEFAULT false NOT NULL,
    "propagationMethod" character varying(255) DEFAULT 'all'::character varying NOT NULL,
    "defaultPlacement" character varying(255) DEFAULT 'end'::character varying NOT NULL,
    "previewTargets" jsonb,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    "dateDeleted" timestamp(0) without time zone DEFAULT NULL::timestamp without time zone,
    uid character(36) DEFAULT '0'::bpchar NOT NULL,
    "maxAuthors" smallint,
    "minAuthors" smallint DEFAULT 1 NOT NULL,
    CONSTRAINT "sections_defaultPlacement_check" CHECK ((("defaultPlacement")::text = ANY (ARRAY[('beginning'::character varying)::text, ('end'::character varying)::text]))),
    CONSTRAINT sections_type_check CHECK (((type)::text = ANY (ARRAY[('single'::character varying)::text, ('channel'::character varying)::text, ('structure'::character varying)::text])))
);


ALTER TABLE public.sections OWNER TO craft;

--
-- Name: sections_entrytypes; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.sections_entrytypes (
    "sectionId" integer NOT NULL,
    "typeId" integer NOT NULL,
    "sortOrder" smallint NOT NULL,
    name character varying(255),
    handle character varying(255),
    description text
);


ALTER TABLE public.sections_entrytypes OWNER TO craft;

--
-- Name: sections_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.sections_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.sections_id_seq OWNER TO craft;

--
-- Name: sections_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.sections_id_seq OWNED BY public.sections.id;


--
-- Name: sections_sites; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.sections_sites (
    id integer NOT NULL,
    "sectionId" integer NOT NULL,
    "siteId" integer NOT NULL,
    "hasUrls" boolean DEFAULT true NOT NULL,
    "uriFormat" text,
    template character varying(500),
    "enabledByDefault" boolean DEFAULT true NOT NULL,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.sections_sites OWNER TO craft;

--
-- Name: sections_sites_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.sections_sites_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.sections_sites_id_seq OWNER TO craft;

--
-- Name: sections_sites_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.sections_sites_id_seq OWNED BY public.sections_sites.id;


--
-- Name: sequences; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.sequences (
    name character varying(255) NOT NULL,
    next integer DEFAULT 1 NOT NULL
);


ALTER TABLE public.sequences OWNER TO craft;

--
-- Name: sessions; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.sessions (
    id integer NOT NULL,
    "userId" integer NOT NULL,
    token character(100) NOT NULL,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.sessions OWNER TO craft;

--
-- Name: sessions_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.sessions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.sessions_id_seq OWNER TO craft;

--
-- Name: sessions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.sessions_id_seq OWNED BY public.sessions.id;


--
-- Name: shunnedmessages; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.shunnedmessages (
    id integer NOT NULL,
    "userId" integer NOT NULL,
    message character varying(255) NOT NULL,
    "expiryDate" timestamp(0) without time zone,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.shunnedmessages OWNER TO craft;

--
-- Name: shunnedmessages_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.shunnedmessages_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.shunnedmessages_id_seq OWNER TO craft;

--
-- Name: shunnedmessages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.shunnedmessages_id_seq OWNED BY public.shunnedmessages.id;


--
-- Name: sitegroups; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.sitegroups (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    "dateDeleted" timestamp(0) without time zone DEFAULT NULL::timestamp without time zone,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.sitegroups OWNER TO craft;

--
-- Name: sitegroups_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.sitegroups_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.sitegroups_id_seq OWNER TO craft;

--
-- Name: sitegroups_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.sitegroups_id_seq OWNED BY public.sitegroups.id;


--
-- Name: sites; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.sites (
    id integer NOT NULL,
    "groupId" integer NOT NULL,
    "primary" boolean NOT NULL,
    enabled character varying(255) DEFAULT 'true'::character varying NOT NULL,
    name character varying(255) NOT NULL,
    handle character varying(255) NOT NULL,
    language character varying(255) NOT NULL,
    "hasUrls" boolean DEFAULT false NOT NULL,
    "baseUrl" character varying(255),
    "sortOrder" smallint,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    "dateDeleted" timestamp(0) without time zone DEFAULT NULL::timestamp without time zone,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.sites OWNER TO craft;

--
-- Name: sites_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.sites_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.sites_id_seq OWNER TO craft;

--
-- Name: sites_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.sites_id_seq OWNED BY public.sites.id;


--
-- Name: sso_identities; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.sso_identities (
    provider character varying(255) NOT NULL,
    "identityId" character varying(255) NOT NULL,
    "userId" integer NOT NULL,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL
);


ALTER TABLE public.sso_identities OWNER TO craft;

--
-- Name: structureelements; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.structureelements (
    id integer NOT NULL,
    "structureId" integer NOT NULL,
    "elementId" integer,
    root integer,
    lft integer NOT NULL,
    rgt integer NOT NULL,
    level smallint NOT NULL,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.structureelements OWNER TO craft;

--
-- Name: structureelements_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.structureelements_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.structureelements_id_seq OWNER TO craft;

--
-- Name: structureelements_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.structureelements_id_seq OWNED BY public.structureelements.id;


--
-- Name: structures; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.structures (
    id integer NOT NULL,
    "maxLevels" smallint,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    "dateDeleted" timestamp(0) without time zone DEFAULT NULL::timestamp without time zone,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.structures OWNER TO craft;

--
-- Name: structures_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.structures_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.structures_id_seq OWNER TO craft;

--
-- Name: structures_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.structures_id_seq OWNED BY public.structures.id;


--
-- Name: systemmessages; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.systemmessages (
    id integer NOT NULL,
    language character varying(255) NOT NULL,
    key character varying(255) NOT NULL,
    subject text NOT NULL,
    body text NOT NULL,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.systemmessages OWNER TO craft;

--
-- Name: systemmessages_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.systemmessages_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.systemmessages_id_seq OWNER TO craft;

--
-- Name: systemmessages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.systemmessages_id_seq OWNED BY public.systemmessages.id;


--
-- Name: taggroups; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.taggroups (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    handle character varying(255) NOT NULL,
    "fieldLayoutId" integer,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    "dateDeleted" timestamp(0) without time zone DEFAULT NULL::timestamp without time zone,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.taggroups OWNER TO craft;

--
-- Name: taggroups_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.taggroups_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.taggroups_id_seq OWNER TO craft;

--
-- Name: taggroups_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.taggroups_id_seq OWNED BY public.taggroups.id;


--
-- Name: tags; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.tags (
    id integer NOT NULL,
    "groupId" integer NOT NULL,
    "deletedWithGroup" boolean,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL
);


ALTER TABLE public.tags OWNER TO craft;

--
-- Name: tokens; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.tokens (
    id integer NOT NULL,
    token character(32) NOT NULL,
    route text,
    "usageLimit" smallint,
    "usageCount" smallint,
    "expiryDate" timestamp(0) without time zone NOT NULL,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.tokens OWNER TO craft;

--
-- Name: tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.tokens_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.tokens_id_seq OWNER TO craft;

--
-- Name: tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.tokens_id_seq OWNED BY public.tokens.id;


--
-- Name: usergroups; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.usergroups (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    handle character varying(255) NOT NULL,
    description text,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.usergroups OWNER TO craft;

--
-- Name: usergroups_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.usergroups_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.usergroups_id_seq OWNER TO craft;

--
-- Name: usergroups_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.usergroups_id_seq OWNED BY public.usergroups.id;


--
-- Name: usergroups_users; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.usergroups_users (
    id integer NOT NULL,
    "groupId" integer NOT NULL,
    "userId" integer NOT NULL,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.usergroups_users OWNER TO craft;

--
-- Name: usergroups_users_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.usergroups_users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.usergroups_users_id_seq OWNER TO craft;

--
-- Name: usergroups_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.usergroups_users_id_seq OWNED BY public.usergroups_users.id;


--
-- Name: userpermissions; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.userpermissions (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.userpermissions OWNER TO craft;

--
-- Name: userpermissions_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.userpermissions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.userpermissions_id_seq OWNER TO craft;

--
-- Name: userpermissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.userpermissions_id_seq OWNED BY public.userpermissions.id;


--
-- Name: userpermissions_usergroups; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.userpermissions_usergroups (
    id integer NOT NULL,
    "permissionId" integer NOT NULL,
    "groupId" integer NOT NULL,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.userpermissions_usergroups OWNER TO craft;

--
-- Name: userpermissions_usergroups_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.userpermissions_usergroups_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.userpermissions_usergroups_id_seq OWNER TO craft;

--
-- Name: userpermissions_usergroups_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.userpermissions_usergroups_id_seq OWNED BY public.userpermissions_usergroups.id;


--
-- Name: userpermissions_users; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.userpermissions_users (
    id integer NOT NULL,
    "permissionId" integer NOT NULL,
    "userId" integer NOT NULL,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.userpermissions_users OWNER TO craft;

--
-- Name: userpermissions_users_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.userpermissions_users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.userpermissions_users_id_seq OWNER TO craft;

--
-- Name: userpermissions_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.userpermissions_users_id_seq OWNED BY public.userpermissions_users.id;


--
-- Name: userpreferences; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.userpreferences (
    "userId" integer NOT NULL,
    preferences jsonb
);


ALTER TABLE public.userpreferences OWNER TO craft;

--
-- Name: userpreferences_userId_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public."userpreferences_userId_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public."userpreferences_userId_seq" OWNER TO craft;

--
-- Name: userpreferences_userId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public."userpreferences_userId_seq" OWNED BY public.userpreferences."userId";


--
-- Name: users; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.users (
    id integer NOT NULL,
    username character varying(255),
    "photoId" integer,
    "firstName" character varying(255),
    "lastName" character varying(255),
    email character varying(255),
    password character varying(255),
    admin boolean DEFAULT false NOT NULL,
    locked boolean DEFAULT false NOT NULL,
    suspended boolean DEFAULT false NOT NULL,
    pending boolean DEFAULT false NOT NULL,
    "lastLoginDate" timestamp(0) without time zone,
    "lastLoginAttemptIp" character varying(45),
    "invalidLoginWindowStart" timestamp(0) without time zone,
    "invalidLoginCount" smallint,
    "lastInvalidLoginDate" timestamp(0) without time zone,
    "lockoutDate" timestamp(0) without time zone,
    "hasDashboard" boolean DEFAULT false NOT NULL,
    "verificationCode" character varying(255),
    "verificationCodeIssuedDate" timestamp(0) without time zone,
    "unverifiedEmail" character varying(255),
    "passwordResetRequired" boolean DEFAULT false NOT NULL,
    "lastPasswordChangeDate" timestamp(0) without time zone,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    active boolean DEFAULT false NOT NULL,
    "fullName" character varying(255),
    "affiliatedSiteId" integer
);


ALTER TABLE public.users OWNER TO craft;

--
-- Name: volumefolders; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.volumefolders (
    id integer NOT NULL,
    "parentId" integer,
    "volumeId" integer,
    name character varying(255) NOT NULL,
    path character varying(255),
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.volumefolders OWNER TO craft;

--
-- Name: volumefolders_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.volumefolders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.volumefolders_id_seq OWNER TO craft;

--
-- Name: volumefolders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.volumefolders_id_seq OWNED BY public.volumefolders.id;


--
-- Name: volumes; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.volumes (
    id integer NOT NULL,
    "fieldLayoutId" integer,
    name character varying(255) NOT NULL,
    handle character varying(255) NOT NULL,
    "titleTranslationMethod" character varying(255) DEFAULT 'site'::character varying NOT NULL,
    "titleTranslationKeyFormat" text,
    "sortOrder" smallint,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    "dateDeleted" timestamp(0) without time zone DEFAULT NULL::timestamp without time zone,
    uid character(36) DEFAULT '0'::bpchar NOT NULL,
    fs character varying(255) NOT NULL,
    "transformFs" character varying(255),
    "transformSubpath" character varying(255),
    "altTranslationMethod" character varying(255) DEFAULT 'site'::character varying NOT NULL,
    "altTranslationKeyFormat" text,
    subpath character varying(255),
    "propagationMethod" character varying(255) DEFAULT 'custom'::character varying NOT NULL
);


ALTER TABLE public.volumes OWNER TO craft;

--
-- Name: volumes_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.volumes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.volumes_id_seq OWNER TO craft;

--
-- Name: volumes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.volumes_id_seq OWNED BY public.volumes.id;


--
-- Name: webauthn; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.webauthn (
    id integer NOT NULL,
    "userId" integer NOT NULL,
    "credentialId" character varying(255) DEFAULT NULL::character varying,
    credential text,
    "credentialName" character varying(255) DEFAULT NULL::character varying,
    "dateLastUsed" timestamp(0) without time zone DEFAULT NULL::timestamp without time zone,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.webauthn OWNER TO craft;

--
-- Name: webauthn_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.webauthn_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.webauthn_id_seq OWNER TO craft;

--
-- Name: webauthn_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.webauthn_id_seq OWNED BY public.webauthn.id;


--
-- Name: widgets; Type: TABLE; Schema: public; Owner: craft
--

CREATE TABLE public.widgets (
    id integer NOT NULL,
    "userId" integer NOT NULL,
    type character varying(255) NOT NULL,
    "sortOrder" smallint,
    colspan smallint,
    settings jsonb,
    "dateCreated" timestamp(0) without time zone NOT NULL,
    "dateUpdated" timestamp(0) without time zone NOT NULL,
    uid character(36) DEFAULT '0'::bpchar NOT NULL
);


ALTER TABLE public.widgets OWNER TO craft;

--
-- Name: widgets_id_seq; Type: SEQUENCE; Schema: public; Owner: craft
--

CREATE SEQUENCE public.widgets_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.widgets_id_seq OWNER TO craft;

--
-- Name: widgets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: craft
--

ALTER SEQUENCE public.widgets_id_seq OWNED BY public.widgets.id;


--
-- Name: announcements id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.announcements ALTER COLUMN id SET DEFAULT nextval('public.announcements_id_seq'::regclass);


--
-- Name: assetindexdata id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.assetindexdata ALTER COLUMN id SET DEFAULT nextval('public.assetindexdata_id_seq'::regclass);


--
-- Name: assetindexingsessions id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.assetindexingsessions ALTER COLUMN id SET DEFAULT nextval('public.assetindexingsessions_id_seq'::regclass);


--
-- Name: authenticator id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.authenticator ALTER COLUMN id SET DEFAULT nextval('public.authenticator_id_seq'::regclass);


--
-- Name: categorygroups id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.categorygroups ALTER COLUMN id SET DEFAULT nextval('public.categorygroups_id_seq'::regclass);


--
-- Name: categorygroups_sites id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.categorygroups_sites ALTER COLUMN id SET DEFAULT nextval('public.categorygroups_sites_id_seq'::regclass);


--
-- Name: ckeditor_references id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.ckeditor_references ALTER COLUMN id SET DEFAULT nextval('public.ckeditor_references_id_seq'::regclass);


--
-- Name: content id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.content ALTER COLUMN id SET DEFAULT nextval('public.content_id_seq'::regclass);


--
-- Name: craftidtokens id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.craftidtokens ALTER COLUMN id SET DEFAULT nextval('public.craftidtokens_id_seq'::regclass);


--
-- Name: deprecationerrors id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.deprecationerrors ALTER COLUMN id SET DEFAULT nextval('public.deprecationerrors_id_seq'::regclass);


--
-- Name: drafts id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.drafts ALTER COLUMN id SET DEFAULT nextval('public.drafts_id_seq'::regclass);


--
-- Name: elements id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.elements ALTER COLUMN id SET DEFAULT nextval('public.elements_id_seq'::regclass);


--
-- Name: elements_sites id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.elements_sites ALTER COLUMN id SET DEFAULT nextval('public.elements_sites_id_seq'::regclass);


--
-- Name: entrytypes id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.entrytypes ALTER COLUMN id SET DEFAULT nextval('public.entrytypes_id_seq'::regclass);


--
-- Name: fieldlayouts id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.fieldlayouts ALTER COLUMN id SET DEFAULT nextval('public.fieldlayouts_id_seq'::regclass);


--
-- Name: fields id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.fields ALTER COLUMN id SET DEFAULT nextval('public.fields_id_seq'::regclass);


--
-- Name: globalsets id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.globalsets ALTER COLUMN id SET DEFAULT nextval('public.globalsets_id_seq'::regclass);


--
-- Name: gqlschemas id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.gqlschemas ALTER COLUMN id SET DEFAULT nextval('public.gqlschemas_id_seq'::regclass);


--
-- Name: gqltokens id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.gqltokens ALTER COLUMN id SET DEFAULT nextval('public.gqltokens_id_seq'::regclass);


--
-- Name: imagetransformindex id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.imagetransformindex ALTER COLUMN id SET DEFAULT nextval('public.imagetransformindex_id_seq'::regclass);


--
-- Name: imagetransforms id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.imagetransforms ALTER COLUMN id SET DEFAULT nextval('public.imagetransforms_id_seq'::regclass);


--
-- Name: info id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.info ALTER COLUMN id SET DEFAULT nextval('public.info_id_seq'::regclass);


--
-- Name: migrations id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- Name: neoblockstructures id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.neoblockstructures ALTER COLUMN id SET DEFAULT nextval('public.neoblockstructures_id_seq'::regclass);


--
-- Name: neoblocktypegroups id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.neoblocktypegroups ALTER COLUMN id SET DEFAULT nextval('public.neoblocktypegroups_id_seq'::regclass);


--
-- Name: neoblocktypes id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.neoblocktypes ALTER COLUMN id SET DEFAULT nextval('public.neoblocktypes_id_seq'::regclass);


--
-- Name: plugins id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.plugins ALTER COLUMN id SET DEFAULT nextval('public.plugins_id_seq'::regclass);


--
-- Name: queue id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.queue ALTER COLUMN id SET DEFAULT nextval('public.queue_id_seq'::regclass);


--
-- Name: recoverycodes id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.recoverycodes ALTER COLUMN id SET DEFAULT nextval('public.recoverycodes_id_seq'::regclass);


--
-- Name: relations id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.relations ALTER COLUMN id SET DEFAULT nextval('public.relations_id_seq'::regclass);


--
-- Name: revisions id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.revisions ALTER COLUMN id SET DEFAULT nextval('public.revisions_id_seq'::regclass);


--
-- Name: searchindexqueue id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.searchindexqueue ALTER COLUMN id SET DEFAULT nextval('public.searchindexqueue_id_seq'::regclass);


--
-- Name: sections id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.sections ALTER COLUMN id SET DEFAULT nextval('public.sections_id_seq'::regclass);


--
-- Name: sections_sites id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.sections_sites ALTER COLUMN id SET DEFAULT nextval('public.sections_sites_id_seq'::regclass);


--
-- Name: sessions id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.sessions ALTER COLUMN id SET DEFAULT nextval('public.sessions_id_seq'::regclass);


--
-- Name: shunnedmessages id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.shunnedmessages ALTER COLUMN id SET DEFAULT nextval('public.shunnedmessages_id_seq'::regclass);


--
-- Name: sitegroups id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.sitegroups ALTER COLUMN id SET DEFAULT nextval('public.sitegroups_id_seq'::regclass);


--
-- Name: sites id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.sites ALTER COLUMN id SET DEFAULT nextval('public.sites_id_seq'::regclass);


--
-- Name: structureelements id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.structureelements ALTER COLUMN id SET DEFAULT nextval('public.structureelements_id_seq'::regclass);


--
-- Name: structures id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.structures ALTER COLUMN id SET DEFAULT nextval('public.structures_id_seq'::regclass);


--
-- Name: systemmessages id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.systemmessages ALTER COLUMN id SET DEFAULT nextval('public.systemmessages_id_seq'::regclass);


--
-- Name: taggroups id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.taggroups ALTER COLUMN id SET DEFAULT nextval('public.taggroups_id_seq'::regclass);


--
-- Name: tokens id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.tokens ALTER COLUMN id SET DEFAULT nextval('public.tokens_id_seq'::regclass);


--
-- Name: usergroups id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.usergroups ALTER COLUMN id SET DEFAULT nextval('public.usergroups_id_seq'::regclass);


--
-- Name: usergroups_users id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.usergroups_users ALTER COLUMN id SET DEFAULT nextval('public.usergroups_users_id_seq'::regclass);


--
-- Name: userpermissions id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.userpermissions ALTER COLUMN id SET DEFAULT nextval('public.userpermissions_id_seq'::regclass);


--
-- Name: userpermissions_usergroups id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.userpermissions_usergroups ALTER COLUMN id SET DEFAULT nextval('public.userpermissions_usergroups_id_seq'::regclass);


--
-- Name: userpermissions_users id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.userpermissions_users ALTER COLUMN id SET DEFAULT nextval('public.userpermissions_users_id_seq'::regclass);


--
-- Name: userpreferences userId; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.userpreferences ALTER COLUMN "userId" SET DEFAULT nextval('public."userpreferences_userId_seq"'::regclass);


--
-- Name: volumefolders id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.volumefolders ALTER COLUMN id SET DEFAULT nextval('public.volumefolders_id_seq'::regclass);


--
-- Name: volumes id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.volumes ALTER COLUMN id SET DEFAULT nextval('public.volumes_id_seq'::regclass);


--
-- Name: webauthn id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.webauthn ALTER COLUMN id SET DEFAULT nextval('public.webauthn_id_seq'::regclass);


--
-- Name: widgets id; Type: DEFAULT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.widgets ALTER COLUMN id SET DEFAULT nextval('public.widgets_id_seq'::regclass);


--
-- Data for Name: addresses; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.addresses (id, "primaryOwnerId", "countryCode", "administrativeArea", locality, "dependentLocality", "postalCode", "sortingCode", "addressLine1", "addressLine2", organization, "organizationTaxId", "fullName", "firstName", "lastName", latitude, longitude, "dateCreated", "dateUpdated", "fieldId", "addressLine3") FROM stdin;
\.


--
-- Data for Name: announcements; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.announcements (id, "userId", "pluginId", heading, body, unread, "dateRead", "dateCreated") FROM stdin;
\.


--
-- Data for Name: assetindexdata; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.assetindexdata (id, "volumeId", uri, size, "timestamp", "recordId", "inProgress", completed, "dateCreated", "dateUpdated", uid, "sessionId", "isDir", "isSkipped") FROM stdin;
\.


--
-- Data for Name: assetindexingsessions; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.assetindexingsessions (id, "indexedVolumes", "totalEntries", "processedEntries", "cacheRemoteImages", "isCli", "actionRequired", "dateCreated", "dateUpdated", uid, "processIfRootEmpty", "listEmptyFolders") FROM stdin;
\.


--
-- Data for Name: assets; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.assets (id, "volumeId", "folderId", "uploaderId", filename, kind, width, height, size, "focalPoint", "deletedWithVolume", "keptFile", "dateModified", "dateCreated", "dateUpdated", alt, "mimeType") FROM stdin;
\.


--
-- Data for Name: assets_sites; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.assets_sites ("assetId", "siteId", alt) FROM stdin;
\.


--
-- Data for Name: authenticator; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.authenticator (id, "userId", "auth2faSecret", "dateCreated", "dateUpdated", "oldTimestamp") FROM stdin;
\.


--
-- Data for Name: bulkopevents; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.bulkopevents (key, "senderClass", "eventName", "timestamp") FROM stdin;
\.


--
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.categories (id, "groupId", "parentId", "deletedWithGroup", "dateCreated", "dateUpdated") FROM stdin;
29	1	\N	\N	2023-03-09 23:28:13	2023-03-09 23:28:13
30	1	\N	\N	2023-03-09 23:28:38	2023-03-09 23:28:38
\.


--
-- Data for Name: categorygroups; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.categorygroups (id, "structureId", "fieldLayoutId", name, handle, "defaultPlacement", "dateCreated", "dateUpdated", "dateDeleted", uid) FROM stdin;
1	21	6	Sort Options	sortOptions	end	2023-03-09 23:28:07	2023-03-09 23:28:07	\N	90aa9610-a9c9-4531-95f8-d0068046ae25
\.


--
-- Data for Name: categorygroups_sites; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.categorygroups_sites (id, "groupId", "siteId", "hasUrls", "uriFormat", template, "dateCreated", "dateUpdated", uid) FROM stdin;
1	1	2	t	sort-options/{slug}	\N	2023-03-09 23:28:07	2023-03-09 23:28:07	d16aa940-ce42-44e9-87fa-2dee2356f7bd
2	1	1	t	sort-options/{slug}	\N	2023-03-09 23:28:07	2023-03-09 23:28:07	a7e5f535-86b9-4438-8b6a-f5fd760c4214
\.


--
-- Data for Name: changedattributes; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.changedattributes ("elementId", "siteId", attribute, "dateUpdated", propagated, "userId") FROM stdin;
17	2	slug	2023-03-09 23:18:44	t	1
17	2	uri	2023-03-09 23:18:44	t	1
17	2	title	2023-03-09 23:18:44	t	1
17	1	slug	2023-03-09 23:18:44	f	1
17	1	uri	2023-03-09 23:18:44	f	1
17	1	title	2023-03-09 23:18:44	f	1
17	2	postDate	2023-03-09 23:18:49	t	1
17	1	postDate	2023-03-09 23:18:49	f	1
29	2	slug	2023-03-09 23:28:28	t	1
29	2	uri	2023-03-09 23:28:28	t	1
29	2	title	2023-03-09 23:28:28	t	1
29	1	slug	2023-03-09 23:28:28	f	1
29	1	uri	2023-03-09 23:28:28	f	1
29	1	title	2023-03-09 23:28:28	f	1
30	2	slug	2023-03-09 23:28:41	t	1
30	2	uri	2023-03-09 23:28:41	t	1
30	2	title	2023-03-09 23:28:41	t	1
30	1	slug	2023-03-09 23:28:41	f	1
30	1	uri	2023-03-09 23:28:41	f	1
30	1	title	2023-03-09 23:28:41	f	1
\.


--
-- Data for Name: changedfields; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.changedfields ("elementId", "siteId", "fieldId", "dateUpdated", propagated, "userId", "layoutElementUid") FROM stdin;
2	1	2	2023-03-09 23:18:33	f	1	411d7d0b-d424-40b5-b031-7949638d70ee
2	1	1	2023-03-09 23:18:33	f	1	0                                   
17	2	3	2023-03-09 23:18:49	t	1	3f4f53e8-f9e8-452d-99a8-b59f284b5a4f
17	1	1	2023-03-09 23:19:49	f	1	0                                   
\.


--
-- Data for Name: ckeditor_references; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.ckeditor_references (id, "fieldId", "fieldInstanceUid", "sourceId", "sourceSiteId", "targetId") FROM stdin;
\.


--
-- Data for Name: content; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.content (id, "elementId", "siteId", title, "dateCreated", "dateUpdated", uid, field_description_gnysmpyf, "field_hideTitle_uwgsrdeu", "field_siteDescription_agyxnjfo", "field_siteTitle_afenfvjx", field_text_shxbyxan, "field_pageType_lmrzoxas") FROM stdin;
16	9	1	\N	2023-03-09 23:18:19	2023-03-09 23:18:19	fa960ca8-a8ff-4104-ab0b-ca2c9c1b6a27	\N	\N	\N	\N	\N	\N
17	9	2	\N	2023-03-09 23:18:19	2023-03-09 23:18:19	e3b9b45e-f78c-4f27-a544-80977948ab6b	\N	\N	\N	\N	\N	\N
38	20	1	\N	2023-03-09 23:19:24	2023-03-09 23:19:24	d4b49c3d-2442-41f3-a6ea-a6408999d50f	\N	\N	\N	\N	\N	\N
39	20	2	\N	2023-03-09 23:19:24	2023-03-09 23:19:24	481e0330-53ea-495f-ac8d-dab73907970e	\N	\N	\N	\N	\N	\N
18	10	1	\N	2023-03-09 23:18:22	2023-03-09 23:18:22	85878009-7cfa-4123-87e7-2649264c7492	\N	\N	\N	\N	<p>Homepage </p>	\N
19	10	2	\N	2023-03-09 23:18:22	2023-03-09 23:18:22	26b04f44-cb99-4735-9485-c701262a4c22	\N	\N	\N	\N	<p>Homepage </p>	\N
20	11	1	\N	2023-03-09 23:18:23	2023-03-09 23:18:23	22b6da55-db82-40e0-9331-0d51c9236432	\N	\N	\N	\N	<p>Homepage Conent </p>	\N
21	11	2	\N	2023-03-09 23:18:23	2023-03-09 23:18:23	0ac24c51-dbe0-4e56-a01a-6acca8d12b4c	\N	\N	\N	\N	<p>Homepage Conent </p>	\N
40	21	1	\N	2023-03-09 23:19:28	2023-03-09 23:19:28	2c8e1c8a-ee30-40c4-9829-b18d0719d579	\N	\N	\N	\N	<p>TEst Page Content T</p>	\N
41	21	2	\N	2023-03-09 23:19:28	2023-03-09 23:19:28	2177cb1e-9e5e-460a-a942-116adfede96a	\N	\N	\N	\N	<p>TEst Page Content T</p>	\N
22	12	1	\N	2023-03-09 23:18:25	2023-03-09 23:18:25	642df9fc-40ec-4d5a-bf4f-03eee5ca055a	\N	\N	\N	\N	<p>Homepage Conent Block</p>	\N
23	12	2	\N	2023-03-09 23:18:25	2023-03-09 23:18:25	31af14f1-0757-4501-b959-5e3acf1e64dd	\N	\N	\N	\N	<p>Homepage Conent Block</p>	\N
42	22	1	\N	2023-03-09 23:19:30	2023-03-09 23:19:30	d47a374c-a8e5-4c07-973d-3554571018cd	\N	\N	\N	\N	<p>Test Page Content T</p>	\N
43	22	2	\N	2023-03-09 23:19:31	2023-03-09 23:19:31	2e75dc63-bd75-4987-85e0-97a743f56832	\N	\N	\N	\N	<p>Test Page Content T</p>	\N
44	23	1	\N	2023-03-09 23:19:34	2023-03-09 23:19:34	adfb3eb9-240e-4d74-a1f4-83d13f6a62f0	\N	\N	\N	\N	<p>Test Page Text Conent Block T</p>	\N
45	23	2	\N	2023-03-09 23:19:34	2023-03-09 23:19:34	afef8089-6569-4b17-94f9-79b4ff1bd2f9	\N	\N	\N	\N	<p>Test Page Text Conent Block T</p>	\N
46	24	1	\N	2023-03-09 23:19:39	2023-03-09 23:19:39	abb578d9-34c0-4b81-a76a-8d6e2390745f	\N	\N	\N	\N	<p>Test Page Text Content Block T</p>	\N
47	24	2	\N	2023-03-09 23:19:39	2023-03-09 23:19:39	c474d11a-d471-4fa4-b594-210a7830945b	\N	\N	\N	\N	<p>Test Page Text Content Block T</p>	\N
\.


--
-- Data for Name: contentblocks; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.contentblocks (id, "primaryOwnerId", "fieldId") FROM stdin;
\.


--
-- Data for Name: craftidtokens; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.craftidtokens (id, "userId", "accessToken", "expiryDate", "dateCreated", "dateUpdated", uid) FROM stdin;
\.


--
-- Data for Name: deprecationerrors; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.deprecationerrors (id, key, fingerprint, "lastOccurrence", file, line, message, traces, "dateCreated", "dateUpdated", uid) FROM stdin;
1	craft\\base\\Element::getSourceUid	__string_template__ae01c4e8b29fe4193fb1f28c1c2b6835:1	2023-03-09 23:19:41	__string_template__ae01c4e8b29fe4193fb1f28c1c2b6835	1	Elements’ `getSourceUid()` method has been deprecated. Use `getCanonicalUid()` instead.	[{"args": "\\"craft\\\\base\\\\Element::getSourceUid\\", \\"Elements’ `getSourceUid()` method has been deprecated. Use `getC...\\"", "file": "/var/www/html/vendor/craftcms/cms/src/base/Element.php", "line": 2650, "class": "craft\\\\services\\\\Deprecator", "method": "log", "objectClass": "craft\\\\services\\\\Deprecator"}, {"args": null, "file": "/var/www/html/vendor/yiisoft/yii2/base/Component.php", "line": 139, "class": "craft\\\\base\\\\Element", "method": "getSourceUid", "objectClass": "craft\\\\elements\\\\Entry"}, {"args": "\\"sourceUid\\"", "file": "/var/www/html/vendor/craftcms/cms/src/base/Element.php", "line": 2059, "class": "yii\\\\base\\\\Component", "method": "__get", "objectClass": "craft\\\\elements\\\\Entry"}, {"args": "\\"sourceUid\\"", "file": "/var/www/html/vendor/craftcms/cms/src/helpers/Template.php", "line": 99, "class": "craft\\\\base\\\\Element", "method": "__get", "objectClass": "craft\\\\elements\\\\Entry"}, {"args": "craft\\\\web\\\\twig\\\\Environment, Twig\\\\Source, craft\\\\elements\\\\Entry, \\"sourceUid\\", ...", "file": null, "line": 1, "class": "craft\\\\helpers\\\\Template", "method": "attribute", "objectClass": null}, {"args": "[\\"id\\" => 19, \\"sectionId\\" => 2, \\"postDate\\" => \\"2023-03-09T15:18:00-08:00\\", \\"expiryDate\\" => null, ...], []", "file": "/var/www/html/vendor/twig/twig/src/Template.php", "line": 394, "class": "__TwigTemplate_df88fd28b20ea1faa36af129da8b1b59", "method": "doDisplay", "objectClass": "__TwigTemplate_df88fd28b20ea1faa36af129da8b1b59"}, {"args": "[\\"id\\" => 19, \\"sectionId\\" => 2, \\"postDate\\" => \\"2023-03-09T15:18:00-08:00\\", \\"expiryDate\\" => null, ...], []", "file": "/var/www/html/vendor/twig/twig/src/Template.php", "line": 367, "class": "Twig\\\\Template", "method": "displayWithErrorHandling", "objectClass": "__TwigTemplate_df88fd28b20ea1faa36af129da8b1b59"}, {"args": "[\\"id\\" => 19, \\"sectionId\\" => 2, \\"postDate\\" => \\"2023-03-09T15:18:00-08:00\\", \\"expiryDate\\" => null, ...]", "file": "/var/www/html/vendor/twig/twig/src/Template.php", "line": 379, "class": "Twig\\\\Template", "method": "display", "objectClass": "__TwigTemplate_df88fd28b20ea1faa36af129da8b1b59"}, {"args": "[\\"id\\" => 19, \\"sectionId\\" => 2, \\"postDate\\" => \\"2023-03-09T15:18:00-08:00\\", \\"expiryDate\\" => null, ...], []", "file": "/var/www/html/vendor/twig/twig/src/TemplateWrapper.php", "line": 40, "class": "Twig\\\\Template", "method": "render", "objectClass": "__TwigTemplate_df88fd28b20ea1faa36af129da8b1b59"}, {"args": "[\\"id\\" => 19, \\"sectionId\\" => 2, \\"postDate\\" => \\"2023-03-09T15:18:00-08:00\\", \\"expiryDate\\" => null, ...]", "file": "/var/www/html/vendor/craftcms/cms/src/web/View.php", "line": 634, "class": "Twig\\\\TemplateWrapper", "method": "render", "objectClass": "Twig\\\\TemplateWrapper"}, {"args": "\\"http://localhost:3000/api/preview?site={{ (_variables.site ?? ob...\\", craft\\\\elements\\\\Entry", "file": "/var/www/html/vendor/craftcms/cms/src/base/Element.php", "line": 3089, "class": "craft\\\\web\\\\View", "method": "renderObjectTemplate", "objectClass": "craft\\\\web\\\\View"}, {"args": null, "file": "/var/www/html/vendor/craftcms/cms/src/controllers/ElementsController.php", "line": 1247, "class": "craft\\\\base\\\\Element", "method": "getPreviewTargets", "objectClass": "craft\\\\elements\\\\Entry"}, {"args": "craft\\\\db\\\\Connection", "file": null, "line": null, "class": "craft\\\\controllers\\\\ElementsController", "method": "craft\\\\controllers\\\\{closure}", "objectClass": "craft\\\\controllers\\\\ElementsController"}, {"args": "Closure, craft\\\\db\\\\Connection", "file": "/var/www/html/vendor/yiisoft/yii2/db/Connection.php", "line": 818, "class": null, "method": "call_user_func", "objectClass": null}, {"args": "Closure", "file": "/var/www/html/vendor/craftcms/cms/src/controllers/ElementsController.php", "line": 1261, "class": "yii\\\\db\\\\Connection", "method": "transaction", "objectClass": "craft\\\\db\\\\Connection"}, {"args": null, "file": null, "line": null, "class": "craft\\\\controllers\\\\ElementsController", "method": "actionSaveDraft", "objectClass": "craft\\\\controllers\\\\ElementsController"}, {"args": "[craft\\\\controllers\\\\ElementsController, \\"actionSaveDraft\\"], []", "file": "/var/www/html/vendor/yiisoft/yii2/base/InlineAction.php", "line": 57, "class": null, "method": "call_user_func_array", "objectClass": null}, {"args": "[\\"p\\" => \\"admin/actions/elements/save-draft\\", \\"site\\" => \\"default\\", \\"v\\" => \\"1678403981654\\"]", "file": "/var/www/html/vendor/yiisoft/yii2/base/Controller.php", "line": 178, "class": "yii\\\\base\\\\InlineAction", "method": "runWithParams", "objectClass": "yii\\\\base\\\\InlineAction"}, {"args": "\\"save-draft\\", [\\"p\\" => \\"admin/actions/elements/save-draft\\", \\"site\\" => \\"default\\", \\"v\\" => \\"1678403981654\\"]", "file": "/var/www/html/vendor/yiisoft/yii2/base/Module.php", "line": 552, "class": "yii\\\\base\\\\Controller", "method": "runAction", "objectClass": "craft\\\\controllers\\\\ElementsController"}, {"args": "\\"elements/save-draft\\", [\\"p\\" => \\"admin/actions/elements/save-draft\\", \\"site\\" => \\"default\\", \\"v\\" => \\"1678403981654\\"]", "file": "/var/www/html/vendor/craftcms/cms/src/web/Application.php", "line": 301, "class": "yii\\\\base\\\\Module", "method": "runAction", "objectClass": "craft\\\\web\\\\Application"}, {"args": "\\"elements/save-draft\\", [\\"p\\" => \\"admin/actions/elements/save-draft\\", \\"site\\" => \\"default\\", \\"v\\" => \\"1678403981654\\"]", "file": "/var/www/html/vendor/craftcms/cms/src/web/Application.php", "line": 625, "class": "craft\\\\web\\\\Application", "method": "runAction", "objectClass": "craft\\\\web\\\\Application"}, {"args": "craft\\\\web\\\\Request", "file": "/var/www/html/vendor/craftcms/cms/src/web/Application.php", "line": 280, "class": "craft\\\\web\\\\Application", "method": "_processActionRequest", "objectClass": "craft\\\\web\\\\Application"}, {"args": "craft\\\\web\\\\Request", "file": "/var/www/html/vendor/yiisoft/yii2/base/Application.php", "line": 384, "class": "craft\\\\web\\\\Application", "method": "handleRequest", "objectClass": "craft\\\\web\\\\Application"}, {"args": null, "file": "/var/www/html/web/index.php", "line": 23, "class": "yii\\\\base\\\\Application", "method": "run", "objectClass": "craft\\\\web\\\\Application"}]	2023-03-09 23:17:07	2023-03-09 23:19:41	7b4a82cf-155f-4db9-93be-9ad5e5b853a1
\.


--
-- Data for Name: drafts; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.drafts (id, "canonicalId", "creatorId", provisional, name, notes, "trackChanges", "dateLastMerged", saved) FROM stdin;
\.


--
-- Data for Name: elementactivity; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.elementactivity ("elementId", "userId", "siteId", "draftId", type, "timestamp") FROM stdin;
\.


--
-- Data for Name: elements; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.elements (id, "canonicalId", "draftId", "revisionId", "fieldLayoutId", type, enabled, archived, "dateCreated", "dateUpdated", "dateLastMerged", "dateDeleted", uid, "deletedWithOwner") FROM stdin;
9	\N	\N	\N	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:18:19	2023-03-09 23:18:19	\N	2023-03-09 23:18:22	19c82c64-58c4-4de4-9509-c3f4e51ef7a4	\N
10	\N	\N	\N	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:18:22	2023-03-09 23:18:22	\N	2023-03-09 23:18:23	faad207f-94b4-4294-99b1-32484cd56213	\N
11	\N	\N	\N	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:18:23	2023-03-09 23:18:23	\N	2023-03-09 23:18:25	1b03a6da-b2e9-42ea-81b6-5d93827808e2	\N
12	\N	\N	\N	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:18:25	2023-03-09 23:18:25	\N	2023-03-09 23:18:28	e9fc42d8-de06-4bda-a116-08e27fb212bc	\N
20	\N	\N	\N	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:19:24	2023-03-09 23:19:24	\N	2023-03-09 23:19:28	c5f62d9c-6a3a-46f2-b0fb-876e6ce46155	\N
21	\N	\N	\N	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:19:28	2023-03-09 23:19:28	\N	2023-03-09 23:19:31	d2345fb6-2c17-4412-a145-ed7c6483a5e7	\N
22	\N	\N	\N	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:19:30	2023-03-09 23:19:30	\N	2023-03-09 23:19:34	76264fd1-5114-4a4a-9be8-7031a666d054	\N
23	\N	\N	\N	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:19:34	2023-03-09 23:19:34	\N	2023-03-09 23:19:39	967cb3c2-b67c-4580-b3a0-a21d04fcda82	\N
24	\N	\N	\N	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:19:39	2023-03-09 23:19:39	\N	2023-03-09 23:19:41	80033149-580f-49d5-b43b-afef46cfe29a	\N
26	\N	\N	\N	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:19:49	2023-03-09 23:19:49	\N	\N	595fdc01-c521-4597-9273-73f2ae331a4c	\N
28	26	\N	9	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:19:49	2023-03-09 23:19:49	\N	\N	f9a755db-e4bf-4461-89e9-da134703e83f	\N
14	\N	\N	\N	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:18:33	2023-03-09 23:18:33	\N	\N	eaa50bf7-ace4-40ef-ad5f-1bf6d5dc4214	\N
16	14	\N	6	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:18:33	2023-03-09 23:18:33	\N	\N	04e4f146-aeb5-471a-a464-eea9e4943a7c	\N
32	14	\N	11	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:18:33	2023-03-09 23:35:41	\N	\N	fee1a49c-4ec1-4e78-a59b-28b9a964d0eb	\N
34	14	\N	13	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:18:33	2023-03-20 23:08:46	\N	\N	19c4386f-42c4-41e9-9303-435bb15386b9	\N
36	14	\N	15	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:18:33	2023-03-20 23:08:47	\N	\N	ba29860d-4d1a-48bf-bccd-472231cb4ef8	\N
38	14	\N	17	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:18:33	2023-03-20 23:08:47	\N	\N	21517b54-8010-491e-bc63-ced1a6c7c6b9	\N
40	14	\N	19	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:18:33	2023-03-20 23:08:47	\N	\N	0f0e9af7-46de-48e0-89c8-f484780f8f21	\N
42	14	\N	21	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:18:33	2023-03-23 16:28:37	\N	\N	f8a98f8a-2a33-44c0-bfe6-707dc502c3c8	\N
44	14	\N	23	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:18:33	2023-03-23 16:28:37	\N	\N	a7510e1b-1c53-48d9-bd46-8c1746a094b7	\N
46	14	\N	25	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:18:33	2023-03-23 16:28:38	\N	\N	888c98ec-f51b-4d4c-99b0-0b30c6a594e7	\N
48	14	\N	27	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:18:33	2023-03-23 16:28:38	\N	\N	74db3da9-1d5d-492a-b273-02af7cf789bf	\N
50	14	\N	29	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:18:33	2023-03-23 16:40:36	\N	\N	1ecc9dd5-edad-4777-b2a8-897cb162d215	\N
52	14	\N	31	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:18:33	2023-03-23 16:40:37	\N	\N	6ded49bc-0dd9-48e2-b25c-ad0d0c2cd5c7	\N
58	14	\N	37	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:18:33	2023-03-23 17:02:12	\N	\N	835fcec7-4f1c-4f9f-b58c-d58232c61022	\N
54	14	\N	33	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:18:33	2023-03-23 16:40:37	\N	\N	8c917e05-c676-4a94-b4ad-d8060b08700a	\N
56	14	\N	35	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:18:33	2023-03-23 16:40:37	\N	\N	b829ee51-84cb-46d3-8978-eed3650d9e31	\N
60	14	\N	39	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:18:33	2023-03-23 17:02:12	\N	\N	349c0c35-3b7e-4ceb-ad97-fde5b127c405	\N
62	14	\N	41	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:18:33	2023-03-23 17:02:13	\N	\N	4955211b-bfd1-41c0-a821-0a9e0e055105	\N
64	14	\N	43	5	benf\\neo\\elements\\Block	t	f	2023-03-09 23:18:33	2023-03-23 17:02:13	\N	\N	8855d524-ce7b-47bc-a9e4-2e29ef084458	\N
29	\N	\N	\N	6	craft\\elements\\Category	t	f	2023-03-09 23:28:13	2023-03-09 23:28:36	\N	\N	7b4e4b19-1746-4a87-91ff-c6425e039509	\N
30	\N	\N	\N	6	craft\\elements\\Category	t	f	2023-03-09 23:28:38	2023-03-09 23:28:59	\N	\N	2222f67f-ad04-43c2-889d-8dfb410e4154	\N
3	2	\N	1	1	craft\\elements\\Entry	t	f	2023-03-09 23:07:39	2023-03-09 23:07:39	\N	\N	584e0c11-423f-437a-ade0-9af09262b9b3	\N
4	2	\N	2	1	craft\\elements\\Entry	t	f	2023-03-09 23:07:39	2023-03-09 23:07:39	\N	\N	acd50ebc-8aa3-4dff-83fc-ff50f25d8db8	\N
6	2	\N	3	1	craft\\elements\\Entry	t	f	2023-03-09 23:07:40	2023-03-09 23:07:40	\N	\N	bd9bc071-544e-4a79-80ad-c3fe7e09be7d	\N
7	2	\N	4	1	craft\\elements\\Entry	t	f	2023-03-09 23:07:40	2023-03-09 23:07:40	\N	\N	296963d6-33b0-4d72-9acf-df7a65263889	\N
15	2	\N	5	1	craft\\elements\\Entry	t	f	2023-03-09 23:18:33	2023-03-09 23:18:33	\N	\N	a11c0694-ad78-4b74-8ddb-d879cf8f4029	\N
31	2	\N	10	1	craft\\elements\\Entry	t	f	2023-03-09 23:35:41	2023-03-09 23:35:41	\N	\N	ab351259-0915-4fbb-b4d9-894e41f92afe	\N
33	2	\N	12	1	craft\\elements\\Entry	t	f	2023-03-20 23:08:46	2023-03-20 23:08:46	\N	\N	305f289c-3b33-4400-963b-84e5fbe991b5	\N
35	2	\N	14	1	craft\\elements\\Entry	t	f	2023-03-20 23:08:47	2023-03-20 23:08:47	\N	\N	3a966bdf-536a-459c-a80f-6ead79146fc2	\N
37	2	\N	16	1	craft\\elements\\Entry	t	f	2023-03-20 23:08:47	2023-03-20 23:08:47	\N	\N	d788cecd-a3a8-4a03-bdd0-71612d9be56b	\N
39	2	\N	18	1	craft\\elements\\Entry	t	f	2023-03-20 23:08:47	2023-03-20 23:08:47	\N	\N	1c89ddd7-c8b2-48ab-9244-52fce24cebba	\N
41	2	\N	20	1	craft\\elements\\Entry	t	f	2023-03-23 16:28:37	2023-03-23 16:28:37	\N	\N	fffa6bc0-ddf1-44b1-b14a-1abda69d1196	\N
43	2	\N	22	1	craft\\elements\\Entry	t	f	2023-03-23 16:28:37	2023-03-23 16:28:37	\N	\N	5a4b80eb-1294-4b07-b1f8-4b6a01b35aeb	\N
45	2	\N	24	1	craft\\elements\\Entry	t	f	2023-03-23 16:28:37	2023-03-23 16:28:38	\N	\N	55c4df26-16a2-4197-9754-c4821136b50e	\N
47	2	\N	26	1	craft\\elements\\Entry	t	f	2023-03-23 16:28:38	2023-03-23 16:28:38	\N	\N	d7d3f7b3-e715-41f6-998d-a4baae9e127b	\N
49	2	\N	28	1	craft\\elements\\Entry	t	f	2023-03-23 16:40:36	2023-03-23 16:40:36	\N	\N	60fb124d-ddd0-44e5-998b-9d019b111fb8	\N
59	2	\N	38	1	craft\\elements\\Entry	t	f	2023-03-23 17:02:12	2023-03-23 17:02:12	\N	\N	1c3c8a44-c84e-42e5-95cc-ddc88a3a001d	\N
51	2	\N	30	1	craft\\elements\\Entry	t	f	2023-03-23 16:40:37	2023-03-23 16:40:37	\N	\N	dc565d63-3d26-4165-87b7-ef8cc699285b	\N
53	2	\N	32	1	craft\\elements\\Entry	t	f	2023-03-23 16:40:37	2023-03-23 16:40:37	\N	\N	a30c401f-cbf1-43ce-95dc-3f4504faf249	\N
55	2	\N	34	1	craft\\elements\\Entry	t	f	2023-03-23 16:40:37	2023-03-23 16:40:37	\N	\N	a97a591c-62a9-433b-b873-65acacf5de0b	\N
63	2	\N	42	1	craft\\elements\\Entry	t	f	2023-03-23 17:02:13	2023-03-23 17:02:13	\N	\N	0f5aa4af-9c10-4127-9b17-7a79d0fb6199	\N
57	2	\N	36	1	craft\\elements\\Entry	t	f	2023-03-23 17:02:12	2023-03-23 17:02:12	\N	\N	2f81f782-e1d8-4cf2-9712-55c4875fd6fe	\N
2	\N	\N	\N	1	craft\\elements\\Entry	t	f	2023-03-09 23:07:39	2023-03-23 17:02:13	\N	\N	72187f7f-0783-4844-86aa-da288f1fa4b8	\N
61	2	\N	40	1	craft\\elements\\Entry	t	f	2023-03-23 17:02:13	2023-03-23 17:02:13	\N	\N	41aa6ad3-2ca3-4b6a-94bd-cda4de5a9f06	\N
27	17	\N	8	2	craft\\elements\\Entry	t	f	2023-03-09 23:19:49	2023-03-09 23:19:49	\N	\N	1c1f549d-e77a-47e8-b1af-5308fb7842a5	\N
18	17	\N	7	2	craft\\elements\\Entry	t	f	2023-03-09 23:18:49	2023-03-09 23:18:49	\N	\N	ca4e13f5-e873-4594-a8f4-270db9197be0	\N
17	\N	\N	\N	2	craft\\elements\\Entry	t	f	2023-03-09 23:18:39	2023-03-09 23:19:49	\N	\N	c720e67d-7469-4855-8134-0e05bfb20a41	\N
5	\N	\N	\N	4	craft\\elements\\GlobalSet	t	f	2023-03-09 23:07:39	2023-03-23 17:02:13	\N	\N	aee57b4f-2623-44fc-af2b-c670f6e1babe	\N
1	\N	\N	\N	\N	craft\\elements\\User	t	f	2023-03-08 19:30:16	2023-03-08 19:30:16	\N	\N	e3b4641a-9945-4710-a415-0083d99e6c2e	\N
\.


--
-- Data for Name: elements_bulkops; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.elements_bulkops ("elementId", key, "timestamp") FROM stdin;
\.


--
-- Data for Name: elements_owners; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.elements_owners ("elementId", "ownerId", "sortOrder") FROM stdin;
14	2	1
16	15	1
26	17	1
28	27	1
32	31	1
34	33	1
36	35	1
38	37	1
40	39	1
42	41	1
44	43	1
46	45	1
48	47	1
50	49	1
52	51	1
54	53	1
56	55	1
58	57	1
60	59	1
62	61	1
64	63	1
\.


--
-- Data for Name: elements_sites; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.elements_sites (id, "elementId", "siteId", slug, uri, enabled, "dateCreated", "dateUpdated", uid, title, content) FROM stdin;
16	9	1	\N	\N	t	2023-03-09 23:18:19	2023-03-09 23:18:19	4536161a-8d6f-4659-a2b0-0a2ef5b5cb21	\N	\N
17	9	2	\N	\N	t	2023-03-09 23:18:19	2023-03-09 23:18:19	ccc402e8-3161-457b-bd4a-599f55bc464d	\N	\N
18	10	1	\N	\N	t	2023-03-09 23:18:22	2023-03-09 23:18:22	46e45931-2322-4c34-99d1-be8122b7d4dd	\N	\N
19	10	2	\N	\N	t	2023-03-09 23:18:22	2023-03-09 23:18:22	f0315bee-1f0f-4479-83f6-c5446e3dd46c	\N	\N
20	11	1	\N	\N	t	2023-03-09 23:18:23	2023-03-09 23:18:23	159eea1d-a018-42dd-b3e1-02a38ba8b3ac	\N	\N
21	11	2	\N	\N	t	2023-03-09 23:18:23	2023-03-09 23:18:23	f1bb30c0-a22b-4c91-aeb8-4c6bdfd12b70	\N	\N
22	12	1	\N	\N	t	2023-03-09 23:18:25	2023-03-09 23:18:25	512c5ad5-cc31-43d6-a844-3faca3e3ba5e	\N	\N
23	12	2	\N	\N	t	2023-03-09 23:18:25	2023-03-09 23:18:25	2874e837-ddae-49e4-9b50-c334b655e3ab	\N	\N
38	20	1	\N	\N	t	2023-03-09 23:19:24	2023-03-09 23:19:24	60cdd1f3-26ab-4891-a9ff-125eff9aed6e	\N	\N
39	20	2	\N	\N	t	2023-03-09 23:19:24	2023-03-09 23:19:24	dedb91cb-97d8-4fe4-81cc-f352f03f534c	\N	\N
40	21	1	\N	\N	t	2023-03-09 23:19:28	2023-03-09 23:19:28	27fd3394-f6c3-407e-8fd7-34224494c247	\N	\N
41	21	2	\N	\N	t	2023-03-09 23:19:28	2023-03-09 23:19:28	01ff9d16-f795-4d2d-80cd-8ce71054eb2f	\N	\N
42	22	1	\N	\N	t	2023-03-09 23:19:30	2023-03-09 23:19:30	20c0a999-10cd-438a-8258-70a6ba107237	\N	\N
43	22	2	\N	\N	t	2023-03-09 23:19:31	2023-03-09 23:19:31	e063f297-6b2f-43de-855b-eb9ea34bcb6e	\N	\N
44	23	1	\N	\N	t	2023-03-09 23:19:34	2023-03-09 23:19:34	0bc67dc9-cd16-45e8-afe9-4c2306a5b8e8	\N	\N
45	23	2	\N	\N	t	2023-03-09 23:19:34	2023-03-09 23:19:34	88971a29-8139-4bce-b06c-a8a2cac15f5f	\N	\N
46	24	1	\N	\N	t	2023-03-09 23:19:39	2023-03-09 23:19:39	5c67aa13-12d8-43be-947c-9f410d6cd927	\N	\N
47	24	2	\N	\N	t	2023-03-09 23:19:39	2023-03-09 23:19:39	8718fb8d-e404-4aaf-afc4-43996196284a	\N	\N
50	26	1	\N	\N	t	2023-03-09 23:19:49	2023-03-09 23:19:49	c76a3927-83c4-475b-b48d-e822e7815928	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Test Page Text Content Block</p>"}
51	26	2	\N	\N	t	2023-03-09 23:19:49	2023-03-09 23:19:49	1307efb4-95ce-4846-9116-1898a58df595	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Test Page Text Content Block</p>"}
54	28	1	\N	\N	t	2023-03-09 23:19:49	2023-03-09 23:19:49	251e0ccb-717b-4a94-a34d-9acdb8108958	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Test Page Text Content Block</p>"}
55	28	2	\N	\N	t	2023-03-09 23:19:49	2023-03-09 23:19:49	7735f814-c61f-4ee9-bfdd-7c6756959ba5	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Test Page Text Content Block</p>"}
26	14	1	\N	\N	t	2023-03-09 23:18:33	2023-03-09 23:18:33	aeedf885-a165-46f8-ae1e-872ad6b7e379	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
27	14	2	\N	\N	t	2023-03-09 23:18:33	2023-03-09 23:18:33	7327b285-4bf4-439a-9206-ccdddbbd51b1	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
30	16	1	\N	\N	t	2023-03-09 23:18:33	2023-03-09 23:18:33	b08c458b-ebe0-4c26-b889-d26d3b29cb16	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
31	16	2	\N	\N	t	2023-03-09 23:18:33	2023-03-09 23:18:33	8cf825ee-8288-46be-addf-cd486763802a	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
62	32	1	\N	\N	t	2023-03-09 23:35:41	2023-03-09 23:35:41	98e7d0bf-3f8d-4544-8ae9-6e88fd971c29	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
63	32	2	\N	\N	t	2023-03-09 23:35:41	2023-03-09 23:35:41	f46de56f-e822-46e0-92dd-792857e7f37e	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
66	34	1	\N	\N	t	2023-03-20 23:08:46	2023-03-20 23:08:46	68c08dad-327b-4fd4-9ec5-8137238dab30	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
67	34	2	\N	\N	t	2023-03-20 23:08:46	2023-03-20 23:08:46	71a2e9e5-8d1d-4e13-8d91-6d6a66d3efe7	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
70	36	1	\N	\N	t	2023-03-20 23:08:47	2023-03-20 23:08:47	39404d66-d4a7-478d-844d-ba17f5d39d65	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
71	36	2	\N	\N	t	2023-03-20 23:08:47	2023-03-20 23:08:47	a699495a-3bb2-465d-aacf-39207799c232	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
74	38	1	\N	\N	t	2023-03-20 23:08:47	2023-03-20 23:08:47	195e2362-cb99-4ad5-8caf-c71af2ad9542	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
75	38	2	\N	\N	t	2023-03-20 23:08:47	2023-03-20 23:08:47	2dcc8df8-65ea-47e4-9189-3110fa9710d7	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
78	40	1	\N	\N	t	2023-03-20 23:08:47	2023-03-20 23:08:47	2a0f1c67-32c2-480a-8121-3373a6858d30	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
79	40	2	\N	\N	t	2023-03-20 23:08:47	2023-03-20 23:08:47	ce8f0293-e55c-4889-babd-9253f6b871ee	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
56	29	1	ascending	sort-options/ascending	t	2023-03-09 23:28:13	2023-03-09 23:28:28	34c479fe-a15b-4b16-a4d6-585b11be7730	Ascending	\N
57	29	2	ascending	sort-options/ascending	t	2023-03-09 23:28:13	2023-03-09 23:28:28	5b783dad-b131-4a8b-98f8-afa063ec6a55	Ascending	\N
58	30	1	descending	sort-options/descending	t	2023-03-09 23:28:38	2023-03-09 23:28:41	5fab4420-442a-4695-ab8e-c439369b52a4	Descending	\N
59	30	2	descending	sort-options/descending	t	2023-03-09 23:28:38	2023-03-09 23:28:41	a66c5245-2be9-4286-aace-93996660a417	Descending	\N
4	3	1	homepage	__home__	t	2023-03-09 23:07:39	2023-03-09 23:07:39	49dc5687-8b67-44c1-8dc5-32730368cc24	Homepage	\N
5	3	2	homepage	es	t	2023-03-09 23:07:39	2023-03-09 23:07:39	f10ca31c-7fe6-47ae-8197-1dff32778cdb	Homepage	\N
6	4	1	homepage	__home__	t	2023-03-09 23:07:39	2023-03-09 23:07:39	b13b1155-e08e-4f8d-9bae-828a38f6339c	Homepage	\N
7	4	2	homepage	es	t	2023-03-09 23:07:39	2023-03-09 23:07:39	17c95bf4-8a63-4734-80a5-0c5d84969926	Homepage	\N
10	6	1	homepage	__home__	t	2023-03-09 23:07:40	2023-03-09 23:07:40	6c2b88c5-d533-4382-81e9-0404a14f2b1d	Homepage	\N
11	6	2	homepage	es	t	2023-03-09 23:07:40	2023-03-09 23:07:40	a4853140-8738-40e9-a811-ea033b6cfc3a	Homepage	\N
12	7	1	homepage	__home__	t	2023-03-09 23:07:40	2023-03-09 23:07:40	3551d5a3-dcec-4183-8fee-a732f8386b98	Homepage	\N
13	7	2	homepage	es	t	2023-03-09 23:07:40	2023-03-09 23:07:40	7cea37fc-9b98-493d-a901-7eed6a62cce0	Homepage	\N
28	15	1	homepage	__home__	t	2023-03-09 23:18:33	2023-03-09 23:18:33	70109052-bcb9-46d4-9c17-2adf2646ca15	Homepage	{"411d7d0b-d424-40b5-b031-7949638d70ee": "Homepage"}
29	15	2	homepage	es	t	2023-03-09 23:18:33	2023-03-09 23:18:33	b16b6b82-45be-4cf1-abeb-f291d84ec1b5	Homepage	\N
60	31	1	homepage	__home__	t	2023-03-09 23:35:41	2023-03-09 23:35:41	fe3d17f8-f4c2-4dc2-9bf9-9a5d4361bc4b	Homepage	{"411d7d0b-d424-40b5-b031-7949638d70ee": "Homepage"}
61	31	2	homepage	es	t	2023-03-09 23:35:41	2023-03-09 23:35:41	12a42524-1607-441c-b2a7-68c23cdd784d	Homepage	\N
65	33	1	homepage	__home__	t	2023-03-20 23:08:46	2023-03-20 23:08:46	c348ba85-ca3a-4f23-b78c-41bcd2fb95a6	Homepage	{"411d7d0b-d424-40b5-b031-7949638d70ee": "Homepage"}
64	33	2	homepage	es	t	2023-03-20 23:08:46	2023-03-20 23:08:46	4068e390-feab-4905-aac2-8ee7a8cc7e29	Homepage	\N
69	35	1	homepage	__home__	t	2023-03-20 23:08:47	2023-03-20 23:08:47	f1d83f1f-040c-4727-8fc4-d8d53b682bee	Homepage	{"411d7d0b-d424-40b5-b031-7949638d70ee": "Homepage"}
68	35	2	homepage	es	t	2023-03-20 23:08:47	2023-03-20 23:08:47	c3702a6c-efaf-49db-b1e1-5138fccb56ec	Homepage	\N
82	42	1	\N	\N	t	2023-03-23 16:28:37	2023-03-23 16:28:37	29857147-de89-4290-b44b-e3e91e49b866	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
83	42	2	\N	\N	t	2023-03-23 16:28:37	2023-03-23 16:28:37	1d4a3d55-0d0d-45d2-9633-724d895b45b4	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
86	44	1	\N	\N	t	2023-03-23 16:28:37	2023-03-23 16:28:37	5aea1f20-865b-4c80-bc28-fc9092b4b22d	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
87	44	2	\N	\N	t	2023-03-23 16:28:37	2023-03-23 16:28:37	ed690653-9651-4328-9ccb-4712b8f44bfd	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
90	46	1	\N	\N	t	2023-03-23 16:28:38	2023-03-23 16:28:38	f325ee74-4de5-40ab-9bb6-a30f0519c051	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
91	46	2	\N	\N	t	2023-03-23 16:28:38	2023-03-23 16:28:38	4d8591c0-e6ed-45f9-ab60-a20982bac3ae	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
94	48	1	\N	\N	t	2023-03-23 16:28:38	2023-03-23 16:28:38	ce748863-3a5f-47f2-b5f1-392ff9c4ff19	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
95	48	2	\N	\N	t	2023-03-23 16:28:38	2023-03-23 16:28:38	3394b992-a3fc-4474-915e-dfe9e2785b87	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
98	50	1	\N	\N	t	2023-03-23 16:40:36	2023-03-23 16:40:36	4784375c-b8ff-4519-bff6-dea81212bb35	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
99	50	2	\N	\N	t	2023-03-23 16:40:37	2023-03-23 16:40:37	db665959-16bc-4afd-b6fd-e9371f350b80	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
102	52	1	\N	\N	t	2023-03-23 16:40:37	2023-03-23 16:40:37	8dabcba1-8610-4315-b3e9-2de2a50c93a9	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
103	52	2	\N	\N	t	2023-03-23 16:40:37	2023-03-23 16:40:37	20378632-b503-4b8e-8cb8-2fe21be51199	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
114	58	1	\N	\N	t	2023-03-23 17:02:12	2023-03-23 17:02:12	a01376de-d61b-4a71-9c43-41cc10801fb6	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
73	37	1	homepage	__home__	t	2023-03-20 23:08:47	2023-03-20 23:08:47	8e1bd2f4-53c2-4180-ad24-aff44b1962e0	Homepage	{"411d7d0b-d424-40b5-b031-7949638d70ee": "Homepage"}
72	37	2	homepage	es	t	2023-03-20 23:08:47	2023-03-20 23:08:47	a084afb7-2c17-4dfb-95cf-7be8aadd1d53	Homepage	\N
77	39	1	homepage	__home__	t	2023-03-20 23:08:47	2023-03-20 23:08:47	02641f0f-5e14-4549-9f65-accaf10d58e6	Homepage	{"411d7d0b-d424-40b5-b031-7949638d70ee": "Homepage"}
76	39	2	homepage	es	t	2023-03-20 23:08:47	2023-03-20 23:08:47	22507100-8196-40e1-86cb-ab1b6ea9d250	Homepage	\N
80	41	1	homepage	__home__	t	2023-03-23 16:28:37	2023-03-23 16:28:37	58b08556-c767-4670-8ec3-5479912437cd	Homepage	{"411d7d0b-d424-40b5-b031-7949638d70ee": "Homepage"}
81	41	2	homepage	es	t	2023-03-23 16:28:37	2023-03-23 16:28:37	0d5192f5-bace-4563-b5a7-5e1c17b0b7bf	Homepage	\N
84	43	1	homepage	__home__	t	2023-03-23 16:28:37	2023-03-23 16:28:37	3e3d5dd6-72db-41ee-a771-4956898b2972	Homepage	{"411d7d0b-d424-40b5-b031-7949638d70ee": "Homepage"}
85	43	2	homepage	es	t	2023-03-23 16:28:37	2023-03-23 16:28:37	102487b1-37f5-4b0e-8da8-167e2eded686	Homepage	\N
88	45	1	homepage	__home__	t	2023-03-23 16:28:38	2023-03-23 16:28:38	292fbf3c-b5f7-4f6c-8b39-cac7937260eb	Homepage	{"411d7d0b-d424-40b5-b031-7949638d70ee": "Homepage"}
89	45	2	homepage	es	t	2023-03-23 16:28:38	2023-03-23 16:28:38	869860a9-aa39-471f-af8a-8d97233dbabe	Homepage	\N
92	47	1	homepage	__home__	t	2023-03-23 16:28:38	2023-03-23 16:28:38	64ade2db-0371-49b9-9e02-0e94cbe5e20d	Homepage	{"411d7d0b-d424-40b5-b031-7949638d70ee": "Homepage"}
93	47	2	homepage	es	t	2023-03-23 16:28:38	2023-03-23 16:28:38	1db56c41-d68e-4273-9d4a-336ea52b7983	Homepage	\N
96	49	1	homepage	__home__	t	2023-03-23 16:40:36	2023-03-23 16:40:36	90e85ddc-d01a-4e3d-9fa5-3667a61091ce	Homepage	{"411d7d0b-d424-40b5-b031-7949638d70ee": "Homepage"}
97	49	2	homepage	es	t	2023-03-23 16:40:36	2023-03-23 16:40:36	b58461b5-d8ba-46a9-aa61-4e5f5610923c	Homepage	\N
116	59	1	homepage	__home__	t	2023-03-23 17:02:12	2023-03-23 17:02:12	6ed223a7-0e5c-4b13-a7da-c7e7511ac02f	Homepage	{"411d7d0b-d424-40b5-b031-7949638d70ee": "Homepage"}
117	59	2	homepage	es	t	2023-03-23 17:02:12	2023-03-23 17:02:12	1d2adb91-3b0d-4cd4-801e-2cdedad3facc	Homepage	\N
100	51	1	homepage	__home__	t	2023-03-23 16:40:37	2023-03-23 16:40:37	5a0c5f55-cf5d-4cb0-9eea-b69723bce645	Homepage	{"411d7d0b-d424-40b5-b031-7949638d70ee": "Homepage"}
101	51	2	homepage	es	t	2023-03-23 16:40:37	2023-03-23 16:40:37	7449f663-37d6-403c-bf4e-b9e2df4ea2c6	Homepage	\N
104	53	1	homepage	__home__	t	2023-03-23 16:40:37	2023-03-23 16:40:37	3931d7cf-4925-479a-bb5b-77ec42da4b67	Homepage	{"411d7d0b-d424-40b5-b031-7949638d70ee": "Homepage"}
105	53	2	homepage	es	t	2023-03-23 16:40:37	2023-03-23 16:40:37	662a439c-6e11-4f8a-a16a-0bf8f840f5b5	Homepage	\N
108	55	1	homepage	__home__	t	2023-03-23 16:40:37	2023-03-23 16:40:37	eb800e82-e747-45c8-950e-d6a2cf9d878f	Homepage	{"411d7d0b-d424-40b5-b031-7949638d70ee": "Homepage"}
109	55	2	homepage	es	t	2023-03-23 16:40:37	2023-03-23 16:40:37	da6f2ab1-7125-43cd-ac70-4fd7f4414d0a	Homepage	\N
124	63	1	homepage	__home__	t	2023-03-23 17:02:13	2023-03-23 17:02:13	452b13b8-ff20-4525-a922-bf0927a997c5	Homepage	{"411d7d0b-d424-40b5-b031-7949638d70ee": "Homepage"}
125	63	2	homepage	es	t	2023-03-23 17:02:13	2023-03-23 17:02:13	8fc5f1d6-3642-42ff-8332-e9fb7d6b8262	Homepage	\N
112	57	1	homepage	__home__	t	2023-03-23 17:02:12	2023-03-23 17:02:12	c3cc4a6f-1885-46a2-be0d-7851f0333836	Homepage	{"411d7d0b-d424-40b5-b031-7949638d70ee": "Homepage"}
113	57	2	homepage	es	t	2023-03-23 17:02:12	2023-03-23 17:02:12	48b95cdd-dc5b-47ae-bfeb-f8fcced42447	Homepage	\N
2	2	1	homepage	__home__	t	2023-03-09 23:07:39	2023-03-09 23:07:39	7c7072db-5bd3-4188-9a17-d96256ee0c34	Homepage	{"411d7d0b-d424-40b5-b031-7949638d70ee": "Homepage"}
3	2	2	homepage	es	t	2023-03-09 23:07:39	2023-03-09 23:07:39	0fad21df-a797-4036-9900-8644a7e0f033	Homepage	\N
120	61	1	homepage	__home__	t	2023-03-23 17:02:13	2023-03-23 17:02:13	a6b2f20f-b559-4ff1-8532-dd5d3d2477cb	Homepage	{"411d7d0b-d424-40b5-b031-7949638d70ee": "Homepage"}
121	61	2	homepage	es	t	2023-03-23 17:02:13	2023-03-23 17:02:13	0affcc1b-4039-4085-8f4b-0e5ef276e70f	Homepage	\N
52	27	1	test-page	test-page	t	2023-03-09 23:19:49	2023-03-09 23:19:49	0c83c7df-3ee7-49d5-8caa-1e1787a92d9c	Test Page	{"3f4f53e8-f9e8-452d-99a8-b59f284b5a4f": false}
53	27	2	test-page	es/test-page	t	2023-03-09 23:19:49	2023-03-09 23:19:49	124bfb8f-f3c9-4bee-945a-0d02934dabb9	Test Page	{"3f4f53e8-f9e8-452d-99a8-b59f284b5a4f": false}
34	18	1	test-page	test-page	t	2023-03-09 23:18:49	2023-03-09 23:18:49	e590bedf-d0ce-4b79-a8ea-b26d8719961a	Test Page	{"3f4f53e8-f9e8-452d-99a8-b59f284b5a4f": false}
35	18	2	test-page	es/test-page	t	2023-03-09 23:18:49	2023-03-09 23:18:49	50caf257-2516-4b3f-a624-4c2ffa02a0cc	Test Page	{"3f4f53e8-f9e8-452d-99a8-b59f284b5a4f": false}
32	17	1	test-page	test-page	t	2023-03-09 23:18:39	2023-03-09 23:18:44	4780ac21-98f6-4138-97e2-6d30d77f9366	Test Page	{"3f4f53e8-f9e8-452d-99a8-b59f284b5a4f": false}
33	17	2	test-page	es/test-page	t	2023-03-09 23:18:39	2023-03-09 23:18:44	a61403ea-7f69-46a2-be29-cd0aa8f4ade4	Test Page	{"3f4f53e8-f9e8-452d-99a8-b59f284b5a4f": false}
8	5	1	\N	\N	t	2023-03-09 23:07:39	2023-03-09 23:07:39	c85c0668-7572-48a3-b7a8-42b0be02a366	\N	{"1f56c450-493e-4a05-b8b0-9a1fd4ed62e6": "Rubin EPO Craft", "b80c2f9e-9481-4002-ba08-e9f5f6a0d1b9": "Rubin EPO Craft"}
9	5	2	\N	\N	t	2023-03-09 23:07:39	2023-03-09 23:07:39	488e7df3-b766-4ad0-b2c0-1c65dfc1d748	\N	{"1f56c450-493e-4a05-b8b0-9a1fd4ed62e6": "Rubin EPO Craft", "b80c2f9e-9481-4002-ba08-e9f5f6a0d1b9": "Rubin EPO Craft"}
1	1	1	\N	\N	t	2023-03-08 19:30:16	2023-03-08 19:30:16	3ce4823d-0b96-40b7-9bee-1553cc03ea35	\N	\N
115	58	2	\N	\N	t	2023-03-23 17:02:12	2023-03-23 17:02:12	925ccf34-cc7e-433b-bb7b-2f18e547e7d1	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
106	54	1	\N	\N	t	2023-03-23 16:40:37	2023-03-23 16:40:37	504d295a-5a9f-4d9e-a92d-aea57eb36d88	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
107	54	2	\N	\N	t	2023-03-23 16:40:37	2023-03-23 16:40:37	f7b92258-df66-42de-a5d0-32195bd4c0bd	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
110	56	1	\N	\N	t	2023-03-23 16:40:37	2023-03-23 16:40:37	70b2a4ca-a847-40b3-9a3f-1c5a62998312	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
111	56	2	\N	\N	t	2023-03-23 16:40:37	2023-03-23 16:40:37	f947c4d1-5dd4-497f-9dca-11efafb7474e	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
118	60	1	\N	\N	t	2023-03-23 17:02:12	2023-03-23 17:02:12	bafdf91e-0fa5-4e86-a0ec-695444e1e5b2	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
119	60	2	\N	\N	t	2023-03-23 17:02:12	2023-03-23 17:02:12	84d8a43f-4eed-434b-848d-02c7bd24bbd3	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
122	62	1	\N	\N	t	2023-03-23 17:02:13	2023-03-23 17:02:13	1bc68390-52b7-447c-9e6f-95f0d0fb5abf	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
123	62	2	\N	\N	t	2023-03-23 17:02:13	2023-03-23 17:02:13	941f01be-343d-4b9e-bee2-be1e94329f8d	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
126	64	1	\N	\N	t	2023-03-23 17:02:13	2023-03-23 17:02:13	ba731d7b-9c93-4ac6-b99d-66cf6655db2e	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
127	64	2	\N	\N	t	2023-03-23 17:02:13	2023-03-23 17:02:13	a399db32-2f9d-400f-9073-6d98d37dfd54	\N	{"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7": "<p>Homepage Text Content Block</p>"}
\.


--
-- Data for Name: entries; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.entries (id, "sectionId", "parentId", "typeId", "postDate", "expiryDate", "deletedWithEntryType", "dateCreated", "dateUpdated", "primaryOwnerId", "fieldId", "deletedWithSection", status) FROM stdin;
2	1	\N	1	2023-03-09 23:07:00	\N	\N	2023-03-09 23:07:39	2023-03-09 23:07:39	\N	\N	\N	live
3	1	\N	1	2023-03-09 23:07:00	\N	\N	2023-03-09 23:07:39	2023-03-09 23:07:39	\N	\N	\N	live
4	1	\N	1	2023-03-09 23:07:00	\N	\N	2023-03-09 23:07:39	2023-03-09 23:07:39	\N	\N	\N	live
6	1	\N	1	2023-03-09 23:07:00	\N	\N	2023-03-09 23:07:40	2023-03-09 23:07:40	\N	\N	\N	live
7	1	\N	1	2023-03-09 23:07:00	\N	\N	2023-03-09 23:07:40	2023-03-09 23:07:40	\N	\N	\N	live
15	1	\N	1	2023-03-09 23:07:00	\N	\N	2023-03-09 23:18:33	2023-03-09 23:18:33	\N	\N	\N	live
17	2	\N	2	2023-03-09 23:18:00	\N	\N	2023-03-09 23:18:39	2023-03-09 23:18:49	\N	\N	\N	live
18	2	\N	2	2023-03-09 23:18:00	\N	\N	2023-03-09 23:18:49	2023-03-09 23:18:49	\N	\N	\N	live
27	2	\N	2	2023-03-09 23:18:00	\N	\N	2023-03-09 23:19:49	2023-03-09 23:19:49	\N	\N	\N	live
31	1	\N	1	2023-03-09 23:07:00	\N	\N	2023-03-09 23:35:41	2023-03-09 23:35:41	\N	\N	\N	live
33	1	\N	1	2023-03-09 23:07:00	\N	\N	2023-03-20 23:08:46	2023-03-20 23:08:46	\N	\N	\N	live
35	1	\N	1	2023-03-09 23:07:00	\N	\N	2023-03-20 23:08:47	2023-03-20 23:08:47	\N	\N	\N	live
37	1	\N	1	2023-03-09 23:07:00	\N	\N	2023-03-20 23:08:47	2023-03-20 23:08:47	\N	\N	\N	live
39	1	\N	1	2023-03-09 23:07:00	\N	\N	2023-03-20 23:08:47	2023-03-20 23:08:47	\N	\N	\N	live
41	1	\N	1	2023-03-09 23:07:00	\N	\N	2023-03-23 16:28:37	2023-03-23 16:28:37	\N	\N	\N	live
43	1	\N	1	2023-03-09 23:07:00	\N	\N	2023-03-23 16:28:37	2023-03-23 16:28:37	\N	\N	\N	live
45	1	\N	1	2023-03-09 23:07:00	\N	\N	2023-03-23 16:28:38	2023-03-23 16:28:38	\N	\N	\N	live
47	1	\N	1	2023-03-09 23:07:00	\N	\N	2023-03-23 16:28:38	2023-03-23 16:28:38	\N	\N	\N	live
49	1	\N	1	2023-03-09 23:07:00	\N	\N	2023-03-23 16:40:36	2023-03-23 16:40:36	\N	\N	\N	live
51	1	\N	1	2023-03-09 23:07:00	\N	\N	2023-03-23 16:40:37	2023-03-23 16:40:37	\N	\N	\N	live
53	1	\N	1	2023-03-09 23:07:00	\N	\N	2023-03-23 16:40:37	2023-03-23 16:40:37	\N	\N	\N	live
55	1	\N	1	2023-03-09 23:07:00	\N	\N	2023-03-23 16:40:37	2023-03-23 16:40:37	\N	\N	\N	live
57	1	\N	1	2023-03-09 23:07:00	\N	\N	2023-03-23 17:02:12	2023-03-23 17:02:12	\N	\N	\N	live
59	1	\N	1	2023-03-09 23:07:00	\N	\N	2023-03-23 17:02:12	2023-03-23 17:02:12	\N	\N	\N	live
61	1	\N	1	2023-03-09 23:07:00	\N	\N	2023-03-23 17:02:13	2023-03-23 17:02:13	\N	\N	\N	live
63	1	\N	1	2023-03-09 23:07:00	\N	\N	2023-03-23 17:02:13	2023-03-23 17:02:13	\N	\N	\N	live
\.


--
-- Data for Name: entries_authors; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.entries_authors ("entryId", "authorId", "sortOrder") FROM stdin;
17	1	1
18	1	1
27	1	1
\.


--
-- Data for Name: entrytypes; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.entrytypes (id, "fieldLayoutId", name, handle, "hasTitleField", "titleTranslationMethod", "titleTranslationKeyFormat", "titleFormat", "dateCreated", "dateUpdated", "dateDeleted", uid, "showStatusField", "slugTranslationMethod", "slugTranslationKeyFormat", "showSlugField", icon, color, description, "uiLabelFormat", "allowLineBreaksInTitles") FROM stdin;
1	1	Homepage	homepage	t	site	\N	{section.name|raw}	2023-03-09 23:07:39	2023-03-09 23:07:39	\N	6f0c128e-9978-41c2-b982-dcdf3933b0e2	t	site	\N	t	\N	\N	\N	{title}	f
2	2	Pages	pages	t	site	\N	\N	2023-03-09 23:07:39	2023-03-09 23:07:39	\N	77f02908-0342-4917-9d14-38f769d15c39	t	site	\N	t	\N	\N	\N	{title}	f
3	3	Redirect Page	redirectPage	t	site	\N	\N	2023-03-09 23:07:39	2023-03-09 23:07:39	\N	7bd60210-4767-46b3-b735-61a1499b90b7	t	site	\N	t	\N	\N	\N	{title}	f
\.


--
-- Data for Name: fieldlayouts; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.fieldlayouts (id, type, "dateCreated", "dateUpdated", "dateDeleted", uid, config) FROM stdin;
1	craft\\elements\\Entry	2023-03-09 23:07:39	2026-11-24 16:10:15	\N	2eeacf94-564f-439c-8ffd-75abb8001e88	{"tabs": [{"uid": "0ddca0b3-85d0-4c83-b88e-0884005e9567", "name": "Content", "elements": [{"id": null, "max": null, "min": null, "tip": null, "uid": "22073c2e-9033-47e2-9523-98b40d44cda2", "name": null, "size": null, "step": null, "type": "craft\\\\fieldlayoutelements\\\\entries\\\\EntryTitleField", "class": null, "label": null, "title": null, "width": 100, "warning": null, "disabled": false, "readonly": false, "required": true, "dateAdded": null, "inputType": null, "autocorrect": true, "orientation": null, "placeholder": null, "autocomplete": false, "instructions": null, "userCondition": null, "autocapitalize": true, "labelAttributes": [], "elementCondition": null, "containerAttributes": [], "inputContainerAttributes": []}, {"tip": null, "uid": "411d7d0b-d424-40b5-b031-7949638d70ee", "type": "craft\\\\fieldlayoutelements\\\\CustomField", "label": null, "width": 100, "handle": null, "warning": null, "fieldUid": "05b71c40-b1ec-4b33-ac48-b9b0c7fc81b6", "required": false, "dateAdded": null, "oldFieldUid": null, "instructions": null, "editCondition": null, "userCondition": null, "elementCondition": null, "elementEditCondition": null}, {"tip": null, "uid": "4a8022c6-09ae-4ebe-ba0f-a49f9f716b82", "type": "craft\\\\fieldlayoutelements\\\\CustomField", "label": null, "width": 100, "handle": null, "warning": null, "fieldUid": "a46e7379-7773-4ce4-9c59-434567870f0c", "required": false, "dateAdded": null, "oldFieldUid": null, "instructions": null, "editCondition": null, "userCondition": null, "elementCondition": null, "elementEditCondition": null}, {"tip": null, "uid": "1da205b0-a3ca-4d53-b3e1-cf887c9ca02d", "type": "craft\\\\fieldlayoutelements\\\\CustomField", "label": null, "width": 100, "handle": null, "warning": null, "fieldUid": "0481b024-bc6f-4104-bc1c-802615313aaa", "required": false, "dateAdded": null, "oldFieldUid": null, "instructions": null, "editCondition": null, "userCondition": null, "elementCondition": null, "elementEditCondition": null}], "userCondition": null, "elementCondition": null}], "cardView": [], "thumbFieldKey": null, "generatedFields": [], "cardThumbAlignment": "end"}
2	craft\\elements\\Entry	2023-03-09 23:07:39	2026-11-24 16:10:15	\N	a39e2a68-759a-4847-adc8-a06f5ff1a228	{"tabs": [{"uid": "b0b13c08-cef3-4376-a3b6-350d26eaeda0", "name": "Content", "elements": [{"id": null, "max": null, "min": null, "tip": null, "uid": "b64d63bd-bd92-4eda-8758-449d6d04e924", "name": null, "size": null, "step": null, "type": "craft\\\\fieldlayoutelements\\\\entries\\\\EntryTitleField", "class": null, "label": null, "title": null, "width": 100, "warning": null, "disabled": false, "readonly": false, "required": true, "dateAdded": null, "inputType": null, "autocorrect": true, "orientation": null, "placeholder": null, "autocomplete": false, "instructions": null, "userCondition": null, "autocapitalize": true, "labelAttributes": [], "elementCondition": null, "containerAttributes": [], "inputContainerAttributes": []}, {"tip": null, "uid": "3f4f53e8-f9e8-452d-99a8-b59f284b5a4f", "type": "craft\\\\fieldlayoutelements\\\\CustomField", "label": null, "width": 100, "handle": null, "warning": null, "fieldUid": "f8a590d0-db30-4e06-9d6d-6cfd7613147e", "required": false, "dateAdded": null, "oldFieldUid": null, "instructions": null, "editCondition": null, "userCondition": null, "elementCondition": null, "elementEditCondition": null}, {"tip": null, "uid": "39527dd3-a4c8-4a6b-8d47-f7dca9bf60bf", "type": "craft\\\\fieldlayoutelements\\\\CustomField", "label": null, "width": 100, "handle": null, "warning": null, "fieldUid": "a46e7379-7773-4ce4-9c59-434567870f0c", "required": false, "dateAdded": null, "oldFieldUid": null, "instructions": null, "editCondition": null, "userCondition": null, "elementCondition": null, "elementEditCondition": null}, {"tip": null, "uid": "b981ae40-86a2-425b-9d08-af332af298a6", "type": "craft\\\\fieldlayoutelements\\\\CustomField", "label": null, "width": 100, "handle": null, "warning": null, "fieldUid": "0481b024-bc6f-4104-bc1c-802615313aaa", "required": false, "dateAdded": null, "oldFieldUid": null, "instructions": null, "editCondition": null, "userCondition": null, "elementCondition": null, "elementEditCondition": null}], "userCondition": null, "elementCondition": null}], "cardView": [], "thumbFieldKey": null, "generatedFields": [], "cardThumbAlignment": "end"}
3	craft\\elements\\Entry	2023-03-09 23:07:39	2026-11-24 16:10:15	\N	388e267d-df2c-4d1d-9042-d08f51a7af5e	{"tabs": [{"uid": "9f955a16-12eb-48c5-88e3-c55eeb797db1", "name": "Content", "elements": [{"id": null, "max": null, "min": null, "tip": null, "uid": "c263d49d-b50a-4d39-a67a-1c11db71e9be", "name": null, "size": null, "step": null, "type": "craft\\\\fieldlayoutelements\\\\entries\\\\EntryTitleField", "class": null, "label": null, "title": null, "width": 100, "warning": null, "disabled": false, "readonly": false, "required": true, "dateAdded": null, "inputType": null, "autocorrect": true, "orientation": null, "placeholder": null, "autocomplete": false, "instructions": null, "userCondition": null, "autocapitalize": true, "labelAttributes": [], "elementCondition": null, "containerAttributes": [], "inputContainerAttributes": []}, {"tip": null, "uid": "8e551437-c9f3-4785-bb68-8a10433c9c94", "type": "craft\\\\fieldlayoutelements\\\\CustomField", "label": null, "width": 100, "handle": null, "warning": null, "fieldUid": "f8a590d0-db30-4e06-9d6d-6cfd7613147e", "required": false, "dateAdded": null, "oldFieldUid": null, "instructions": null, "editCondition": null, "userCondition": null, "elementCondition": null, "elementEditCondition": null}, {"tip": null, "uid": "5d005e9b-49f8-4994-8657-fd61cae4e45d", "type": "craft\\\\fieldlayoutelements\\\\CustomField", "label": null, "width": 100, "handle": null, "warning": null, "fieldUid": "222de7cf-741d-4d1f-b274-acc85a3c454c", "required": false, "dateAdded": null, "oldFieldUid": null, "instructions": null, "editCondition": null, "userCondition": null, "elementCondition": null, "elementEditCondition": null}], "userCondition": null, "elementCondition": null}], "cardView": [], "thumbFieldKey": null, "generatedFields": [], "cardThumbAlignment": "end"}
4	craft\\elements\\GlobalSet	2023-03-09 23:07:39	2026-11-24 16:10:15	\N	7099b840-67a1-4f7e-a8d0-b6b51fff72ea	{"tabs": [{"uid": "d79ac21a-bf71-4b76-8711-bb4825faef24", "name": "Metadata", "elements": [{"tip": null, "uid": "1f56c450-493e-4a05-b8b0-9a1fd4ed62e6", "type": "craft\\\\fieldlayoutelements\\\\CustomField", "label": null, "width": 100, "handle": null, "warning": null, "fieldUid": "4994da56-0831-400d-b1d1-ade611fd5da1", "required": false, "dateAdded": null, "oldFieldUid": null, "instructions": null, "editCondition": null, "userCondition": null, "elementCondition": null, "elementEditCondition": null}, {"tip": null, "uid": "b80c2f9e-9481-4002-ba08-e9f5f6a0d1b9", "type": "craft\\\\fieldlayoutelements\\\\CustomField", "label": null, "width": 100, "handle": null, "warning": null, "fieldUid": "c6d1924e-d9ec-4547-bb6d-bddb9b46b774", "required": false, "dateAdded": null, "oldFieldUid": null, "instructions": null, "editCondition": null, "userCondition": null, "elementCondition": null, "elementEditCondition": null}], "userCondition": null, "elementCondition": null}], "cardView": [], "thumbFieldKey": null, "generatedFields": [], "cardThumbAlignment": "end"}
5	benf\\neo\\elements\\Block	2023-03-09 23:14:08	2026-11-24 16:10:15	\N	a93487b5-2ef3-45c3-aedc-ded481b860a9	{"tabs": [{"uid": "86e5c25c-9fa9-41f6-83d7-60cedf48abab", "name": "Tab 1", "elements": [{"tip": null, "uid": "ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7", "type": "craft\\\\fieldlayoutelements\\\\CustomField", "label": null, "width": 100, "handle": null, "warning": null, "fieldUid": "c430001c-4bfc-4154-9e13-f5ada3b4a22d", "required": false, "dateAdded": null, "oldFieldUid": null, "instructions": null, "editCondition": null, "userCondition": null, "elementCondition": null, "elementEditCondition": null}], "userCondition": null, "elementCondition": null}], "cardView": [], "thumbFieldKey": null, "generatedFields": [], "cardThumbAlignment": "end"}
6	craft\\elements\\Category	2023-03-09 23:28:07	2026-11-24 16:10:15	\N	c34d61ac-0959-428c-8d69-0e5618cf23e2	{"tabs": [{"uid": "6a64df82-84c5-4ad0-bcac-55dc3b946283", "name": "Content", "elements": [{"id": null, "max": null, "min": null, "tip": null, "uid": "af7b4e58-a0e6-4506-84de-c233dc1c2de8", "name": null, "size": null, "step": null, "type": "craft\\\\fieldlayoutelements\\\\TitleField", "class": null, "label": null, "title": null, "width": 100, "warning": null, "disabled": false, "readonly": false, "dateAdded": null, "inputType": null, "requirable": false, "autocorrect": true, "orientation": null, "placeholder": null, "autocomplete": false, "instructions": null, "userCondition": null, "autocapitalize": true, "labelAttributes": [], "elementCondition": null, "containerAttributes": [], "inputContainerAttributes": []}], "userCondition": null, "elementCondition": null}], "cardView": [], "thumbFieldKey": null, "generatedFields": [], "cardThumbAlignment": "end"}
\.


--
-- Data for Name: fields; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.fields (id, name, handle, context, "columnSuffix", instructions, searchable, "translationMethod", "translationKeyFormat", type, settings, "dateCreated", "dateUpdated", uid, "dateDeleted", tip, warning) FROM stdin;
2	Description	description	global	gnysmpyf	\N	f	site	\N	craft\\fields\\PlainText	{"byteLimit":null,"charLimit":null,"code":false,"columnType":null,"initialRows":4,"multiline":false,"placeholder":null,"uiMode":"normal"}	2023-03-09 23:07:39	2023-03-09 23:07:39	05b71c40-b1ec-4b33-ac48-b9b0c7fc81b6	\N	\N	\N
3	Hide Title	hideTitle	global	uwgsrdeu	\N	f	none	\N	craft\\fields\\Lightswitch	{"default":false,"offLabel":"show","onLabel":"hide"}	2023-03-09 23:07:39	2023-03-09 23:07:39	f8a590d0-db30-4e06-9d6d-6cfd7613147e	\N	\N	\N
5	Description	siteDescription	global	agyxnjfo	\N	f	site	\N	craft\\fields\\PlainText	{"byteLimit":null,"charLimit":null,"code":false,"columnType":null,"initialRows":4,"multiline":false,"placeholder":null,"uiMode":"normal"}	2023-03-09 23:07:39	2023-03-09 23:07:39	c6d1924e-d9ec-4547-bb6d-bddb9b46b774	\N	\N	\N
6	Title	siteTitle	global	afenfvjx	\N	f	site	\N	craft\\fields\\PlainText	{"byteLimit":null,"charLimit":null,"code":false,"columnType":null,"initialRows":4,"multiline":false,"placeholder":null,"uiMode":"normal"}	2023-03-09 23:07:39	2023-03-09 23:07:39	4994da56-0831-400d-b1d1-ade611fd5da1	\N	\N	\N
8	Page Type	pageType	global	lmrzoxas	Defines the type of page: `Standard` for content pages, `Dynamic` for fully API-driven, `Single` for pages defined as the entry type single, `External` for external pages.	t	none	\N	craft\\fields\\RadioButtons	{"options":[{"label":"Standard","value":"standard","default":"1"},{"label":"Dynamic","value":"dynamic","default":""},{"label":"Single ","value":"single","default":""},{"label":"External","value":"external","default":""}]}	2023-03-09 23:35:12	2023-03-09 23:35:12	0481b024-bc6f-4104-bc1c-802615313aaa	\N	\N	\N
1	Content Blocks	contentBlocks	global	\N	\N	f	site	\N	benf\\neo\\Field	{"maxBlocks":null,"maxLevels":null,"maxTopBlocks":null,"minBlocks":null,"minLevels":null,"minTopBlocks":null,"propagationKeyFormat":null,"propagationMethod":"all"}	2023-03-09 23:07:38	2023-03-20 23:08:45	a46e7379-7773-4ce4-9c59-434567870f0c	\N	\N	\N
7	Text	text	global	shxbyxan	\N	t	site	\N	craft\\ckeditor\\Field	{"availableTransforms":"","availableVolumes":"","columnType":"text","css":null,"cssFile":null,"defaultTransform":"","enableSourceEditingForNonAdmins":false,"fullGraphqlData":false,"headingLevels":[1,2,3,4,5,6],"js":null,"jsFile":null,"options":{"code":{"indentSequence":"  "},"htmlSupport":{"allow":[{"attributes":true,"classes":true,"styles":true}]}},"purifierConfig":null,"purifyHtml":true,"showUnpermittedFiles":false,"showUnpermittedVolumes":false,"toolbar":["sourceEditing","|","heading","|","blockQuote","codeBlock","bold","italic","strikethrough","bulletedList","numberedList","insertImage","link"]}	2023-03-09 23:12:08	2026-11-24 16:10:20	c430001c-4bfc-4154-9e13-f5ada3b4a22d	\N	\N	\N
4	Link To	linkTo	global	\N	\N	f	site	\N	craft\\fields\\Link	{"fullGraphqlData":true,"maxLength":255,"showLabelField":false,"types":["entry","url"]}	2023-03-09 23:07:39	2026-11-24 16:12:21	222de7cf-741d-4d1f-b274-acc85a3c454c	\N	\N	\N
\.


--
-- Data for Name: globalsets; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.globalsets (id, name, handle, "fieldLayoutId", "sortOrder", "dateCreated", "dateUpdated", uid) FROM stdin;
5	Site information	siteInfo	4	1	2023-03-09 23:07:39	2023-03-09 23:07:39	aee57b4f-2623-44fc-af2b-c670f6e1babe
\.


--
-- Data for Name: gqlschemas; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.gqlschemas (id, name, scope, "isPublic", "dateCreated", "dateUpdated", uid) FROM stdin;
1	Public Schema	["sites.547128fa-4529-4483-9968-66425996b69f:read", "sites.2c2e1c6a-eb4d-44f1-9a43-8d79b326f354:read", "globalsets.aee57b4f-2623-44fc-af2b-c670f6e1babe:read", "usergroups.everyone:read", "categorygroups.90aa9610-a9c9-4531-95f8-d0068046ae25:read", "directive:parserefs", "directive:transform", "sections.8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d:read", "sections.075467b0-0dee-453c-9df0-0de6d2443cf8:read"]	t	2023-03-09 23:20:47	2026-11-24 16:10:17	cec04a25-43ba-4f4c-81bd-b71f48731b5a
\.


--
-- Data for Name: gqltokens; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.gqltokens (id, name, "accessToken", enabled, "expiryDate", "lastUsed", "schemaId", "dateCreated", "dateUpdated", uid) FROM stdin;
1	Public Token	__PUBLIC__	t	\N	2023-03-23 16:48:52	\N	2023-03-09 23:25:09	2023-03-23 16:48:52	47e6717a-1b22-4f9a-ab16-baccb9b6ab4b
\.


--
-- Data for Name: imagetransformindex; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.imagetransformindex (id, "assetId", filename, format, "transformString", "fileExists", "inProgress", error, "dateIndexed", "dateCreated", "dateUpdated", uid, transformer) FROM stdin;
\.


--
-- Data for Name: imagetransforms; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.imagetransforms (id, name, handle, mode, "position", width, height, format, quality, interlace, "parameterChangeTime", "dateCreated", "dateUpdated", uid, fill, upscale) FROM stdin;
\.


--
-- Data for Name: info; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.info (id, version, "schemaVersion", maintenance, "configVersion", "fieldVersion", "dateCreated", "dateUpdated", uid) FROM stdin;
1	5.12.2	5.12.0.2	f	zjmkxyutfpgr	3@yfxmboeqoy	2023-03-08 19:30:16	2026-11-24 16:12:21	daaf6ccf-aa16-446d-a36e-764059154743
\.


--
-- Data for Name: migrations; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.migrations (id, track, name, "applyTime", "dateCreated", "dateUpdated", uid) FROM stdin;
1	craft	Install	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	179477ac-2d79-453a-b529-9714376f730f
2	craft	m150403_183908_migrations_table_changes	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	6ab5c8d9-b330-472b-8100-db3594362010
3	craft	m150403_184247_plugins_table_changes	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	0ebfab16-8c68-44cc-bd1d-3d2c57da02f5
4	craft	m150403_184533_field_version	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	05a96113-ed50-4108-9978-92020ef6de49
5	craft	m150403_184729_type_columns	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	939c33a6-5e99-4ae3-a6a6-a6bf444d9076
6	craft	m150403_185142_volumes	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	9fbe1cb1-6119-4f07-81f5-e3828fb7ed12
7	craft	m150428_231346_userpreferences	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	e83ed363-fdcf-47ad-978c-9ed060d05ab2
8	craft	m150519_150900_fieldversion_conversion	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	4d4e4355-60fc-454b-8985-193d304bf087
9	craft	m150617_213829_update_email_settings	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	e64deef8-2d58-454b-ae49-b6d2b13c662e
10	craft	m150721_124739_templatecachequeries	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	56d96891-0092-4473-abd4-1471047689ed
11	craft	m150724_140822_adjust_quality_settings	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	a9285ee1-1010-423b-af4d-bc4ad28944c9
12	craft	m150815_133521_last_login_attempt_ip	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	d1b0cd4c-e2b7-4f49-8435-810ac14a8489
13	craft	m151002_095935_volume_cache_settings	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	e3effd80-f51e-4e53-98f9-6bae3fb00381
14	craft	m151005_142750_volume_s3_storage_settings	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	a7386670-4143-4a33-aa08-ddee38717b1b
15	craft	m151016_133600_delete_asset_thumbnails	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	a52b2dae-dda3-48ea-9c76-e1e1d3fea787
16	craft	m151209_000000_move_logo	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	a86d3396-50a0-4d80-98d1-0de5f6f4a5c0
17	craft	m151211_000000_rename_fileId_to_assetId	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	283df934-2b86-4d13-81be-39a1659a8906
18	craft	m151215_000000_rename_asset_permissions	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	08c9573e-76e2-41f5-b30a-a34d9fc00421
19	craft	m160707_000001_rename_richtext_assetsource_setting	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	f8c630d1-73be-4f3f-b19f-5d0ec1bd5886
20	craft	m160708_185142_volume_hasUrls_setting	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	8eae84c4-f527-4eb5-8bc1-047d24f6e99a
21	craft	m160714_000000_increase_max_asset_filesize	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	a6eca523-535f-4b8e-bdc8-2e6c83482953
22	craft	m160727_194637_column_cleanup	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	5bb7af4c-6957-4e07-a2df-42584df56c15
23	craft	m160804_110002_userphotos_to_assets	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	f5c3a7c7-6ea3-4527-b656-0792968202e4
24	craft	m160807_144858_sites	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	bceb761b-a21d-42dc-85a7-e1a47e13f419
25	craft	m160829_000000_pending_user_content_cleanup	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	d512aa8e-a8df-448f-be48-b650a46f744e
26	craft	m160830_000000_asset_index_uri_increase	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	a7080ccc-1320-44b7-b0b3-2a73973011bc
27	craft	m160912_230520_require_entry_type_id	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	348d6091-611a-410b-95f5-08d6fe84e003
28	craft	m160913_134730_require_matrix_block_type_id	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	2bc5bbd5-a710-4949-900f-221386a41ae5
29	craft	m160920_174553_matrixblocks_owner_site_id_nullable	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	2c146095-4b99-4b31-b63f-8c1b38578018
30	craft	m160920_231045_usergroup_handle_title_unique	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	eb700deb-3c96-4f7e-8b4a-84e126e9e81d
31	craft	m160925_113941_route_uri_parts	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	13503c4f-cd4f-4ac6-8007-fd64028690a6
32	craft	m161006_205918_schemaVersion_not_null	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	dd3cd5ac-af33-46aa-aef5-7faee45893af
33	craft	m161007_130653_update_email_settings	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	76ffd91e-4886-48a5-9bf3-3e7c41bee805
34	craft	m161013_175052_newParentId	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	d67b76e8-3b3d-4954-95fd-2fc5088e9ea6
35	craft	m161021_102916_fix_recent_entries_widgets	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	670f6322-ed01-44d2-b134-17487416ece1
36	craft	m161021_182140_rename_get_help_widget	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	bf372c7c-ad6d-480f-91a5-6dfb5de362d6
37	craft	m161025_000000_fix_char_columns	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	9ad5d4ea-1813-4d32-8f59-2c15b2ddd372
38	craft	m161029_124145_email_message_languages	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	f946d35d-48e9-4d08-9feb-a7f7cf9b5e38
39	craft	m161108_000000_new_version_format	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	bbd2e498-c419-48a6-ab08-908937c8c5fb
40	craft	m161109_000000_index_shuffle	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	67e42bd8-931b-46af-a9e8-f9776adc7ea8
41	craft	m161122_185500_no_craft_app	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	3bb13b58-e320-4cfa-8539-69e82e2deff9
42	craft	m161125_150752_clear_urlmanager_cache	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	9f47c9a7-ab11-4a1a-8e78-fbd76c220e39
43	craft	m161220_000000_volumes_hasurl_notnull	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	e6cb6b35-8d94-4e1b-a8eb-3cf419cdc41b
44	craft	m170114_161144_udates_permission	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	7fd5a637-800f-4fe4-a7ce-404b8ee0a8c7
45	craft	m170120_000000_schema_cleanup	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	7215edef-140e-4cbf-974e-abcff3af0777
46	craft	m170126_000000_assets_focal_point	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	0c8bfb35-8506-48f4-a733-8f981e2f9df7
47	craft	m170206_142126_system_name	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	3b63a5f5-092b-4908-8092-d6b9d30524e6
48	craft	m170217_044740_category_branch_limits	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	28c511b8-c380-480a-8a37-833eecf911ef
49	craft	m170217_120224_asset_indexing_columns	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	23ab18dc-0c5f-4fb4-b781-a53e03805833
50	craft	m170223_224012_plain_text_settings	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	78111931-27d8-47a9-a6e9-48c755bd3a86
51	craft	m170227_120814_focal_point_percentage	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	72c1c3b7-9e56-49f4-bf5c-1b17cf28275e
52	craft	m170228_171113_system_messages	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	3fceadd4-b6cd-4d4d-81ed-3913a73d17d3
53	craft	m170303_140500_asset_field_source_settings	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	ae98732c-4a2f-49a2-b5c8-961022bca385
54	craft	m170306_150500_asset_temporary_uploads	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	842ea7ac-704b-49ec-87da-0848e52fe077
55	craft	m170523_190652_element_field_layout_ids	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	bdee150c-f50a-4f5a-8427-0a47ef569a40
56	craft	m170621_195237_format_plugin_handles	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	048fcd32-ce20-4880-b676-a61df4e170fb
57	craft	m170630_161027_deprecation_line_nullable	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	a06104ca-03e0-4088-b72e-03197026fea1
283	craft	m240723_214330_drop_bulkop_fk	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	74de166c-ca25-4596-8f52-84fb14e11a97
58	craft	m170630_161028_deprecation_changes	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	8e25a4f9-30d6-4694-b6cc-f0d37ffd5952
59	craft	m170703_181539_plugins_table_tweaks	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	18c5f44d-5057-455f-8012-1a33881b7f68
60	craft	m170704_134916_sites_tables	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	83d3fa10-699c-4ba5-ba96-6737a06f439c
61	craft	m170706_183216_rename_sequences	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	f8d826ce-7b99-4293-90a0-1873bbd83912
62	craft	m170707_094758_delete_compiled_traits	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	3a9f7485-90b7-4513-85e2-22586080060a
63	craft	m170731_190138_drop_asset_packagist	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	feaa2342-ff33-4c0c-8522-048f1591897e
64	craft	m170810_201318_create_queue_table	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	626257c9-6002-4e15-81db-0f6cdc090257
65	craft	m170903_192801_longblob_for_queue_jobs	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	77e5a40f-75c3-40a1-8a22-2202864c1e61
66	craft	m170914_204621_asset_cache_shuffle	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	29926441-0017-4047-87e7-94664ee45004
67	craft	m171011_214115_site_groups	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	51357c15-444b-411e-aae8-899f32781b4b
68	craft	m171012_151440_primary_site	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	4fee4f7c-9276-4a16-b3dd-f6eeb8ff6df1
69	craft	m171013_142500_transform_interlace	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	245b1cf4-4e23-4ce0-8313-672cb16121a7
70	craft	m171016_092553_drop_position_select	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	c6eb5879-9a33-4a61-8597-c0ad252b6883
71	craft	m171016_221244_less_strict_translation_method	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	61a11966-5f1e-4a2a-bbff-2407f461d17f
72	craft	m171107_000000_assign_group_permissions	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	fb287a09-8a62-484a-a983-b942a8ec4360
73	craft	m171117_000001_templatecache_index_tune	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	43ab5862-351a-482b-8b9f-5810e11ded19
74	craft	m171126_105927_disabled_plugins	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	de53b3f7-3738-45e8-a233-e180889e7f36
75	craft	m171130_214407_craftidtokens_table	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	7e28f42c-4adf-4045-9e26-73b9efbdc3b2
76	craft	m171202_004225_update_email_settings	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	42caef16-60b2-4d27-b84b-23328e1b2a8f
77	craft	m171204_000001_templatecache_index_tune_deux	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	09fe75e9-4a9a-43b2-8791-f18c29fa579b
78	craft	m171205_130908_remove_craftidtokens_refreshtoken_column	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	377511d9-7ed9-49b8-b101-e8617f909360
79	craft	m171218_143135_longtext_query_column	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	54b8a0de-4602-4d97-b9bd-df2553d23029
80	craft	m171231_055546_environment_variables_to_aliases	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	bcc76efb-63fc-4f05-b55b-2c1242512ed0
81	craft	m180113_153740_drop_users_archived_column	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	04c64904-b8bc-489e-9a50-ec8078a3d7df
82	craft	m180122_213433_propagate_entries_setting	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	d86a9384-ad94-40e2-9c24-d4d91de64b93
83	craft	m180124_230459_fix_propagate_entries_values	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	fa214018-285d-400a-927f-493d79de5822
84	craft	m180128_235202_set_tag_slugs	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	37cc172d-c00e-431f-8663-b8db3037aa0b
85	craft	m180202_185551_fix_focal_points	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	60308029-0495-40d8-b358-cbe889f7f9c7
86	craft	m180217_172123_tiny_ints	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	3f37a997-c26c-41da-80cd-0feb8c60ad86
87	craft	m180321_233505_small_ints	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	8e7a28f1-91bc-4f20-b32c-b0c3077b4a07
88	craft	m180404_182320_edition_changes	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	070d51c9-e774-43ab-80fa-d2d6ce36a93e
89	craft	m180411_102218_fix_db_routes	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	41f475b3-3e72-410f-967e-dc0e0c984609
90	craft	m180416_205628_resourcepaths_table	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	cbfaccc8-88d7-404b-853e-f06c8df16290
91	craft	m180418_205713_widget_cleanup	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	6af4e026-42ba-435f-9122-9b6872a80f73
92	craft	m180425_203349_searchable_fields	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	42d67ec9-5fae-4ec0-a18f-b90c83dceb36
93	craft	m180516_153000_uids_in_field_settings	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	725c7f39-a529-41f5-af00-54c07d46325f
94	craft	m180517_173000_user_photo_volume_to_uid	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	e07deb20-c243-4f29-b041-1478107ef7f8
95	craft	m180518_173000_permissions_to_uid	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	27f0a40c-eb56-457e-b5e6-b50d7e4e7723
96	craft	m180520_173000_matrix_context_to_uids	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	a9cb17f8-1a1a-4ef9-a216-642bf0f3b3bd
97	craft	m180521_172900_project_config_table	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	0cab7ab4-5cc5-46c5-88b6-a96d1fc03f32
98	craft	m180521_173000_initial_yml_and_snapshot	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	02fef151-3df4-4ea3-bcb5-03017c82c08c
99	craft	m180731_162030_soft_delete_sites	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	9375f209-fe0f-48ba-abd1-0b6c7c6e416b
100	craft	m180810_214427_soft_delete_field_layouts	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	307f57bd-c33f-4acf-adab-db0dbb40ecd1
101	craft	m180810_214439_soft_delete_elements	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	e77bc4fb-d15f-4a1f-bd72-45ac95ade145
102	craft	m180824_193422_case_sensitivity_fixes	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	89691c99-9d60-4c5b-bc47-75c0b7ff70b1
103	craft	m180901_151639_fix_matrixcontent_tables	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	707fb551-3fd9-4edb-9ef5-8adf7ffd3683
104	craft	m180904_112109_permission_changes	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	adc7f05b-f4c3-4652-887d-61d8443a56f5
105	craft	m180910_142030_soft_delete_sitegroups	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	38e8f926-ae0c-4198-b5e2-6f782ab6f96c
106	craft	m181011_160000_soft_delete_asset_support	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	77dd51f7-94f4-46d0-ba10-4650a46771a2
107	craft	m181016_183648_set_default_user_settings	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	58cbbe0c-4ac0-4ccc-a2e7-d851099cca7d
108	craft	m181017_225222_system_config_settings	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	b7111272-b93f-4583-a59e-a8bd949c6cc2
109	craft	m181018_222343_drop_userpermissions_from_config	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	12a014f2-dcf0-4e27-bbbb-80f46bbdda9b
110	craft	m181029_130000_add_transforms_routes_to_config	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	54d60361-15f0-4c32-a877-797e725afeef
111	craft	m181112_203955_sequences_table	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	e3e2b5b2-d5bf-4f3e-873c-bcb1f0870db4
112	craft	m181121_001712_cleanup_field_configs	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	474dfb8a-9862-4be2-bfc4-cc3f09f846d1
113	craft	m181128_193942_fix_project_config	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	30330679-045f-417b-ba20-bf23c5020c4e
114	craft	m181130_143040_fix_schema_version	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	74bb2927-a7ee-4e6b-ac5e-2866e1a33725
115	craft	m181211_143040_fix_entry_type_uids	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	c5d835eb-9a63-4031-8343-19823e9001c5
116	craft	m181217_153000_fix_structure_uids	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	5562478d-0b53-481a-9c39-40b4c4649f97
117	craft	m190104_152725_store_licensed_plugin_editions	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	57be6d4f-49b0-454f-97a6-e3f2071767bc
118	craft	m190108_110000_cleanup_project_config	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	e276f133-11a4-4ea3-81f1-83611b7c7d46
119	craft	m190108_113000_asset_field_setting_change	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	869772d6-7aa0-4c6a-ae81-1cad84ddd51a
120	craft	m190109_172845_fix_colspan	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	365c049a-e0eb-47a1-bf1e-af54487463a0
121	craft	m190110_150000_prune_nonexisting_sites	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	169a3b8e-0a33-4751-8d7c-7e5a0b0b0404
122	craft	m190110_214819_soft_delete_volumes	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	77e503e7-f671-4537-9542-477786cd5ee5
123	craft	m190112_124737_fix_user_settings	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	3ebed8a7-1b50-4d0e-9011-a0e07b1e1459
124	craft	m190112_131225_fix_field_layouts	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	4e35b098-1c89-46b4-a89a-5724de813011
125	craft	m190112_201010_more_soft_deletes	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	b9bb40ad-2d69-49a7-aa8a-45f627d4e1ba
126	craft	m190114_143000_more_asset_field_setting_changes	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	51c0fcb7-f6f9-4bc3-9ac6-fc0a65505a10
127	craft	m190121_120000_rich_text_config_setting	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	75f661d5-f485-4a63-ad36-3c348dafcdd1
128	craft	m190125_191628_fix_email_transport_password	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	50304c79-ebe1-4172-ac10-5b708c0e1096
129	craft	m190128_181422_cleanup_volume_folders	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	cca4f078-f51a-4eb5-854a-ad848034e717
130	craft	m190205_140000_fix_asset_soft_delete_index	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	bdb0693c-9e67-499a-a823-7a73ce83d54d
131	craft	m190218_143000_element_index_settings_uid	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	9d684606-c9a8-456f-be37-40da442ed8e1
132	craft	m190312_152740_element_revisions	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	37a9f345-b713-4d7d-8957-dc5c3487e9d7
133	craft	m190327_235137_propagation_method	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	f3dce97c-31aa-44dc-a322-df848396410f
134	craft	m190401_223843_drop_old_indexes	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	284c84e1-55b7-4f49-9e7c-1e8ed87ce120
135	craft	m190416_014525_drop_unique_global_indexes	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	e00403fe-1938-45f5-9433-ec4521b5eccc
136	craft	m190417_085010_add_image_editor_permissions	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	41714721-43d6-4846-a68f-f8a4fb00f62b
137	craft	m190502_122019_store_default_user_group_uid	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	878b3adf-f914-4cd0-9add-caf952231b98
138	craft	m190504_150349_preview_targets	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	33e9653b-6a7f-4b96-add3-0b381db2df0c
139	craft	m190516_184711_job_progress_label	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	c40d8b4b-d0c3-4ec3-ac33-4cc11c492c7c
140	craft	m190523_190303_optional_revision_creators	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	d80c9b6b-a1cf-4afd-88ff-5e4a07fd63a3
141	craft	m190529_204501_fix_duplicate_uids	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	0f1f34ee-7b4d-4b72-b6f3-da088dc975c5
142	craft	m190605_223807_unsaved_drafts	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	f365d5cc-49e4-4cd0-b25b-bb6ddbc69b7d
143	craft	m190607_230042_entry_revision_error_tables	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	72e45bfe-0700-4995-aeb7-4d317e12918a
144	craft	m190608_033429_drop_elements_uid_idx	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	fde7efb7-87db-4fb2-8a63-420ca7667d2e
145	craft	m190617_164400_add_gqlschemas_table	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	fe1b9668-c67b-40b0-9d2a-cebd84da6df8
146	craft	m190624_234204_matrix_propagation_method	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	cc997e1e-8f7f-4a63-bae4-eb7dab3c0496
147	craft	m190711_153020_drop_snapshots	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	2b04b4a5-9a39-4024-96c5-62319d3234be
148	craft	m190712_195914_no_draft_revisions	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	ca993b34-44aa-4988-afcf-3537d886dd8a
149	craft	m190723_140314_fix_preview_targets_column	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	9fd4f749-e457-4643-9221-21c80fdf371a
150	craft	m190820_003519_flush_compiled_templates	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	fa55977f-9e3f-43c3-9428-754ec59028d4
151	craft	m190823_020339_optional_draft_creators	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	24d4010a-11a2-411b-8b93-425e1203115e
152	craft	m190913_152146_update_preview_targets	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	abc00d74-f686-4cb6-b73a-2fb84b898689
153	craft	m191107_122000_add_gql_project_config_support	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	c63e0bde-35f0-4de1-8d16-a4a1e3aec2be
154	craft	m191204_085100_pack_savable_component_settings	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	37082525-f603-4445-845b-dfa1c83f6821
155	craft	m191206_001148_change_tracking	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	1250b54f-df7b-4727-9d57-76d1b3a219e3
156	craft	m191216_191635_asset_upload_tracking	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	0467700b-64e5-42c6-a12b-7a98970beddb
157	craft	m191222_002848_peer_asset_permissions	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	a6aed7ee-9ae8-4735-aefb-83e54cb20bbe
158	craft	m200127_172522_queue_channels	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	a26574ea-775e-45f2-a59c-996183153857
159	craft	m200211_175048_truncate_element_query_cache	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	96e4b6d5-ef76-4d3e-b249-8df16dfca8e3
160	craft	m200213_172522_new_elements_index	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	84d2c3a3-dfb7-48cd-a574-f8525d784659
161	craft	m200228_195211_long_deprecation_messages	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	a20c7d94-52fb-45a3-bde2-5682ad4548b7
162	craft	m200306_054652_disabled_sites	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	2ea682b3-8824-4dcc-b1ce-00a18499a831
163	craft	m200522_191453_clear_template_caches	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	396f37cc-ca25-4885-9ba2-9979d6ae173e
164	craft	m200606_231117_migration_tracks	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	ad8a8465-0b3b-4496-aaaa-bf09affc54c8
165	craft	m200619_215137_title_translation_method	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	498235c8-3788-464b-bcd2-b089b2c2858e
166	craft	m200620_005028_user_group_descriptions	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	f58ba801-38f1-4675-b09d-4ecf0c334859
167	craft	m200620_230205_field_layout_changes	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	3cbea329-b1c6-4033-8cf3-60875636e4a1
168	craft	m200625_131100_move_entrytypes_to_top_project_config	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	f1b74539-a8ef-4911-826d-26c0ee0423b3
169	craft	m200629_112700_remove_project_config_legacy_files	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	45f12ddc-d4a1-4ef8-a770-58107de0b5e3
170	craft	m200630_183000_drop_configmap	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	f7a70020-7035-49ae-8daf-e1d05b0f3017
171	craft	m200715_113400_transform_index_error_flag	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	a2be36b0-af9b-4d70-9166-49b97c857095
172	craft	m200716_110900_replace_file_asset_permissions	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	25be506c-1493-4a77-805c-a5245bf8d01b
173	craft	m200716_153800_public_token_settings_in_project_config	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	44f17664-46cb-46f1-858e-1e1a225f7284
174	craft	m200720_175543_drop_unique_constraints	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	86b41eec-f0aa-42ec-986e-88c7adbb7ed0
175	craft	m200825_051217_project_config_version	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	5fb71e59-90ec-4203-a7d7-ad20512ae5a0
176	craft	m201116_190500_asset_title_translation_method	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	e77b40b3-6831-45ed-b349-faad77230d19
177	craft	m201124_003555_plugin_trials	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	95f1d9f7-3be7-4224-a8bd-ce9ffe5cd400
178	craft	m210209_135503_soft_delete_field_groups	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	dd83d923-289d-435c-bf9b-af1be6141bfc
179	craft	m210212_223539_delete_invalid_drafts	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	bbd690a1-1d76-4400-b7a8-6cefa04f1cef
180	craft	m210214_202731_track_saved_drafts	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	9bbeb015-ef22-470e-9309-b3861d6666a1
181	craft	m210223_150900_add_new_element_gql_schema_components	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	eb58af0e-193f-4e51-b941-c498e6453ee9
182	craft	m210302_212318_canonical_elements	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	95e91c30-939d-426c-9fb6-10b1018f2a5a
183	craft	m210326_132000_invalidate_projectconfig_cache	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	6800489d-f8d5-4ca3-a997-516493bdce19
184	craft	m210329_214847_field_column_suffixes	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	29455dc6-6cf3-4354-9c56-c5323f148868
185	craft	m210331_220322_null_author	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	2b8450dc-8778-424a-a8f0-beeb155bf436
186	craft	m210405_231315_provisional_drafts	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	00055ee3-6a81-4992-bb11-020a2008f132
187	craft	m210602_111300_project_config_names_in_config	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	9c135f71-98ec-4856-88d8-bf33e099f68c
188	craft	m210611_233510_default_placement_settings	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	8b911d5d-914a-4123-aef9-269730b0ad4c
189	craft	m210613_145522_sortable_global_sets	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	712f26cd-00fd-4b2e-a9f9-f39e34f01c0e
190	craft	m210613_184103_announcements	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	e097d937-b467-4f92-9a83-e1231ad88ad4
191	craft	m210829_000000_element_index_tweak	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	5aa7e468-898b-44e5-866e-da26df3dab22
192	craft	m220209_095604_add_indexes	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	37ed51aa-b428-4500-bfb3-79594289d0c9
193	craft	m220214_000000_truncate_sessions	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-08 19:30:17	7b4d0ceb-7e8b-4399-9c98-dcff7f8e72c2
194	craft	m210121_145800_asset_indexing_changes	2023-03-09 23:07:37	2023-03-09 23:07:37	2023-03-09 23:07:37	2fcfc949-52d9-4aec-9e43-02d4916c753f
195	craft	m210624_222934_drop_deprecated_tables	2023-03-09 23:07:37	2023-03-09 23:07:37	2023-03-09 23:07:37	a2bc5790-2b36-4c1b-b251-af5cd69dbbfe
196	craft	m210724_180756_rename_source_cols	2023-03-09 23:07:37	2023-03-09 23:07:37	2023-03-09 23:07:37	884851ce-474e-4f10-9475-aea4f004af0a
197	craft	m210809_124211_remove_superfluous_uids	2023-03-09 23:07:37	2023-03-09 23:07:37	2023-03-09 23:07:37	1c2c3647-2f41-4fb9-877a-5a32aed2c875
198	craft	m210817_014201_universal_users	2023-03-09 23:07:37	2023-03-09 23:07:37	2023-03-09 23:07:37	6ff2f4a5-4c42-4f7d-be9f-d71f1965903c
199	craft	m210904_132612_store_element_source_settings_in_project_config	2023-03-09 23:07:37	2023-03-09 23:07:37	2023-03-09 23:07:37	3c7bd7b5-a66b-4736-87e4-a04e7f7673b6
200	craft	m211115_135500_image_transformers	2023-03-09 23:07:37	2023-03-09 23:07:37	2023-03-09 23:07:37	314c8f14-f662-4794-854c-78a65c65ef45
201	craft	m211201_131000_filesystems	2023-03-09 23:07:37	2023-03-09 23:07:37	2023-03-09 23:07:37	7e97dbe6-64ab-42fc-a571-e8ec196ce896
202	craft	m220103_043103_tab_conditions	2023-03-09 23:07:37	2023-03-09 23:07:37	2023-03-09 23:07:37	0e0a2203-f5bc-445d-8927-dfe9c9878741
203	craft	m220104_003433_asset_alt_text	2023-03-09 23:07:37	2023-03-09 23:07:37	2023-03-09 23:07:37	4e43a2a7-36a0-4ef2-830e-c2706b98f920
204	craft	m220123_213619_update_permissions	2023-03-09 23:07:37	2023-03-09 23:07:37	2023-03-09 23:07:37	8b33e2f6-3ebc-4c08-9ed0-d9b456363431
205	craft	m220126_003432_addresses	2023-03-09 23:07:37	2023-03-09 23:07:37	2023-03-09 23:07:37	187c05c4-c6ae-47a9-b82d-f23c8165c203
206	craft	m220213_015220_matrixblocks_owners_table	2023-03-09 23:07:37	2023-03-09 23:07:37	2023-03-09 23:07:37	b2105346-b618-468c-985f-b9a40cf7aa17
207	craft	m220222_122159_full_names	2023-03-09 23:07:37	2023-03-09 23:07:37	2023-03-09 23:07:37	1367014d-a49f-4a84-86d0-5a0d7a9513f3
208	craft	m220223_180559_nullable_address_owner	2023-03-09 23:07:37	2023-03-09 23:07:37	2023-03-09 23:07:37	2048f7ea-b758-44d8-baa2-89a5f0ace974
209	craft	m220225_165000_transform_filesystems	2023-03-09 23:07:37	2023-03-09 23:07:37	2023-03-09 23:07:37	5b38bccd-5b09-454a-998a-5f4e74a67a1b
210	craft	m220309_152006_rename_field_layout_elements	2023-03-09 23:07:37	2023-03-09 23:07:37	2023-03-09 23:07:37	86976580-edbd-4dff-b00e-4d59a071d228
211	craft	m220314_211928_field_layout_element_uids	2023-03-09 23:07:37	2023-03-09 23:07:37	2023-03-09 23:07:37	ef2e9a38-9312-47ed-b9af-38567180011e
212	craft	m220316_123800_transform_fs_subpath	2023-03-09 23:07:37	2023-03-09 23:07:37	2023-03-09 23:07:37	2db6c244-d972-4181-bbe9-21d08586ce86
213	craft	m220317_174250_release_all_jobs	2023-03-09 23:07:37	2023-03-09 23:07:37	2023-03-09 23:07:37	351ed2f6-6250-4717-a80c-95ffa6394bf0
214	craft	m220330_150000_add_site_gql_schema_components	2023-03-09 23:07:37	2023-03-09 23:07:37	2023-03-09 23:07:37	8be6d2b9-7e96-48a4-989d-efb7a06edd78
215	craft	m220413_024536_site_enabled_string	2023-03-09 23:07:37	2023-03-09 23:07:37	2023-03-09 23:07:37	520c51ba-b9bd-4c5b-a1da-f0a762ad0ba1
216	plugin:google-cloud	Install	2023-03-09 23:07:38	2023-03-09 23:07:38	2023-03-09 23:07:38	5c66d0c6-f84f-473e-81aa-0cd7f4774df1
217	plugin:google-cloud	m220119_204627_update_fs_configs	2023-03-09 23:07:38	2023-03-09 23:07:38	2023-03-09 23:07:38	5b5ce1d3-501b-4c69-81a8-0d1d60aeef3e
218	plugin:neo	Install	2023-03-09 23:07:38	2023-03-09 23:07:38	2023-03-09 23:07:38	50a04d07-bd27-4008-9e5b-ad25447f3eee
219	plugin:neo	m220409_142203_neoblocks_owners_table	2023-03-09 23:07:38	2023-03-09 23:07:38	2023-03-09 23:07:38	fae6265f-b43c-4fe2-92d6-2e8f7cfd6edc
220	plugin:neo	m220411_111523_remove_ownersiteid_and_uid_neoblocks_columns	2023-03-09 23:07:38	2023-03-09 23:07:38	2023-03-09 23:07:38	543701d3-7bcd-4f9c-b4f1-17e3e67a949f
221	plugin:neo	m220412_135950_neoblockstructures_rename_ownersiteid_to_siteid	2023-03-09 23:07:38	2023-03-09 23:07:38	2023-03-09 23:07:38	ba66b23d-e9bb-4290-a845-b3c62919edf6
222	plugin:neo	m220421_105948_resave_shared_field_layouts	2023-03-09 23:07:38	2023-03-09 23:07:38	2023-03-09 23:07:38	8fcb583d-72c5-44b9-82f7-221a2410fba5
223	plugin:neo	m220428_060316_add_group_dropdown_setting	2023-03-09 23:07:38	2023-03-09 23:07:38	2023-03-09 23:07:38	d6e3f2db-5de6-450e-a5f5-42a91257a221
224	plugin:neo	m220511_054742_delete_converted_field_block_types_and_groups	2023-03-09 23:07:38	2023-03-09 23:07:38	2023-03-09 23:07:38	c8c9b08a-a249-4f35-806a-ada4362023ce
225	plugin:neo	m220516_124013_add_blocktype_description	2023-03-09 23:07:38	2023-03-09 23:07:38	2023-03-09 23:07:38	c3fc7a3e-07e2-4d82-9d6f-68091e03b651
226	plugin:neo	m220723_153601_add_conditions_column_to_block_types	2023-03-09 23:07:38	2023-03-09 23:07:38	2023-03-09 23:07:38	d9471d38-abf3-475a-b7f8-8b179af89914
227	plugin:neo	m220731_130608_add_min_child_blocks_column_to_block_types	2023-03-09 23:07:38	2023-03-09 23:07:38	2023-03-09 23:07:38	c30836ff-95a9-4603-bad1-933bc2ffc7fa
228	plugin:neo	m220805_072702_add_min_blocks_column_to_block_types	2023-03-09 23:07:38	2023-03-09 23:07:38	2023-03-09 23:07:38	e3ae2b71-8586-4e25-88fa-a72faaab62fc
229	plugin:neo	m220805_112335_add_min_sibling_blocks_column_to_block_types	2023-03-09 23:07:38	2023-03-09 23:07:38	2023-03-09 23:07:38	7cd094e5-dae7-431a-9948-ea2ac428a0a6
230	plugin:neo	m220812_115137_add_enabled_column_to_block_types	2023-03-09 23:07:38	2023-03-09 23:07:38	2023-03-09 23:07:38	c5566095-a9c7-49ff-8151-27a8e253a547
231	plugin:neo	m221006_052456_add_group_child_block_types_column_to_block_types	2023-03-09 23:07:38	2023-03-09 23:07:38	2023-03-09 23:07:38	530fbe01-0e46-477f-9db3-8c952061f0d4
232	plugin:neo	m221110_132322_add_ignore_permissions_to_block_types	2023-03-09 23:07:38	2023-03-09 23:07:38	2023-03-09 23:07:38	7cbf5df7-d040-44ab-afec-fcc36d21f0b4
233	plugin:neo	m221231_110307_add_block_type_icon_property	2023-03-09 23:07:38	2023-03-09 23:07:38	2023-03-09 23:07:38	7f395525-cb8d-421b-9563-0a4cc70037d8
234	plugin:neo	m230202_000653_convert_project_config_icon_data	2023-03-09 23:07:38	2023-03-09 23:07:38	2023-03-09 23:07:38	09b647e5-aab2-42bb-abed-3ee556decfa7
241	craft	m221027_160703_add_image_transform_fill	2023-03-23 17:01:38	2023-03-23 17:01:38	2023-03-23 17:01:38	4de6233c-c6cc-4fcf-9cd9-751a0521a2d9
242	craft	m221028_130548_add_canonical_id_index	2023-03-23 17:01:38	2023-03-23 17:01:38	2023-03-23 17:01:38	43866d50-8259-4ea5-a9a8-09ef2cfcb559
243	craft	m221118_003031_drop_element_fks	2023-03-23 17:01:38	2023-03-23 17:01:38	2023-03-23 17:01:38	e87621b7-6319-45e0-a4d7-ffc0750c2a75
244	craft	m230131_120713_asset_indexing_session_new_options	2023-03-23 17:01:38	2023-03-23 17:01:38	2023-03-23 17:01:38	58dbd500-aacc-438d-afe7-58592b8869c0
245	craft	m230226_013114_drop_plugin_license_columns	2023-03-23 17:01:38	2023-03-23 17:01:38	2023-03-23 17:01:38	6e132911-be2b-4fec-89aa-9f2b2af1458b
246	craft	m230531_123004_add_entry_type_show_status_field	2026-11-24 16:06:03	2026-11-24 16:06:03	2026-11-24 16:06:03	0ded89c0-ffd5-4c22-8688-e69ded1e1299
247	craft	m230607_102049_add_entrytype_slug_translation_columns	2026-11-24 16:06:03	2026-11-24 16:06:03	2026-11-24 16:06:03	2c2770fc-f1db-4c6a-8089-bc573bda4923
248	craft	m230710_162700_element_activity	2026-11-24 16:06:03	2026-11-24 16:06:03	2026-11-24 16:06:03	29cc9b1a-746a-483f-9023-602383aa17d0
249	craft	m230820_162023_fix_cache_id_type	2026-11-24 16:06:03	2026-11-24 16:06:03	2026-11-24 16:06:03	269285a6-9187-44ce-a76c-ab105addd617
250	craft	m230826_094050_fix_session_id_type	2026-11-24 16:06:03	2026-11-24 16:06:03	2026-11-24 16:06:03	f325e7ba-7d98-49d7-b4b2-3ee9c9921187
251	craft	m250206_135036_search_index_queue	2026-11-24 16:06:03	2026-11-24 16:06:03	2026-11-24 16:06:03	b7ec25ba-7b20-42a8-8366-89eeab1528b6
252	craft	m251205_190131_drop_searchindexqueue_fk	2026-11-24 16:06:03	2026-11-24 16:06:03	2026-11-24 16:06:03	9f23b410-7361-4d12-9444-b4b7b5e760af
253	craft	m260106_130629_directive_schema_components	2026-11-24 16:06:03	2026-11-24 16:06:03	2026-11-24 16:06:03	35eb704d-f2e0-4d9e-bfb4-ec5d76e0c3d4
254	craft	m260125_233614_changeAuthorForPeerEntries_permission	2026-11-24 16:06:03	2026-11-24 16:06:03	2026-11-24 16:06:03	19bf125a-cf3c-4d2f-ac8a-9ee725ce8300
255	plugin:neo	m231005_132818_add_block_type_icon_filename_property	2026-11-24 16:06:03	2026-11-24 16:06:03	2026-11-24 16:06:03	5b14788a-6797-4419-b5a0-c2fe2bee7b2f
256	plugin:neo	m231027_012155_project_config_sort_orders	2026-11-24 16:06:03	2026-11-24 16:06:03	2026-11-24 16:06:03	8c803f46-0002-462d-a343-097bf95deae8
257	plugin:ckeditor	Install	2026-11-24 16:06:03	2026-11-24 16:06:03	2026-11-24 16:06:03	520a4f7a-7505-4974-b034-9010e8b4be7a
258	plugin:ckeditor	m230408_163704_v3_upgrade	2026-11-24 16:06:03	2026-11-24 16:06:03	2026-11-24 16:06:03	17d7fb6c-f677-4fe2-aea1-35b8e674e743
259	craft	m221101_115859_create_entries_authors_table	2026-11-24 16:10:15	2026-11-24 16:10:15	2026-11-24 16:10:15	deed3967-4fa1-4cf5-a2df-134f35276ee3
260	craft	m221107_112121_add_max_authors_to_sections	2026-11-24 16:10:15	2026-11-24 16:10:15	2026-11-24 16:10:15	fb493d1d-ef6a-4bde-aabb-f91fa73c057b
261	craft	m221205_082005_translatable_asset_alt_text	2026-11-24 16:10:15	2026-11-24 16:10:15	2026-11-24 16:10:15	6c8c14c7-c18b-42ee-b5d0-0ecdee108f6c
262	craft	m230314_110309_add_authenticator_table	2026-11-24 16:10:15	2026-11-24 16:10:15	2026-11-24 16:10:15	98a7f8a7-e650-4cbf-9ab9-3ea3f41fca62
263	craft	m230314_111234_add_webauthn_table	2026-11-24 16:10:15	2026-11-24 16:10:15	2026-11-24 16:10:15	ab25df9b-99b3-4c47-bb0b-ef3b103919d5
264	craft	m230503_120303_add_recoverycodes_table	2026-11-24 16:10:15	2026-11-24 16:10:15	2026-11-24 16:10:15	816f23fb-acc7-4c61-a0dd-5d0f34ddb523
265	craft	m230511_000000_field_layout_configs	2026-11-24 16:10:16	2026-11-24 16:10:16	2026-11-24 16:10:16	3bb7b63b-9b7e-4c9e-99d8-a26aaf1b1ebd
266	craft	m230511_215903_content_refactor	2026-11-24 16:10:16	2026-11-24 16:10:16	2026-11-24 16:10:16	9ccd86d4-ac95-471c-9815-ad1489524877
267	craft	m230524_000000_add_entry_type_show_slug_field	2026-11-24 16:10:16	2026-11-24 16:10:16	2026-11-24 16:10:16	f368cd06-7278-45e7-b799-bc506f851266
268	craft	m230524_000001_entry_type_icons	2026-11-24 16:10:16	2026-11-24 16:10:16	2026-11-24 16:10:16	62a95cba-791f-4904-819d-648bb76c437a
269	craft	m230524_000002_entry_type_colors	2026-11-24 16:10:17	2026-11-24 16:10:17	2026-11-24 16:10:17	3fd11c56-227c-4dcc-afc2-32aa9faa5f53
270	craft	m230524_220029_global_entry_types	2026-11-24 16:10:17	2026-11-24 16:10:17	2026-11-24 16:10:17	3beda560-14e0-4239-a253-253b52d04b2e
271	craft	m230616_173810_kill_field_groups	2026-11-24 16:10:18	2026-11-24 16:10:18	2026-11-24 16:10:18	d7f72885-f48b-43a8-ae21-2ce637c20ed9
272	craft	m230616_183820_remove_field_name_limit	2026-11-24 16:10:18	2026-11-24 16:10:18	2026-11-24 16:10:18	ab1f8eb2-a1ca-424b-8f7f-8dcae34896fb
273	craft	m230617_070415_entrify_matrix_blocks	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	59e7210c-fa1a-4a3c-b79a-fcc9943cd17b
274	craft	m230904_190356_address_fields	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	60a95a4b-de5d-4c0b-9706-9c970ea2ffdf
275	craft	m230928_144045_add_subpath_to_volumes	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	f730874d-eb64-48e7-9c5a-a19002e6a1a9
276	craft	m231013_185640_changedfields_amend_primary_key	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	32209364-dc7b-4c14-b27e-d65a6f45a394
277	craft	m231213_030600_element_bulk_ops	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	15cb9233-8195-4fdd-91c6-29950c93fd88
278	craft	m240129_150719_sites_language_amend_length	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	9ac889e1-3b91-4573-9dd2-0b74a18ae4da
279	craft	m240206_035135_convert_json_columns	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	5bc7f90f-432b-460a-9ace-e2f85520734a
280	craft	m240207_182452_address_line_3	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	03ebe901-0942-41b4-8564-0a9824f63a00
281	craft	m240302_212719_solo_preview_targets	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	44588c21-6f7b-4bb2-bfae-a0035e9f868c
282	craft	m240619_091352_add_auth_2fa_timestamp	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	e72f253a-6f67-4fe4-890f-5499ad425bda
284	craft	m240731_053543_soft_delete_fields	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	6ef3bf07-8dc1-49b3-811c-e162e53e0604
285	craft	m240805_154041_sso_identities	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	7b00b106-e8e5-45a3-9e5b-24427e42a944
286	craft	m240926_202248_track_entries_deleted_with_section	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	3636aca0-35b2-4f4d-84c7-ee2edf2bb4b4
287	craft	m241120_190905_user_affiliated_sites	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	33f98db7-acf2-4ace-9733-898b02a7d9f3
288	craft	m241125_122914_add_viewUsers_permission	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	77cee243-dcfa-4bdb-acdd-14fbb8faec4c
289	craft	m250119_135304_entry_type_overrides	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	0b088e35-dba1-455f-b745-3c19b1e5be4a
290	craft	m250207_172349_bulkop_events	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	52e9b95a-dbe0-4222-a1c4-99bcdb4dc16f
291	craft	m250315_131608_unlimited_authors	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	8d955f1b-cdbe-4078-a9e0-9a40eca05fd2
292	craft	m250403_171253_static_statuses	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	ff54b13e-562e-48b5-a6dd-4086bc00640f
293	craft	m250512_164202_asset_mime_types	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	fbf1a7d6-1b29-4050-aa34-339d6044bf80
294	craft	m250522_090843_add_deleteEntriesForSite_and_deletePeerEntriesForSite_permissions	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	54cbc156-c23b-4fa2-86b2-453e543b3567
295	craft	m250531_183058_content_blocks	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	9213bed1-f875-4d79-a799-63e10f69bbad
296	craft	m250623_105031_entry_type_descriptions	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	3a360535-af4a-4b57-93c2-1156e721c25e
297	craft	m250910_144630_add_elements_owners_sort_order_index	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	61da3a8a-fd92-4ed8-8706-23e0e14a20fe
298	craft	m251030_203440_drop_widgets_enabled_column	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	1fb810f7-48d5-4d9d-a728-329bf1bfa5b0
299	craft	m251110_192405_entry_type_ui_label_formats	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	246dfa25-cfe1-43aa-b067-614b8fa5b46a
300	craft	m251230_192239_update_field_layouts	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	27ac8e03-f300-47ed-b75b-9b5d6f20ade7
301	craft	m260120_120907_line_breaks_in_titles	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	34de03d9-0d44-4545-97db-de947e3d3e6b
302	craft	m260401_155236_min_authors_setting	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	e0050655-befa-43a0-93ba-ac9316547981
303	craft	m260610_065719_translatable_alt_text_content	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	4cf9cfe7-7974-4124-be66-15fe557dd169
304	craft	m260812_143000_drop_elementactivity_draftid_fk	2026-11-24 16:10:19	2026-11-24 16:10:19	2026-11-24 16:10:19	a65d18f0-6fce-45a1-a821-ee60a1dfb8c2
305	craft	m260817_012148_queue_reserve_index	2026-11-24 16:10:19	2026-11-24 16:10:20	2026-11-24 16:10:20	a2072e3a-fca8-4d57-aac1-b5c0d2127aa1
306	craft	m261007_100000_oauth	2026-11-24 16:10:20	2026-11-24 16:10:20	2026-11-24 16:10:20	13de3c5c-f992-49c9-bf15-9008fe187b4c
307	craft	m261014_000000_field_tips_and_warnings	2026-11-24 16:10:20	2026-11-24 16:10:20	2026-11-24 16:10:20	59f68fcc-69d1-474b-9dae-c629bf3af916
308	craft	m261022_000000_volume_propagation_method	2026-11-24 16:10:20	2026-11-24 16:10:20	2026-11-24 16:10:20	a4a9f87d-4011-4ee3-b69e-75347178b700
309	craft	m261104_000000_snake_case_mcp_tool_names	2026-11-24 16:10:20	2026-11-24 16:10:20	2026-11-24 16:10:20	3de39422-f6a9-4292-aa0e-66f0808af8a9
310	plugin:ckeditor	m260220_182920_drop_cke_configs	2026-11-24 16:10:20	2026-11-24 16:10:20	2026-11-24 16:10:20	125b3061-66fd-4c7d-ab7d-a134b3551524
311	plugin:ckeditor	m260427_230945_references	2026-11-24 16:10:20	2026-11-24 16:10:20	2026-11-24 16:10:20	8677de11-24f1-461e-a41f-86f8ec95296d
312	plugin:neo	m240212_040753_move_project_config_data	2026-11-24 16:10:20	2026-11-24 16:10:20	2026-11-24 16:10:20	31db34b3-b456-440e-ad63-9954e59af8e0
313	plugin:neo	m240224_024030_migrate_owners_table	2026-11-24 16:10:21	2026-11-24 16:10:21	2026-11-24 16:10:21	1b5b80ad-fad7-4ca0-85dd-0367189231c8
314	plugin:neo	m240226_032156_migrate_deleted_with_owner	2026-11-24 16:10:21	2026-11-24 16:10:21	2026-11-24 16:10:21	b410e041-2b1c-4694-8f24-3069a0fc3d4f
315	plugin:neo	m240311_044007_add_block_type_color	2026-11-24 16:10:21	2026-11-24 16:10:21	2026-11-24 16:10:21	2338a5d5-5913-40f2-bd87-50ceffd4b844
316	plugin:neo	m240403_061537_content_refactor	2026-11-24 16:10:21	2026-11-24 16:10:21	2026-11-24 16:10:21	1b827efb-d21b-4388-b8fa-eee7ca856881
317	plugin:neo	m240711_024245_block_type_entry_type	2026-11-24 16:10:21	2026-11-24 16:10:21	2026-11-24 16:10:21	95c14253-91b8-4659-85ae-ad6d0777312a
318	plugin:neo	m240722_092833_revert_index_change	2026-11-24 16:10:21	2026-11-24 16:10:21	2026-11-24 16:10:21	c07e427c-f982-4464-b9b8-b93c401a8ad3
\.


--
-- Data for Name: neoblocks; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.neoblocks (id, "primaryOwnerId", "fieldId", "typeId", "dateCreated", "dateUpdated") FROM stdin;
14	2	1	1	2023-03-09 23:18:33	2023-03-09 23:18:33
16	15	1	1	2023-03-09 23:18:33	2023-03-09 23:18:33
26	17	1	1	2023-03-09 23:19:49	2023-03-09 23:19:49
28	27	1	1	2023-03-09 23:19:49	2023-03-09 23:19:49
32	31	1	1	2023-03-09 23:35:41	2023-03-09 23:35:41
34	33	1	1	2023-03-20 23:08:46	2023-03-20 23:08:46
36	35	1	1	2023-03-20 23:08:47	2023-03-20 23:08:47
38	37	1	1	2023-03-20 23:08:47	2023-03-20 23:08:47
40	39	1	1	2023-03-20 23:08:47	2023-03-20 23:08:47
42	41	1	1	2023-03-23 16:28:37	2023-03-23 16:28:37
44	43	1	1	2023-03-23 16:28:37	2023-03-23 16:28:37
46	45	1	1	2023-03-23 16:28:38	2023-03-23 16:28:38
48	47	1	1	2023-03-23 16:28:38	2023-03-23 16:28:38
50	49	1	1	2023-03-23 16:40:37	2023-03-23 16:40:37
52	51	1	1	2023-03-23 16:40:37	2023-03-23 16:40:37
54	53	1	1	2023-03-23 16:40:37	2023-03-23 16:40:37
56	55	1	1	2023-03-23 16:40:37	2023-03-23 16:40:37
58	57	1	1	2023-03-23 17:02:12	2023-03-23 17:02:12
60	59	1	1	2023-03-23 17:02:12	2023-03-23 17:02:12
62	61	1	1	2023-03-23 17:02:13	2023-03-23 17:02:13
64	63	1	1	2023-03-23 17:02:13	2023-03-23 17:02:13
\.


--
-- Data for Name: neoblockstructures; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.neoblockstructures (id, "structureId", "ownerId", "siteId", "fieldId", "dateCreated", "dateUpdated", uid) FROM stdin;
15	9	2	1	1	2023-03-09 23:18:33	2023-03-09 23:18:33	231d68d3-78af-4c98-b0a1-3a7526239609
16	9	2	2	1	2023-03-09 23:18:33	2023-03-09 23:18:33	fdeaf314-73cf-4ff0-ac97-7096a05f63d4
18	10	15	1	1	2023-03-09 23:18:34	2023-03-09 23:18:34	d615fbae-1d4d-48ad-83e5-9dec57180a85
19	10	15	2	1	2023-03-09 23:18:34	2023-03-09 23:18:34	3d6f906b-ec19-4c79-a25f-10b79b6b354f
36	19	17	1	1	2023-03-09 23:19:49	2023-03-09 23:19:49	a4dbfa97-6c28-47fe-a822-63807e6d8573
37	19	17	2	1	2023-03-09 23:19:49	2023-03-09 23:19:49	e5c6775b-2fe4-4dbd-89e0-b60b16e143bd
39	20	27	1	1	2023-03-09 23:19:50	2023-03-09 23:19:50	a67b1f42-a498-45d4-8b02-ef6c882b58ac
40	20	27	2	1	2023-03-09 23:19:50	2023-03-09 23:19:50	3a64863c-1fc2-4058-a254-2f0a26d05282
42	22	31	1	1	2023-03-09 23:35:42	2023-03-09 23:35:42	4375144c-9def-48a8-8f1b-5b95e141c1d6
43	22	31	2	1	2023-03-09 23:35:42	2023-03-09 23:35:42	0ae617ad-348a-4840-bda1-809d3fc17425
45	23	33	1	1	2023-03-20 23:11:45	2023-03-20 23:11:45	1445c12b-31f6-4e9c-b7d3-9540d12d6eea
46	23	33	2	1	2023-03-20 23:11:45	2023-03-20 23:11:45	75d64208-5ad5-4f71-bc9c-2c4afd484bf2
48	24	35	1	1	2023-03-20 23:11:45	2023-03-20 23:11:45	7133550e-7581-4fff-9618-e1ab230d88da
49	24	35	2	1	2023-03-20 23:11:45	2023-03-20 23:11:45	ce52a39a-c4b2-41c0-bfe1-5474b4a1a552
51	25	37	1	1	2023-03-20 23:11:45	2023-03-20 23:11:45	3b0d4429-d32a-4272-8612-52d30903efca
52	25	37	2	1	2023-03-20 23:11:45	2023-03-20 23:11:45	b10ff353-4c22-401a-aa65-84b0d46fc117
54	26	39	1	1	2023-03-20 23:11:45	2023-03-20 23:11:45	74a68d7a-44ad-45ef-8d80-63db86128c6e
55	26	39	2	1	2023-03-20 23:11:45	2023-03-20 23:11:45	efd5f92a-4e1e-48b1-88e3-0686bdf46f36
57	27	41	1	1	2023-03-23 16:56:38	2023-03-23 16:56:38	12309a3d-7998-4f08-9795-58bb60b6dfd5
58	27	41	2	1	2023-03-23 16:56:38	2023-03-23 16:56:38	440c8229-411b-4c26-9aff-ec2d6d641601
60	28	43	1	1	2023-03-23 16:56:38	2023-03-23 16:56:38	39bad1e0-0ad3-4346-a708-c5b36f7200e3
61	28	43	2	1	2023-03-23 16:56:38	2023-03-23 16:56:38	2a999d48-b340-4a28-b74b-83f8abd54f16
63	29	45	1	1	2023-03-23 16:56:38	2023-03-23 16:56:38	baeda142-b3f2-45a7-8a0a-2079a1cd6ae1
64	29	45	2	1	2023-03-23 16:56:38	2023-03-23 16:56:38	b76f5fd4-9c5c-479a-8a38-c57aa33d331a
66	30	47	1	1	2023-03-23 16:56:38	2023-03-23 16:56:38	9d53a40f-7c5d-4475-967c-aa95a8785440
67	30	47	2	1	2023-03-23 16:56:38	2023-03-23 16:56:38	7440d3f2-3903-4e15-8c94-25bc760b79d2
69	31	49	1	1	2023-03-23 16:56:38	2023-03-23 16:56:38	f5832e90-7cc2-4422-b35b-14f5d3ddb736
70	31	49	2	1	2023-03-23 16:56:38	2023-03-23 16:56:38	18cb4c7d-1c12-4227-b81c-ff1040c21e7b
72	32	51	1	1	2023-03-23 16:56:38	2023-03-23 16:56:38	70e027ed-97e3-4ee6-9c89-358cec9f2de1
73	32	51	2	1	2023-03-23 16:56:38	2023-03-23 16:56:38	350dc5dc-20a8-45e1-8228-b7bc85d4b2db
75	33	53	1	1	2023-03-23 16:56:38	2023-03-23 16:56:38	b1a55977-33d7-45dd-8f4f-7f329ab11c3a
76	33	53	2	1	2023-03-23 16:56:38	2023-03-23 16:56:38	00f97d7e-4a91-48aa-93e2-44dba16cab5c
78	34	55	1	1	2023-03-23 16:56:38	2023-03-23 16:56:38	0a308392-2fd9-407c-94b9-c66582eaeb8c
79	34	55	2	1	2023-03-23 16:56:38	2023-03-23 16:56:38	eea81e3f-e866-4690-9a67-f34ea2724e17
81	35	57	1	1	2023-03-23 17:02:15	2023-03-23 17:02:15	35667f30-e0ff-4a25-bcd8-344966e2cbf9
82	35	57	2	1	2023-03-23 17:02:15	2023-03-23 17:02:15	c25be64d-718a-4e03-a9a3-aa830aa756e9
84	36	59	1	1	2023-03-23 17:02:15	2023-03-23 17:02:15	f344489d-ad26-4656-bd35-107d2eea7a3c
85	36	59	2	1	2023-03-23 17:02:15	2023-03-23 17:02:15	47cd8417-6312-4fa5-9ea8-2b185a57bd2e
87	37	61	1	1	2023-03-23 17:02:15	2023-03-23 17:02:15	46ec77d3-3216-4d09-acb5-b846a2541335
88	37	61	2	1	2023-03-23 17:02:15	2023-03-23 17:02:15	cc8a37dd-5533-4188-974e-b4f4efe261da
90	38	63	1	1	2023-03-23 17:02:15	2023-03-23 17:02:15	ca7e366d-dc27-4283-8b33-935b4338cf67
91	38	63	2	1	2023-03-23 17:02:15	2023-03-23 17:02:15	9ae5f85f-6edd-4af1-9153-0634491fc83f
\.


--
-- Data for Name: neoblocktypegroups; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.neoblocktypegroups (id, "fieldId", name, "sortOrder", "alwaysShowDropdown", "dateCreated", "dateUpdated", uid) FROM stdin;
\.


--
-- Data for Name: neoblocktypes; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.neoblocktypes (id, "fieldId", "fieldLayoutId", "groupId", name, handle, description, "iconId", enabled, "minBlocks", "maxBlocks", "minSiblingBlocks", "maxSiblingBlocks", "minChildBlocks", "maxChildBlocks", "groupChildBlockTypes", "childBlocks", "topLevel", "ignorePermissions", "sortOrder", conditions, "dateCreated", "dateUpdated", uid, "iconFilename", color, "entryTypeId") FROM stdin;
1	1	5	\N	Text	text		\N	t	0	0	0	0	0	0	t	\N	t	t	1	[]	2023-03-09 23:07:40	2023-03-09 23:14:08	5548ce5c-5ad4-494e-93be-8ff129618d20	\N	\N	\N
\.


--
-- Data for Name: oauth_access_tokens; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.oauth_access_tokens (id, user_id, client_id, name, scopes, revoked, created_at, updated_at, expires_at) FROM stdin;
\.


--
-- Data for Name: oauth_auth_codes; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.oauth_auth_codes (id, user_id, client_id, scopes, revoked, expires_at) FROM stdin;
\.


--
-- Data for Name: oauth_clients; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.oauth_clients (id, owner_type, owner_id, name, secret, provider, redirect_uris, grant_types, scopes, revoked, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: oauth_refresh_tokens; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.oauth_refresh_tokens (id, access_token_id, revoked, expires_at) FROM stdin;
\.


--
-- Data for Name: plugins; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.plugins (id, handle, version, "schemaVersion", "installDate", "dateCreated", "dateUpdated", uid) FROM stdin;
1	google-cloud	2.2.2	2.0	2023-03-09 23:07:38	2023-03-09 23:07:38	2026-11-24 16:06:03	dab276bf-a548-4380-a549-4d3e79013949
5	next-builds	3.0.0	1.0.0	2023-03-20 23:12:43	2023-03-20 23:12:43	2026-11-24 16:10:14	be3d24b8-1736-45e5-9424-1f8f45221ff4
7	ckeditor	5.9.0	5.6.0.0	2026-11-24 16:06:03	2026-11-24 16:06:03	2026-11-24 16:10:20	aeb29543-cbac-4de6-8405-082d1ce7d8d1
2	neo	5.5.14	5.1.0.1	2023-03-09 23:07:38	2023-03-09 23:07:38	2026-11-24 16:10:21	5ac4c494-2b72-4427-b4df-0f484bb5abcf
\.


--
-- Data for Name: projectconfig; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.projectconfig (path, value) FROM stdin;
siteGroups.1a35bfab-6a39-4c03-b273-2d5e3151c335.name	"Rubin Telescope Education and Public Outreach"
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.defaultPlacement	"end"
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.cardThumbAlignment	"end"
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elementCondition	null
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.autocapitalize	true
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.autocomplete	false
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.autocorrect	true
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.class	null
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.dateAdded	null
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.disabled	false
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.elementCondition	null
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.id	null
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.inputType	null
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.instructions	null
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.label	null
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.max	null
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.min	null
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.name	null
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.orientation	null
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.placeholder	null
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.readonly	false
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.requirable	false
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.size	null
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.step	null
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.tip	null
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.title	null
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.type	"craft\\\\fieldlayoutelements\\\\TitleField"
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.uid	"af7b4e58-a0e6-4506-84de-c233dc1c2de8"
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.userCondition	null
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.warning	null
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.elements.0.width	100
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.name	"Content"
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.uid	"6a64df82-84c5-4ad0-bcac-55dc3b946283"
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.tabs.0.userCondition	null
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.fieldLayouts.c34d61ac-0959-428c-8d69-0e5618cf23e2.thumbFieldKey	null
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.handle	"sortOptions"
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.name	"Sort Options"
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.siteSettings.2c2e1c6a-eb4d-44f1-9a43-8d79b326f354.hasUrls	true
meta.__names__.90aa9610-a9c9-4531-95f8-d0068046ae25	"Sort Options"
dateModified	1795536741
meta.__names__.6f0c128e-9978-41c2-b982-dcdf3933b0e2	"Homepage"
meta.__names__.7bd60210-4767-46b3-b735-61a1499b90b7	"Redirect Page"
meta.__names__.77f02908-0342-4917-9d14-38f769d15c39	"Pages"
meta.__names__.05b71c40-b1ec-4b33-ac48-b9b0c7fc81b6	"Description"
meta.__names__.222de7cf-741d-4d1f-b274-acc85a3c454c	"Link To"
meta.__names__.0481b024-bc6f-4104-bc1c-802615313aaa	"Page Type"
meta.__names__.4994da56-0831-400d-b1d1-ade611fd5da1	"Title"
meta.__names__.a46e7379-7773-4ce4-9c59-434567870f0c	"Content Blocks"
meta.__names__.c6d1924e-d9ec-4547-bb6d-bddb9b46b774	"Description"
meta.__names__.c430001c-4bfc-4154-9e13-f5ada3b4a22d	"Text"
meta.__names__.f8a590d0-db30-4e06-9d6d-6cfd7613147e	"Hide Title"
fields.05b71c40-b1ec-4b33-ac48-b9b0c7fc81b6.columnSuffix	"gnysmpyf"
fields.05b71c40-b1ec-4b33-ac48-b9b0c7fc81b6.handle	"description"
fields.05b71c40-b1ec-4b33-ac48-b9b0c7fc81b6.instructions	null
fields.05b71c40-b1ec-4b33-ac48-b9b0c7fc81b6.name	"Description"
graphql.publicToken.enabled	true
fields.05b71c40-b1ec-4b33-ac48-b9b0c7fc81b6.searchable	false
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.siteSettings.2c2e1c6a-eb4d-44f1-9a43-8d79b326f354.template	null
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.siteSettings.2c2e1c6a-eb4d-44f1-9a43-8d79b326f354.uriFormat	"sort-options/{slug}"
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.siteSettings.547128fa-4529-4483-9968-66425996b69f.hasUrls	true
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.siteSettings.547128fa-4529-4483-9968-66425996b69f.template	null
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.siteSettings.547128fa-4529-4483-9968-66425996b69f.uriFormat	"sort-options/{slug}"
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.structure.maxLevels	null
categoryGroups.90aa9610-a9c9-4531-95f8-d0068046ae25.structure.uid	"41535823-ff5a-4d78-a1ea-ba40eb9521ae"
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.allowLineBreaksInTitles	false
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.color	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.description	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.cardThumbAlignment	"end"
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elementCondition	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.autocapitalize	true
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.autocomplete	false
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.autocorrect	true
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.class	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.dateAdded	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.disabled	false
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.elementCondition	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.id	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.inputType	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.instructions	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.label	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.max	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.min	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.name	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.orientation	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.placeholder	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.readonly	false
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.required	true
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.size	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.step	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.tip	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.title	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.type	"craft\\\\fieldlayoutelements\\\\entries\\\\EntryTitleField"
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.uid	"22073c2e-9033-47e2-9523-98b40d44cda2"
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.userCondition	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.warning	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.0.width	100
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.1.dateAdded	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.1.editCondition	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.1.elementCondition	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.1.elementEditCondition	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.1.fieldUid	"05b71c40-b1ec-4b33-ac48-b9b0c7fc81b6"
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.1.handle	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.1.instructions	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.1.label	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.1.oldFieldUid	null
fields.05b71c40-b1ec-4b33-ac48-b9b0c7fc81b6.settings.byteLimit	null
graphql.publicToken.expiryDate	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.1.required	false
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.1.tip	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.1.type	"craft\\\\fieldlayoutelements\\\\CustomField"
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.1.uid	"411d7d0b-d424-40b5-b031-7949638d70ee"
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.1.userCondition	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.1.warning	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.1.width	100
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.2.dateAdded	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.2.editCondition	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.2.elementCondition	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.2.elementEditCondition	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.2.fieldUid	"a46e7379-7773-4ce4-9c59-434567870f0c"
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.2.handle	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.2.instructions	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.2.label	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.2.oldFieldUid	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.2.required	false
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.2.tip	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.2.type	"craft\\\\fieldlayoutelements\\\\CustomField"
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.2.uid	"4a8022c6-09ae-4ebe-ba0f-a49f9f716b82"
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.2.userCondition	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.2.warning	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.2.width	100
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.3.dateAdded	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.3.editCondition	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.3.elementCondition	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.3.elementEditCondition	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.3.fieldUid	"0481b024-bc6f-4104-bc1c-802615313aaa"
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.3.handle	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.3.instructions	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.3.label	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.3.oldFieldUid	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.3.required	false
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.3.tip	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.3.type	"craft\\\\fieldlayoutelements\\\\CustomField"
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.3.uid	"1da205b0-a3ca-4d53-b3e1-cf887c9ca02d"
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.3.userCondition	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.3.warning	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.elements.3.width	100
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.name	"Content"
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.uid	"0ddca0b3-85d0-4c83-b88e-0884005e9567"
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.tabs.0.userCondition	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.fieldLayouts.2eeacf94-564f-439c-8ffd-75abb8001e88.thumbFieldKey	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.handle	"homepage"
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.hasTitleField	true
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.icon	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.name	"Homepage"
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.showSlugField	true
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.showStatusField	true
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.slugTranslationKeyFormat	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.slugTranslationMethod	"site"
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.titleFormat	"{section.name|raw}"
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.titleTranslationKeyFormat	null
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.titleTranslationMethod	"site"
entryTypes.6f0c128e-9978-41c2-b982-dcdf3933b0e2.uiLabelFormat	"{title}"
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.allowLineBreaksInTitles	false
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.color	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.description	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.cardThumbAlignment	"end"
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elementCondition	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.autocapitalize	true
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.autocomplete	false
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.autocorrect	true
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.class	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.dateAdded	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.disabled	false
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.elementCondition	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.id	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.inputType	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.instructions	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.label	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.max	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.min	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.name	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.orientation	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.placeholder	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.readonly	false
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.required	true
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.size	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.step	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.tip	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.title	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.type	"craft\\\\fieldlayoutelements\\\\entries\\\\EntryTitleField"
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.uid	"c263d49d-b50a-4d39-a67a-1c11db71e9be"
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.userCondition	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.warning	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.0.width	100
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.1.dateAdded	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.1.editCondition	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.1.elementCondition	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.1.elementEditCondition	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.1.fieldUid	"f8a590d0-db30-4e06-9d6d-6cfd7613147e"
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.1.handle	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.1.instructions	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.1.label	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.1.oldFieldUid	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.1.required	false
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.1.tip	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.1.type	"craft\\\\fieldlayoutelements\\\\CustomField"
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.1.uid	"8e551437-c9f3-4785-bb68-8a10433c9c94"
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.1.userCondition	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.1.warning	null
system.name	"Rubin EPO Craft Project"
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.1.width	100
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.2.dateAdded	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.2.editCondition	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.2.elementCondition	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.2.elementEditCondition	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.2.fieldUid	"222de7cf-741d-4d1f-b274-acc85a3c454c"
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.2.handle	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.2.instructions	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.2.label	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.2.oldFieldUid	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.2.required	false
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.2.tip	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.2.type	"craft\\\\fieldlayoutelements\\\\CustomField"
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.2.uid	"5d005e9b-49f8-4994-8657-fd61cae4e45d"
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.2.userCondition	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.2.warning	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.elements.2.width	100
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.name	"Content"
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.uid	"9f955a16-12eb-48c5-88e3-c55eeb797db1"
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.tabs.0.userCondition	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.fieldLayouts.388e267d-df2c-4d1d-9042-d08f51a7af5e.thumbFieldKey	null
email.transportSettings.username	"$EMAIL_SMTP_USERNAME"
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.handle	"redirectPage"
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.hasTitleField	true
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.icon	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.name	"Redirect Page"
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.showSlugField	true
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.showStatusField	true
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.slugTranslationKeyFormat	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.slugTranslationMethod	"site"
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.titleFormat	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.titleTranslationKeyFormat	null
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.titleTranslationMethod	"site"
entryTypes.7bd60210-4767-46b3-b735-61a1499b90b7.uiLabelFormat	"{title}"
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.allowLineBreaksInTitles	false
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.color	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.description	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.cardThumbAlignment	"end"
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elementCondition	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.autocapitalize	true
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.autocomplete	false
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.autocorrect	true
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.class	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.dateAdded	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.disabled	false
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.elementCondition	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.id	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.inputType	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.instructions	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.label	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.max	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.min	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.name	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.orientation	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.placeholder	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.readonly	false
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.required	true
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.size	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.step	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.tip	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.title	null
email.fromEmail	"$EMAIL_FROM_ADDRESS"
email.fromName	"$EMAIL_SENDER_NAME"
email.replyToEmail	"$EMAIL_REPLY_TO_ADDRESS"
email.template	"$EMAIL_HTML_EMAIL_TEMPLATE"
email.transportSettings.host	"$EMAIL_SMTP_HOST_NAME"
email.transportSettings.password	"$EMAIL_SMTP_PASSWORD"
email.transportSettings.port	"$EMAIL_SMTP_PORT"
email.transportSettings.useAuthentication	"1"
email.transportType	"craft\\\\mail\\\\transportadapters\\\\Smtp"
system.edition	"pro"
system.live	true
fields.05b71c40-b1ec-4b33-ac48-b9b0c7fc81b6.settings.charLimit	null
fields.05b71c40-b1ec-4b33-ac48-b9b0c7fc81b6.settings.code	false
fields.05b71c40-b1ec-4b33-ac48-b9b0c7fc81b6.settings.initialRows	4
fields.05b71c40-b1ec-4b33-ac48-b9b0c7fc81b6.settings.multiline	false
fields.05b71c40-b1ec-4b33-ac48-b9b0c7fc81b6.settings.placeholder	null
fields.05b71c40-b1ec-4b33-ac48-b9b0c7fc81b6.settings.uiMode	"normal"
fields.05b71c40-b1ec-4b33-ac48-b9b0c7fc81b6.tip	null
fields.05b71c40-b1ec-4b33-ac48-b9b0c7fc81b6.translationKeyFormat	null
fields.05b71c40-b1ec-4b33-ac48-b9b0c7fc81b6.translationMethod	"site"
fields.05b71c40-b1ec-4b33-ac48-b9b0c7fc81b6.type	"craft\\\\fields\\\\PlainText"
fields.05b71c40-b1ec-4b33-ac48-b9b0c7fc81b6.warning	null
fields.222de7cf-741d-4d1f-b274-acc85a3c454c.columnSuffix	null
fields.222de7cf-741d-4d1f-b274-acc85a3c454c.handle	"linkTo"
fields.222de7cf-741d-4d1f-b274-acc85a3c454c.instructions	null
fields.222de7cf-741d-4d1f-b274-acc85a3c454c.name	"Link To"
fields.222de7cf-741d-4d1f-b274-acc85a3c454c.searchable	false
fields.222de7cf-741d-4d1f-b274-acc85a3c454c.settings.fullGraphqlData	true
fields.222de7cf-741d-4d1f-b274-acc85a3c454c.settings.maxLength	255
fields.222de7cf-741d-4d1f-b274-acc85a3c454c.settings.showLabelField	false
system.retryDuration	null
system.timeZone	"America/Los_Angeles"
users.allowPublicRegistration	false
users.deactivateByDefault	false
users.defaultGroup	null
users.photoSubpath	null
users.photoVolumeUid	null
users.requireEmailVerification	true
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.type	"craft\\\\fieldlayoutelements\\\\entries\\\\EntryTitleField"
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.uid	"b64d63bd-bd92-4eda-8758-449d6d04e924"
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.userCondition	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.warning	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.0.width	100
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.1.dateAdded	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.1.editCondition	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.1.elementCondition	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.1.elementEditCondition	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.1.fieldUid	"f8a590d0-db30-4e06-9d6d-6cfd7613147e"
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.1.handle	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.1.instructions	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.1.label	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.1.oldFieldUid	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.1.required	false
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.1.tip	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.1.type	"craft\\\\fieldlayoutelements\\\\CustomField"
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.1.uid	"3f4f53e8-f9e8-452d-99a8-b59f284b5a4f"
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.1.userCondition	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.1.warning	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.1.width	100
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.2.dateAdded	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.2.editCondition	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.2.elementCondition	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.2.elementEditCondition	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.2.fieldUid	"a46e7379-7773-4ce4-9c59-434567870f0c"
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.2.handle	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.2.instructions	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.2.label	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.2.oldFieldUid	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.2.required	false
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.2.tip	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.2.type	"craft\\\\fieldlayoutelements\\\\CustomField"
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.2.uid	"39527dd3-a4c8-4a6b-8d47-f7dca9bf60bf"
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.2.userCondition	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.2.warning	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.2.width	100
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.3.dateAdded	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.3.editCondition	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.3.elementCondition	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.3.elementEditCondition	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.3.fieldUid	"0481b024-bc6f-4104-bc1c-802615313aaa"
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.3.handle	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.3.instructions	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.3.label	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.3.oldFieldUid	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.3.required	false
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.3.tip	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.3.type	"craft\\\\fieldlayoutelements\\\\CustomField"
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.3.uid	"b981ae40-86a2-425b-9d08-af332af298a6"
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.3.userCondition	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.3.warning	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.elements.3.width	100
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.name	"Content"
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.uid	"b0b13c08-cef3-4376-a3b6-350d26eaeda0"
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.tabs.0.userCondition	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.fieldLayouts.a39e2a68-759a-4847-adc8-a06f5ff1a228.thumbFieldKey	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.handle	"pages"
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.hasTitleField	true
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.icon	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.name	"Pages"
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.showSlugField	true
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.showStatusField	true
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.slugTranslationKeyFormat	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.slugTranslationMethod	"site"
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.titleFormat	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.titleTranslationKeyFormat	null
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.titleTranslationMethod	"site"
entryTypes.77f02908-0342-4917-9d14-38f769d15c39.uiLabelFormat	"{title}"
plugins.google-cloud.edition	"standard"
plugins.google-cloud.enabled	true
plugins.google-cloud.schemaVersion	"2.0"
plugins.neo.edition	"standard"
plugins.neo.enabled	true
plugins.neo.licenseKey	"P86UE2U77O4G56FE7414SOQB"
plugins.next-builds.edition	"standard"
plugins.next-builds.enabled	true
plugins.next-builds.schemaVersion	"1.0.0"
plugins.next-builds.settings.activeSections.__assoc__.0.0	"homepage"
plugins.next-builds.settings.activeSections.__assoc__.0.1	"1"
plugins.next-builds.settings.activeSections.__assoc__.1.0	"pages"
plugins.next-builds.settings.activeSections.__assoc__.1.1	"1"
plugins.next-builds.settings.nextApiBaseUrl	"$NEXT_API_BASE_URL"
plugins.next-builds.settings.nextSecretToken	"$NEXT_REVALIDATE_SECRET_TOKEN"
fields.222de7cf-741d-4d1f-b274-acc85a3c454c.settings.types.0	"entry"
fields.222de7cf-741d-4d1f-b274-acc85a3c454c.settings.types.1	"url"
fields.222de7cf-741d-4d1f-b274-acc85a3c454c.tip	null
fields.222de7cf-741d-4d1f-b274-acc85a3c454c.translationKeyFormat	null
fields.222de7cf-741d-4d1f-b274-acc85a3c454c.translationMethod	"site"
fields.222de7cf-741d-4d1f-b274-acc85a3c454c.type	"craft\\\\fields\\\\Link"
fields.222de7cf-741d-4d1f-b274-acc85a3c454c.warning	null
fields.0481b024-bc6f-4104-bc1c-802615313aaa.columnSuffix	"lmrzoxas"
fields.0481b024-bc6f-4104-bc1c-802615313aaa.handle	"pageType"
fields.0481b024-bc6f-4104-bc1c-802615313aaa.instructions	"Defines the type of page: `Standard` for content pages, `Dynamic` for fully API-driven, `Single` for pages defined as the entry type single, `External` for external pages."
fields.0481b024-bc6f-4104-bc1c-802615313aaa.name	"Page Type"
fields.0481b024-bc6f-4104-bc1c-802615313aaa.searchable	true
fields.0481b024-bc6f-4104-bc1c-802615313aaa.settings.customOptions	false
fields.0481b024-bc6f-4104-bc1c-802615313aaa.settings.options.0.__assoc__.0.0	"label"
fields.0481b024-bc6f-4104-bc1c-802615313aaa.settings.options.0.__assoc__.0.1	"Standard"
fields.0481b024-bc6f-4104-bc1c-802615313aaa.settings.options.0.__assoc__.1.0	"value"
fields.0481b024-bc6f-4104-bc1c-802615313aaa.settings.options.0.__assoc__.1.1	"standard"
fields.0481b024-bc6f-4104-bc1c-802615313aaa.settings.options.0.__assoc__.2.0	"default"
fields.0481b024-bc6f-4104-bc1c-802615313aaa.settings.options.0.__assoc__.2.1	"1"
fields.0481b024-bc6f-4104-bc1c-802615313aaa.settings.options.1.__assoc__.0.0	"label"
fields.0481b024-bc6f-4104-bc1c-802615313aaa.settings.options.1.__assoc__.0.1	"Dynamic"
fields.0481b024-bc6f-4104-bc1c-802615313aaa.settings.options.1.__assoc__.1.0	"value"
fields.0481b024-bc6f-4104-bc1c-802615313aaa.settings.options.1.__assoc__.1.1	"dynamic"
fields.0481b024-bc6f-4104-bc1c-802615313aaa.settings.options.1.__assoc__.2.0	"default"
fields.0481b024-bc6f-4104-bc1c-802615313aaa.settings.options.1.__assoc__.2.1	""
fields.0481b024-bc6f-4104-bc1c-802615313aaa.settings.options.2.__assoc__.0.0	"label"
fields.0481b024-bc6f-4104-bc1c-802615313aaa.settings.options.2.__assoc__.0.1	"Single "
fields.0481b024-bc6f-4104-bc1c-802615313aaa.settings.options.2.__assoc__.1.0	"value"
fields.0481b024-bc6f-4104-bc1c-802615313aaa.settings.options.2.__assoc__.1.1	"single"
fields.0481b024-bc6f-4104-bc1c-802615313aaa.settings.options.2.__assoc__.2.0	"default"
fields.0481b024-bc6f-4104-bc1c-802615313aaa.settings.options.2.__assoc__.2.1	""
fields.0481b024-bc6f-4104-bc1c-802615313aaa.settings.options.3.__assoc__.0.0	"label"
fields.0481b024-bc6f-4104-bc1c-802615313aaa.settings.options.3.__assoc__.0.1	"External"
fields.0481b024-bc6f-4104-bc1c-802615313aaa.settings.options.3.__assoc__.1.0	"value"
fields.0481b024-bc6f-4104-bc1c-802615313aaa.settings.options.3.__assoc__.1.1	"external"
fields.0481b024-bc6f-4104-bc1c-802615313aaa.settings.options.3.__assoc__.2.0	"default"
fields.0481b024-bc6f-4104-bc1c-802615313aaa.settings.options.3.__assoc__.2.1	""
fields.0481b024-bc6f-4104-bc1c-802615313aaa.tip	null
fields.0481b024-bc6f-4104-bc1c-802615313aaa.translationKeyFormat	null
fields.0481b024-bc6f-4104-bc1c-802615313aaa.translationMethod	"none"
fields.0481b024-bc6f-4104-bc1c-802615313aaa.type	"craft\\\\fields\\\\RadioButtons"
fields.0481b024-bc6f-4104-bc1c-802615313aaa.warning	null
fields.4994da56-0831-400d-b1d1-ade611fd5da1.columnSuffix	"afenfvjx"
fields.4994da56-0831-400d-b1d1-ade611fd5da1.handle	"siteTitle"
fields.4994da56-0831-400d-b1d1-ade611fd5da1.instructions	null
fields.4994da56-0831-400d-b1d1-ade611fd5da1.name	"Title"
fields.4994da56-0831-400d-b1d1-ade611fd5da1.searchable	false
fields.4994da56-0831-400d-b1d1-ade611fd5da1.settings.byteLimit	null
plugins.ckeditor.edition	"standard"
plugins.ckeditor.enabled	true
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.cardThumbAlignment	"end"
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elementCondition	null
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.0.dateAdded	null
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.0.editCondition	null
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.0.elementCondition	null
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.0.elementEditCondition	null
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.0.fieldUid	"4994da56-0831-400d-b1d1-ade611fd5da1"
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.0.handle	null
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.0.instructions	null
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.0.label	null
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.0.oldFieldUid	null
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.0.required	false
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.0.tip	null
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.0.type	"craft\\\\fieldlayoutelements\\\\CustomField"
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.0.uid	"1f56c450-493e-4a05-b8b0-9a1fd4ed62e6"
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.0.userCondition	null
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.0.warning	null
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.0.width	100
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.1.dateAdded	null
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.1.editCondition	null
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.1.elementCondition	null
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.1.elementEditCondition	null
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.1.fieldUid	"c6d1924e-d9ec-4547-bb6d-bddb9b46b774"
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.1.handle	null
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.1.instructions	null
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.1.label	null
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.1.oldFieldUid	null
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.1.required	false
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.1.tip	null
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.1.type	"craft\\\\fieldlayoutelements\\\\CustomField"
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.1.uid	"b80c2f9e-9481-4002-ba08-e9f5f6a0d1b9"
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.1.userCondition	null
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.1.warning	null
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.elements.1.width	100
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.name	"Metadata"
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.uid	"d79ac21a-bf71-4b76-8711-bb4825faef24"
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.tabs.0.userCondition	null
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.fieldLayouts.7099b840-67a1-4f7e-a8d0-b6b51fff72ea.thumbFieldKey	null
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.handle	"siteInfo"
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.name	"Site information"
globalSets.aee57b4f-2623-44fc-af2b-c670f6e1babe.sortOrder	1
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.childBlocks	null
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.color	null
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.conditions	null
graphql.schemas.cec04a25-43ba-4f4c-81bd-b71f48731b5a.isPublic	true
graphql.schemas.cec04a25-43ba-4f4c-81bd-b71f48731b5a.name	"Public Schema"
graphql.schemas.cec04a25-43ba-4f4c-81bd-b71f48731b5a.scope.0	"sites.547128fa-4529-4483-9968-66425996b69f:read"
graphql.schemas.cec04a25-43ba-4f4c-81bd-b71f48731b5a.scope.1	"sites.2c2e1c6a-eb4d-44f1-9a43-8d79b326f354:read"
graphql.schemas.cec04a25-43ba-4f4c-81bd-b71f48731b5a.scope.2	"globalsets.aee57b4f-2623-44fc-af2b-c670f6e1babe:read"
graphql.schemas.cec04a25-43ba-4f4c-81bd-b71f48731b5a.scope.3	"usergroups.everyone:read"
graphql.schemas.cec04a25-43ba-4f4c-81bd-b71f48731b5a.scope.4	"categorygroups.90aa9610-a9c9-4531-95f8-d0068046ae25:read"
graphql.schemas.cec04a25-43ba-4f4c-81bd-b71f48731b5a.scope.5	"directive:parserefs"
graphql.schemas.cec04a25-43ba-4f4c-81bd-b71f48731b5a.scope.6	"directive:transform"
graphql.schemas.cec04a25-43ba-4f4c-81bd-b71f48731b5a.scope.7	"sections.8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d:read"
graphql.schemas.cec04a25-43ba-4f4c-81bd-b71f48731b5a.scope.8	"sections.075467b0-0dee-453c-9df0-0de6d2443cf8:read"
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.description	""
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.enabled	true
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.entryType	null
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.field	"a46e7379-7773-4ce4-9c59-434567870f0c"
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.fieldLayouts.a93487b5-2ef3-45c3-aedc-ded481b860a9.cardThumbAlignment	"end"
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.fieldLayouts.a93487b5-2ef3-45c3-aedc-ded481b860a9.tabs.0.elementCondition	null
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.fieldLayouts.a93487b5-2ef3-45c3-aedc-ded481b860a9.tabs.0.elements.0.dateAdded	null
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.fieldLayouts.a93487b5-2ef3-45c3-aedc-ded481b860a9.tabs.0.elements.0.editCondition	null
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.fieldLayouts.a93487b5-2ef3-45c3-aedc-ded481b860a9.tabs.0.elements.0.elementCondition	null
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.fieldLayouts.a93487b5-2ef3-45c3-aedc-ded481b860a9.tabs.0.elements.0.elementEditCondition	null
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.fieldLayouts.a93487b5-2ef3-45c3-aedc-ded481b860a9.tabs.0.elements.0.fieldUid	"c430001c-4bfc-4154-9e13-f5ada3b4a22d"
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.fieldLayouts.a93487b5-2ef3-45c3-aedc-ded481b860a9.tabs.0.elements.0.handle	null
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.fieldLayouts.a93487b5-2ef3-45c3-aedc-ded481b860a9.tabs.0.elements.0.instructions	null
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.fieldLayouts.a93487b5-2ef3-45c3-aedc-ded481b860a9.tabs.0.elements.0.label	null
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.fieldLayouts.a93487b5-2ef3-45c3-aedc-ded481b860a9.tabs.0.elements.0.oldFieldUid	null
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.fieldLayouts.a93487b5-2ef3-45c3-aedc-ded481b860a9.tabs.0.elements.0.required	false
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.fieldLayouts.a93487b5-2ef3-45c3-aedc-ded481b860a9.tabs.0.elements.0.tip	null
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.fieldLayouts.a93487b5-2ef3-45c3-aedc-ded481b860a9.tabs.0.elements.0.type	"craft\\\\fieldlayoutelements\\\\CustomField"
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.fieldLayouts.a93487b5-2ef3-45c3-aedc-ded481b860a9.tabs.0.elements.0.uid	"ccba26ac-5eec-40a9-b6c2-ac8902ea0dd7"
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.fieldLayouts.a93487b5-2ef3-45c3-aedc-ded481b860a9.tabs.0.elements.0.userCondition	null
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.fieldLayouts.a93487b5-2ef3-45c3-aedc-ded481b860a9.tabs.0.elements.0.warning	null
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.fieldLayouts.a93487b5-2ef3-45c3-aedc-ded481b860a9.tabs.0.elements.0.width	100
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.fieldLayouts.a93487b5-2ef3-45c3-aedc-ded481b860a9.tabs.0.name	"Tab 1"
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.fieldLayouts.a93487b5-2ef3-45c3-aedc-ded481b860a9.tabs.0.uid	"86e5c25c-9fa9-41f6-83d7-60cedf48abab"
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.fieldLayouts.a93487b5-2ef3-45c3-aedc-ded481b860a9.tabs.0.userCondition	null
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.fieldLayouts.a93487b5-2ef3-45c3-aedc-ded481b860a9.thumbFieldKey	null
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.group	null
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.groupChildBlockTypes	true
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.handle	"text"
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.icon	null
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.iconFilename	""
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.ignorePermissions	true
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.maxBlocks	0
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.maxChildBlocks	0
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.maxSiblingBlocks	0
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.minBlocks	0
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.minChildBlocks	0
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.minSiblingBlocks	0
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.name	"Text"
neo.blockTypes.5548ce5c-5ad4-494e-93be-8ff129618d20.topLevel	true
neo.orders.a46e7379-7773-4ce4-9c59-434567870f0c.0	"blockType:5548ce5c-5ad4-494e-93be-8ff129618d20"
sites.2c2e1c6a-eb4d-44f1-9a43-8d79b326f354.baseUrl	"@webBaseUrl"
sites.2c2e1c6a-eb4d-44f1-9a43-8d79b326f354.enabled	"1"
sites.2c2e1c6a-eb4d-44f1-9a43-8d79b326f354.handle	"es"
sites.2c2e1c6a-eb4d-44f1-9a43-8d79b326f354.hasUrls	true
sites.2c2e1c6a-eb4d-44f1-9a43-8d79b326f354.language	"es"
sites.2c2e1c6a-eb4d-44f1-9a43-8d79b326f354.name	"ES"
sites.2c2e1c6a-eb4d-44f1-9a43-8d79b326f354.primary	false
sites.2c2e1c6a-eb4d-44f1-9a43-8d79b326f354.siteGroup	"1a35bfab-6a39-4c03-b273-2d5e3151c335"
sites.2c2e1c6a-eb4d-44f1-9a43-8d79b326f354.sortOrder	2
sites.547128fa-4529-4483-9968-66425996b69f.baseUrl	"@webBaseUrl"
sites.547128fa-4529-4483-9968-66425996b69f.enabled	true
sites.547128fa-4529-4483-9968-66425996b69f.handle	"default"
sites.547128fa-4529-4483-9968-66425996b69f.hasUrls	true
sites.547128fa-4529-4483-9968-66425996b69f.language	"en-US"
sections.075467b0-0dee-453c-9df0-0de6d2443cf8.defaultPlacement	"end"
sections.075467b0-0dee-453c-9df0-0de6d2443cf8.enableVersioning	true
sections.075467b0-0dee-453c-9df0-0de6d2443cf8.entryTypes.0.uid	"6f0c128e-9978-41c2-b982-dcdf3933b0e2"
sections.075467b0-0dee-453c-9df0-0de6d2443cf8.handle	"homepage"
sections.075467b0-0dee-453c-9df0-0de6d2443cf8.maxAuthors	1
sections.075467b0-0dee-453c-9df0-0de6d2443cf8.minAuthors	1
sections.075467b0-0dee-453c-9df0-0de6d2443cf8.name	"Homepage"
sections.075467b0-0dee-453c-9df0-0de6d2443cf8.previewTargets.0.label	"Primary entry page"
sections.075467b0-0dee-453c-9df0-0de6d2443cf8.previewTargets.0.refresh	"1"
sections.075467b0-0dee-453c-9df0-0de6d2443cf8.previewTargets.0.urlFormat	"@previewUrlFormat"
sections.075467b0-0dee-453c-9df0-0de6d2443cf8.propagationMethod	"all"
sections.075467b0-0dee-453c-9df0-0de6d2443cf8.siteSettings.2c2e1c6a-eb4d-44f1-9a43-8d79b326f354.enabledByDefault	true
sections.075467b0-0dee-453c-9df0-0de6d2443cf8.siteSettings.2c2e1c6a-eb4d-44f1-9a43-8d79b326f354.hasUrls	true
sections.075467b0-0dee-453c-9df0-0de6d2443cf8.siteSettings.2c2e1c6a-eb4d-44f1-9a43-8d79b326f354.template	null
sections.075467b0-0dee-453c-9df0-0de6d2443cf8.siteSettings.2c2e1c6a-eb4d-44f1-9a43-8d79b326f354.uriFormat	"es"
sections.075467b0-0dee-453c-9df0-0de6d2443cf8.siteSettings.547128fa-4529-4483-9968-66425996b69f.enabledByDefault	true
sections.075467b0-0dee-453c-9df0-0de6d2443cf8.siteSettings.547128fa-4529-4483-9968-66425996b69f.hasUrls	true
sections.075467b0-0dee-453c-9df0-0de6d2443cf8.siteSettings.547128fa-4529-4483-9968-66425996b69f.template	null
sections.075467b0-0dee-453c-9df0-0de6d2443cf8.siteSettings.547128fa-4529-4483-9968-66425996b69f.uriFormat	"__home__"
sections.075467b0-0dee-453c-9df0-0de6d2443cf8.type	"single"
sections.8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d.defaultPlacement	"end"
sections.8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d.enableVersioning	true
sections.8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d.entryTypes.0.uid	"7bd60210-4767-46b3-b735-61a1499b90b7"
sections.8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d.entryTypes.1.uid	"77f02908-0342-4917-9d14-38f769d15c39"
sections.8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d.handle	"pages"
sections.8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d.maxAuthors	1
sections.8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d.minAuthors	1
sections.8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d.name	"Pages"
sections.8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d.previewTargets.0.label	"Primary entry page"
sections.8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d.previewTargets.0.refresh	"1"
sections.8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d.previewTargets.0.urlFormat	"@previewUrlFormat"
sections.8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d.propagationMethod	"all"
sections.8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d.siteSettings.2c2e1c6a-eb4d-44f1-9a43-8d79b326f354.enabledByDefault	true
sections.8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d.siteSettings.2c2e1c6a-eb4d-44f1-9a43-8d79b326f354.hasUrls	true
sections.8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d.siteSettings.2c2e1c6a-eb4d-44f1-9a43-8d79b326f354.template	null
sections.8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d.siteSettings.2c2e1c6a-eb4d-44f1-9a43-8d79b326f354.uriFormat	"{parent ? parent.uri : 'es'}/{slug}"
sections.8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d.siteSettings.547128fa-4529-4483-9968-66425996b69f.enabledByDefault	true
sections.8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d.siteSettings.547128fa-4529-4483-9968-66425996b69f.hasUrls	true
sections.8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d.siteSettings.547128fa-4529-4483-9968-66425996b69f.template	null
sections.8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d.siteSettings.547128fa-4529-4483-9968-66425996b69f.uriFormat	"{parent.uri}/{slug}"
sections.8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d.structure.maxLevels	null
sections.8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d.structure.uid	"5b7458fb-60ad-473e-83f1-ecb060883cc4"
sections.8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d.type	"structure"
system.schemaVersion	"5.12.0.2"
sites.547128fa-4529-4483-9968-66425996b69f.name	"EN"
sites.547128fa-4529-4483-9968-66425996b69f.primary	true
fields.4994da56-0831-400d-b1d1-ade611fd5da1.settings.charLimit	null
fields.4994da56-0831-400d-b1d1-ade611fd5da1.settings.code	false
fields.4994da56-0831-400d-b1d1-ade611fd5da1.settings.initialRows	4
fields.4994da56-0831-400d-b1d1-ade611fd5da1.settings.multiline	false
fields.4994da56-0831-400d-b1d1-ade611fd5da1.settings.placeholder	null
fields.4994da56-0831-400d-b1d1-ade611fd5da1.settings.uiMode	"normal"
fields.4994da56-0831-400d-b1d1-ade611fd5da1.tip	null
fields.4994da56-0831-400d-b1d1-ade611fd5da1.translationKeyFormat	null
fields.4994da56-0831-400d-b1d1-ade611fd5da1.translationMethod	"site"
fields.4994da56-0831-400d-b1d1-ade611fd5da1.type	"craft\\\\fields\\\\PlainText"
fields.4994da56-0831-400d-b1d1-ade611fd5da1.warning	null
fields.a46e7379-7773-4ce4-9c59-434567870f0c.columnSuffix	null
fields.a46e7379-7773-4ce4-9c59-434567870f0c.handle	"contentBlocks"
fields.a46e7379-7773-4ce4-9c59-434567870f0c.instructions	null
fields.a46e7379-7773-4ce4-9c59-434567870f0c.name	"Content Blocks"
fields.a46e7379-7773-4ce4-9c59-434567870f0c.searchable	false
fields.a46e7379-7773-4ce4-9c59-434567870f0c.settings.maxBlocks	null
fields.a46e7379-7773-4ce4-9c59-434567870f0c.settings.maxLevels	null
fields.a46e7379-7773-4ce4-9c59-434567870f0c.settings.maxTopBlocks	null
fields.a46e7379-7773-4ce4-9c59-434567870f0c.settings.minBlocks	null
fields.a46e7379-7773-4ce4-9c59-434567870f0c.settings.minLevels	null
fields.a46e7379-7773-4ce4-9c59-434567870f0c.settings.minTopBlocks	null
plugins.ckeditor.schemaVersion	"5.6.0.0"
plugins.neo.schemaVersion	"5.1.0.1"
sites.547128fa-4529-4483-9968-66425996b69f.siteGroup	"1a35bfab-6a39-4c03-b273-2d5e3151c335"
sites.547128fa-4529-4483-9968-66425996b69f.sortOrder	1
fields.a46e7379-7773-4ce4-9c59-434567870f0c.settings.newBlockButtonLabel	null
fields.a46e7379-7773-4ce4-9c59-434567870f0c.settings.propagationKeyFormat	null
fields.a46e7379-7773-4ce4-9c59-434567870f0c.settings.propagationMethod	"all"
fields.a46e7379-7773-4ce4-9c59-434567870f0c.tip	null
fields.a46e7379-7773-4ce4-9c59-434567870f0c.translationKeyFormat	null
fields.a46e7379-7773-4ce4-9c59-434567870f0c.translationMethod	"site"
fields.a46e7379-7773-4ce4-9c59-434567870f0c.type	"benf\\\\neo\\\\Field"
fields.a46e7379-7773-4ce4-9c59-434567870f0c.warning	null
fields.c6d1924e-d9ec-4547-bb6d-bddb9b46b774.columnSuffix	"agyxnjfo"
fields.c6d1924e-d9ec-4547-bb6d-bddb9b46b774.handle	"siteDescription"
fields.c6d1924e-d9ec-4547-bb6d-bddb9b46b774.instructions	null
fields.c6d1924e-d9ec-4547-bb6d-bddb9b46b774.name	"Description"
fields.c6d1924e-d9ec-4547-bb6d-bddb9b46b774.searchable	false
fields.c6d1924e-d9ec-4547-bb6d-bddb9b46b774.settings.byteLimit	null
fields.c6d1924e-d9ec-4547-bb6d-bddb9b46b774.settings.charLimit	null
fields.c6d1924e-d9ec-4547-bb6d-bddb9b46b774.settings.code	false
fields.c6d1924e-d9ec-4547-bb6d-bddb9b46b774.settings.initialRows	4
fields.c6d1924e-d9ec-4547-bb6d-bddb9b46b774.settings.multiline	false
fields.c6d1924e-d9ec-4547-bb6d-bddb9b46b774.settings.placeholder	null
fields.c6d1924e-d9ec-4547-bb6d-bddb9b46b774.settings.uiMode	"normal"
fields.c6d1924e-d9ec-4547-bb6d-bddb9b46b774.tip	null
fields.c6d1924e-d9ec-4547-bb6d-bddb9b46b774.translationKeyFormat	null
fields.c6d1924e-d9ec-4547-bb6d-bddb9b46b774.translationMethod	"site"
fields.c6d1924e-d9ec-4547-bb6d-bddb9b46b774.type	"craft\\\\fields\\\\PlainText"
fields.c6d1924e-d9ec-4547-bb6d-bddb9b46b774.warning	null
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.columnSuffix	"shxbyxan"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.handle	"text"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.instructions	null
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.name	"Text"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.searchable	true
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.availableTransforms	""
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.availableVolumes	""
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.characterLimit	null
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.css	null
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.cssFile	null
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.defaultTransform	null
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.defaultUploadLocationSubpath	null
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.defaultUploadLocationVolume	null
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.fullGraphqlData	false
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.headingLevels.0	1
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.headingLevels.1	2
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.headingLevels.2	3
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.headingLevels.3	4
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.headingLevels.4	5
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.headingLevels.5	6
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.imageEntryTypeUid	null
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.imageFieldUid	null
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.imageMode	"img"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.js	null
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.jsFile	null
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.options.__assoc__.0.0	"code"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.options.__assoc__.0.1.__assoc__.0.0	"indentSequence"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.options.__assoc__.0.1.__assoc__.0.1	"  "
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.options.__assoc__.1.0	"htmlSupport"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.options.__assoc__.1.1.__assoc__.0.0	"allow"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.options.__assoc__.1.1.__assoc__.0.1.0.__assoc__.0.0	"attributes"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.options.__assoc__.1.1.__assoc__.0.1.0.__assoc__.0.1	true
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.options.__assoc__.1.1.__assoc__.0.1.0.__assoc__.1.0	"classes"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.options.__assoc__.1.1.__assoc__.0.1.0.__assoc__.1.1	true
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.options.__assoc__.1.1.__assoc__.0.1.0.__assoc__.2.0	"styles"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.options.__assoc__.1.1.__assoc__.0.1.0.__assoc__.2.1	true
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.parseEmbeds	false
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.purifierConfig	null
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.purifyHtml	true
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.showUnpermittedFiles	false
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.showUnpermittedVolumes	false
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.showWordCount	false
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.sourceEditingGroups.0	"__ADMINS__"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.toolbar.0	"sourceEditing"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.toolbar.1	"|"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.toolbar.2	"heading"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.toolbar.3	"|"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.toolbar.4	"blockQuote"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.toolbar.5	"codeBlock"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.toolbar.6	"bold"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.toolbar.7	"italic"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.toolbar.8	"strikethrough"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.toolbar.9	"bulletedList"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.toolbar.10	"numberedList"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.toolbar.11	"insertImage"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.toolbar.12	"link"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.settings.wordLimit	null
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.tip	null
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.translationKeyFormat	null
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.translationMethod	"site"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.type	"craft\\\\ckeditor\\\\Field"
fields.c430001c-4bfc-4154-9e13-f5ada3b4a22d.warning	null
fields.f8a590d0-db30-4e06-9d6d-6cfd7613147e.columnSuffix	"uwgsrdeu"
fields.f8a590d0-db30-4e06-9d6d-6cfd7613147e.handle	"hideTitle"
fields.f8a590d0-db30-4e06-9d6d-6cfd7613147e.instructions	null
fields.f8a590d0-db30-4e06-9d6d-6cfd7613147e.name	"Hide Title"
fields.f8a590d0-db30-4e06-9d6d-6cfd7613147e.searchable	false
fields.f8a590d0-db30-4e06-9d6d-6cfd7613147e.settings.default	false
fields.f8a590d0-db30-4e06-9d6d-6cfd7613147e.settings.offLabel	"show"
fields.f8a590d0-db30-4e06-9d6d-6cfd7613147e.settings.onLabel	"hide"
fields.f8a590d0-db30-4e06-9d6d-6cfd7613147e.settings.showLabelsInCards	false
fields.f8a590d0-db30-4e06-9d6d-6cfd7613147e.tip	null
fields.f8a590d0-db30-4e06-9d6d-6cfd7613147e.translationKeyFormat	null
fields.f8a590d0-db30-4e06-9d6d-6cfd7613147e.translationMethod	"none"
fields.f8a590d0-db30-4e06-9d6d-6cfd7613147e.type	"craft\\\\fields\\\\Lightswitch"
fields.f8a590d0-db30-4e06-9d6d-6cfd7613147e.warning	null
meta.__names__.aee57b4f-2623-44fc-af2b-c670f6e1babe	"Site information"
meta.__names__.cec04a25-43ba-4f4c-81bd-b71f48731b5a	"Public Schema"
meta.__names__.5548ce5c-5ad4-494e-93be-8ff129618d20	"Text"
meta.__names__.8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d	"Pages"
meta.__names__.075467b0-0dee-453c-9df0-0de6d2443cf8	"Homepage"
meta.__names__.1a35bfab-6a39-4c03-b273-2d5e3151c335	"Rubin Telescope Education and Public Outreach"
meta.__names__.2c2e1c6a-eb4d-44f1-9a43-8d79b326f354	"ES"
meta.__names__.547128fa-4529-4483-9968-66425996b69f	"EN"
\.


--
-- Data for Name: queue; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.queue (id, channel, job, description, "timePushed", ttr, delay, priority, "dateReserved", "timeUpdated", progress, "progressLabel", attempt, fail, "dateFailed", error) FROM stdin;
\.


--
-- Data for Name: recoverycodes; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.recoverycodes (id, "userId", "recoveryCodes", "dateCreated", "dateUpdated") FROM stdin;
\.


--
-- Data for Name: relations; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.relations (id, "fieldId", "sourceId", "sourceSiteId", "targetId", "sortOrder", "dateCreated", "dateUpdated", uid) FROM stdin;
\.


--
-- Data for Name: resourcepaths; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.resourcepaths (hash, path) FROM stdin;
\.


--
-- Data for Name: revisions; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.revisions (id, "canonicalId", "creatorId", num, notes) FROM stdin;
1	2	\N	1	\N
2	2	\N	2	\N
3	2	\N	3	\N
4	2	\N	4	\N
5	2	1	5	Applied “Draft 1”
6	14	1	1	\N
7	17	1	1	
8	17	1	2	Applied “Draft 1”
9	26	1	1	\N
10	2	1	6	\N
11	14	1	2	\N
12	2	\N	7	\N
13	14	\N	3	\N
14	2	\N	8	\N
15	14	\N	4	\N
16	2	\N	9	\N
17	14	\N	5	\N
18	2	\N	10	\N
19	14	\N	6	\N
20	2	\N	11	\N
21	14	\N	7	\N
22	2	\N	12	\N
23	14	\N	8	\N
24	2	\N	13	\N
25	14	\N	9	\N
26	2	\N	14	\N
27	14	\N	10	\N
28	2	\N	15	\N
29	14	\N	11	\N
30	2	\N	16	\N
31	14	\N	12	\N
32	2	\N	17	\N
33	14	\N	13	\N
34	2	\N	18	\N
35	14	\N	14	\N
36	2	1	19	\N
37	14	1	15	\N
38	2	1	20	\N
39	14	1	16	\N
40	2	1	21	\N
41	14	1	17	\N
42	2	1	22	\N
43	14	1	18	\N
\.


--
-- Data for Name: searchindex; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.searchindex ("elementId", attribute, "fieldId", "siteId", keywords, keywords_vector) FROM stdin;
17	slug	0	1	 test page 	'page' 'test'
17	title	0	1	 test page 	'page' 'test'
17	slug	0	2	 test page 	'page' 'test'
17	title	0	2	 test page 	'page' 'test'
26	slug	0	1		
26	field	7	1	 test page text content block 	'block' 'content' 'page' 'test' 'text'
1	username	0	1	 example 	'example'
1	firstname	0	1		
1	lastname	0	1		
1	fullname	0	1		
1	email	0	1	 epo lsst org 	'epo' 'lsst' 'org'
1	slug	0	1		
26	slug	0	2		
26	field	7	2	 test page text content block 	'block' 'content' 'page' 'test' 'text'
14	slug	0	1		
14	field	7	1	 homepage text content block 	'block' 'content' 'homepage' 'text'
14	slug	0	2		
14	field	7	2	 homepage text content block 	'block' 'content' 'homepage' 'text'
29	slug	0	1	 ascending 	'ascending'
29	title	0	1	 ascending 	'ascending'
29	slug	0	2	 ascending 	'ascending'
29	title	0	2	 ascending 	'ascending'
30	slug	0	1	 descending 	'descending'
30	title	0	1	 descending 	'descending'
30	slug	0	2	 descending 	'descending'
30	title	0	2	 descending 	'descending'
34	slug	0	1		
34	field	7	1	 homepage text content block 	'block' 'content' 'homepage' 'text'
34	slug	0	2		
34	field	7	2	 homepage text content block 	'block' 'content' 'homepage' 'text'
36	slug	0	1		
36	field	7	1	 homepage text content block 	'block' 'content' 'homepage' 'text'
36	slug	0	2		
36	field	7	2	 homepage text content block 	'block' 'content' 'homepage' 'text'
38	slug	0	1		
38	field	7	1	 homepage text content block 	'block' 'content' 'homepage' 'text'
38	slug	0	2		
38	field	7	2	 homepage text content block 	'block' 'content' 'homepage' 'text'
40	slug	0	1		
40	field	7	1	 homepage text content block 	'block' 'content' 'homepage' 'text'
40	slug	0	2		
40	field	7	2	 homepage text content block 	'block' 'content' 'homepage' 'text'
42	slug	0	1		
42	field	7	1	 homepage text content block 	'block' 'content' 'homepage' 'text'
42	slug	0	2		
42	field	7	2	 homepage text content block 	'block' 'content' 'homepage' 'text'
44	slug	0	1		
44	field	7	1	 homepage text content block 	'block' 'content' 'homepage' 'text'
44	slug	0	2		
44	field	7	2	 homepage text content block 	'block' 'content' 'homepage' 'text'
46	slug	0	1		
46	field	7	1	 homepage text content block 	'block' 'content' 'homepage' 'text'
46	slug	0	2		
46	field	7	2	 homepage text content block 	'block' 'content' 'homepage' 'text'
48	slug	0	1		
48	field	7	1	 homepage text content block 	'block' 'content' 'homepage' 'text'
48	slug	0	2		
48	field	7	2	 homepage text content block 	'block' 'content' 'homepage' 'text'
50	slug	0	1		
50	field	7	1	 homepage text content block 	'block' 'content' 'homepage' 'text'
50	slug	0	2		
50	field	7	2	 homepage text content block 	'block' 'content' 'homepage' 'text'
52	slug	0	1		
52	field	7	1	 homepage text content block 	'block' 'content' 'homepage' 'text'
52	slug	0	2		
52	field	7	2	 homepage text content block 	'block' 'content' 'homepage' 'text'
54	slug	0	1		
54	field	7	1	 homepage text content block 	'block' 'content' 'homepage' 'text'
54	slug	0	2		
54	field	7	2	 homepage text content block 	'block' 'content' 'homepage' 'text'
2	field	8	2		
56	slug	0	1		
56	field	7	1	 homepage text content block 	'block' 'content' 'homepage' 'text'
56	slug	0	2		
56	field	7	2	 homepage text content block 	'block' 'content' 'homepage' 'text'
2	field	8	1		
2	slug	0	1	 homepage 	'homepage'
2	title	0	1	 homepage 	'homepage'
2	slug	0	2	 homepage 	'homepage'
2	title	0	2	 homepage 	'homepage'
5	slug	0	1		
5	slug	0	2		
\.


--
-- Data for Name: searchindexqueue; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.searchindexqueue (id, "elementId", "siteId", reserved) FROM stdin;
\.


--
-- Data for Name: searchindexqueue_fields; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.searchindexqueue_fields ("jobId", "fieldHandle") FROM stdin;
\.


--
-- Data for Name: sections; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.sections (id, "structureId", name, handle, type, "enableVersioning", "propagationMethod", "defaultPlacement", "previewTargets", "dateCreated", "dateUpdated", "dateDeleted", uid, "maxAuthors", "minAuthors") FROM stdin;
1	\N	Homepage	homepage	single	t	all	end	[{"label": "Primary entry page", "refresh": "1", "urlFormat": "@previewUrlFormat"}]	2023-03-09 23:07:39	2023-03-09 23:07:39	\N	075467b0-0dee-453c-9df0-0de6d2443cf8	1	1
2	1	Pages	pages	structure	t	all	end	[{"label": "Primary entry page", "refresh": "1", "urlFormat": "@previewUrlFormat"}]	2023-03-09 23:07:39	2023-03-09 23:07:39	\N	8dc1c6cb-eb37-4ad7-b9c8-7d0891fcd42d	1	1
\.


--
-- Data for Name: sections_entrytypes; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.sections_entrytypes ("sectionId", "typeId", "sortOrder", name, handle, description) FROM stdin;
1	1	1	\N	\N	\N
2	3	1	\N	\N	\N
2	2	2	\N	\N	\N
\.


--
-- Data for Name: sections_sites; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.sections_sites (id, "sectionId", "siteId", "hasUrls", "uriFormat", template, "enabledByDefault", "dateCreated", "dateUpdated", uid) FROM stdin;
1	1	2	t	es	\N	t	2023-03-09 23:07:39	2023-03-09 23:07:39	4d05c824-febc-4122-82d7-d6bc7ac9687b
2	1	1	t	__home__	\N	t	2023-03-09 23:07:39	2023-03-09 23:07:39	e2ef062c-3b84-4726-b932-7d093fb28014
3	2	2	t	{parent ? parent.uri : 'es'}/{slug}	\N	t	2023-03-09 23:07:39	2023-03-09 23:07:39	155a9795-7198-4cef-997d-f9fd6ba4d3e1
4	2	1	t	{parent.uri}/{slug}	\N	t	2023-03-09 23:07:39	2023-03-09 23:07:39	a7db91ea-2e37-4d16-93dc-d29010abc7d6
\.


--
-- Data for Name: sequences; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.sequences (name, next) FROM stdin;
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.sessions (id, "userId", token, "dateCreated", "dateUpdated", uid) FROM stdin;
1	1	WbaeRJlIT3OMUgLuah8Bvpy3D84U5ZLNdMj2_a1CXepSsJQHRZsfbd350tXPREhFKpNjy8YDXwVeiSehCQQyea7oDX4cDy_5t-_z	2023-03-08 19:30:17	2023-03-08 19:34:33	9fa4d723-52fc-47dc-ab14-5e736603b293
2	1	gr7EoLKvsj7avtPNQl_Qpb2Oy6lEWjESQ9kHrJGK7cp9c-JD8vAPolxysw9BHDg8Jk7gb0N-EcIgEiIy7nJ7LJMkMzojKVg2W-Vm	2023-03-09 23:08:57	2023-03-09 23:44:25	77416034-9160-4c0e-823b-2b6d0d3dcd7f
3	1	gkd8sWVvXub26cwqPFwjSYqX85jB3lxi6gSCbapa2qoMzWUP6W5bAeFKP40aWhROihbq47XWfnwyfDgEuRjhBt-9IRgSL2KoJ54D	2023-03-20 23:11:43	2023-03-20 23:23:07	02df140c-736d-40d5-8832-eff3582df876
4	1	v3fNRrnIw067XCOMoNijAzZGbQ2FI2zrH0f26ikgr6YnS0XRQzr38t11e1h_9WTZCxczTWtHiggJGEc2pwoy4a75mKjjQaKEEA_U	2023-03-23 16:56:37	2023-03-23 17:10:08	3f6da945-aec7-4679-8d06-a8f5f70101be
\.


--
-- Data for Name: shunnedmessages; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.shunnedmessages (id, "userId", message, "expiryDate", "dateCreated", "dateUpdated", uid) FROM stdin;
\.


--
-- Data for Name: sitegroups; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.sitegroups (id, name, "dateCreated", "dateUpdated", "dateDeleted", uid) FROM stdin;
1	Rubin Telescope Education and Public Outreach	2023-03-08 19:30:16	2023-03-08 19:30:16	\N	1a35bfab-6a39-4c03-b273-2d5e3151c335
2	EN	2023-03-08 19:30:16	2023-03-09 23:07:38	2023-03-09 23:07:38	fbb2b015-7620-40c3-918b-b9c838d4e7f6
\.


--
-- Data for Name: sites; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.sites (id, "groupId", "primary", enabled, name, handle, language, "hasUrls", "baseUrl", "sortOrder", "dateCreated", "dateUpdated", "dateDeleted", uid) FROM stdin;
3	2	f	true	EN	default	en-US	t	@webBaseUrl	1	2023-03-08 19:30:16	2023-03-09 23:07:38	2023-03-09 23:07:38	1b52babf-b56d-40cf-a742-c2f8dda0db4f
1	1	t	1	EN	default	en-US	t	@webBaseUrl	1	2023-03-08 19:30:16	2023-03-23 17:02:14	\N	547128fa-4529-4483-9968-66425996b69f
2	1	f	1	ES	es	es	t	@webBaseUrl	2	2023-03-08 19:30:16	2023-03-23 17:02:14	\N	2c2e1c6a-eb4d-44f1-9a43-8d79b326f354
\.


--
-- Data for Name: sso_identities; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.sso_identities (provider, "identityId", "userId", "dateCreated", "dateUpdated") FROM stdin;
\.


--
-- Data for Name: structureelements; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.structureelements (id, "structureId", "elementId", root, lft, rgt, level, "dateCreated", "dateUpdated", uid) FROM stdin;
34	21	29	33	2	3	1	2023-03-09 23:28:13	2023-03-09 23:28:13	6ad684f7-9d53-4607-8468-d1573910c7d3
1	4	\N	1	1	2	0	2023-03-09 23:18:19	2023-03-09 23:18:22	c52d7b11-0ba5-4667-8b1f-877c26346738
33	21	\N	33	1	6	0	2023-03-09 23:28:13	2023-03-09 23:28:38	283a1856-61e2-40ac-bd60-4361ef95015c
35	21	30	33	4	5	1	2023-03-09 23:28:38	2023-03-09 23:28:38	15835e56-d638-4192-8fe1-1ed49f33b67d
3	5	\N	3	1	2	0	2023-03-09 23:18:22	2023-03-09 23:18:23	55f1e455-0554-4dd3-8403-862f2e6f105e
36	22	\N	36	1	4	0	2023-03-09 23:35:42	2023-03-09 23:35:42	793c7d55-a50d-414b-888e-a3a54a926be0
37	22	32	36	2	3	1	2023-03-09 23:35:42	2023-03-09 23:35:42	53e9eb1a-ec73-498a-8537-412acece5814
5	6	\N	5	1	2	0	2023-03-09 23:18:23	2023-03-09 23:18:25	1af658d6-5055-4db5-b8a5-e533379edad7
7	7	\N	7	1	2	0	2023-03-09 23:18:25	2023-03-09 23:18:28	e3377c1c-abab-45fc-89ee-b7337f6613f3
11	9	\N	11	1	4	0	2023-03-09 23:18:33	2023-03-09 23:18:33	849bdc2f-4af5-49b3-9ed3-4d288318fa87
12	9	14	11	2	3	1	2023-03-09 23:18:33	2023-03-09 23:18:33	9c047a5f-ead4-4d18-b198-1b49e3f63ffd
13	10	\N	13	1	4	0	2023-03-09 23:18:34	2023-03-09 23:18:34	48d701a4-cadd-4c2d-a863-d130ede068b6
14	10	16	13	2	3	1	2023-03-09 23:18:34	2023-03-09 23:18:34	f92338cd-d2d1-4e25-96d7-48eb555be73c
15	1	\N	15	1	4	0	2023-03-09 23:18:39	2023-03-09 23:18:39	6efb1318-f933-4763-97e7-11358d0a0830
16	1	17	15	2	3	1	2023-03-09 23:18:39	2023-03-09 23:18:39	1f5130f7-52de-4811-ad4e-40c14631f1ac
17	13	\N	17	1	2	0	2023-03-09 23:19:24	2023-03-09 23:19:28	806cceae-16ae-464b-89c4-d15ec94b91cc
19	14	\N	19	1	2	0	2023-03-09 23:19:28	2023-03-09 23:19:31	5b2707ac-a99d-4209-9637-8a12786b1c33
21	15	\N	21	1	2	0	2023-03-09 23:19:31	2023-03-09 23:19:34	2914ad4c-9ead-414b-8985-05ac3684548b
23	16	\N	23	1	2	0	2023-03-09 23:19:34	2023-03-09 23:19:39	30f18e43-d422-4c20-a642-0cb36cd7f8ff
25	17	\N	25	1	2	0	2023-03-09 23:19:39	2023-03-09 23:19:41	b401ddb9-f975-4586-adac-902cd9a88cbd
29	19	\N	29	1	4	0	2023-03-09 23:19:49	2023-03-09 23:19:49	f7bb27ce-5e2d-4a39-bb12-e5fe4b770e26
30	19	26	29	2	3	1	2023-03-09 23:19:49	2023-03-09 23:19:49	69fcbae4-540f-435d-838d-c9deadbce000
31	20	\N	31	1	4	0	2023-03-09 23:19:50	2023-03-09 23:19:50	45d54d44-2630-4f75-b6b3-a15cd104ee2f
32	20	28	31	2	3	1	2023-03-09 23:19:50	2023-03-09 23:19:50	3e3eb753-56a4-46c1-8917-7a319037e0de
38	23	\N	38	1	4	0	2023-03-20 23:11:45	2023-03-20 23:11:45	3333f015-a1aa-4347-bf5e-be98712cb055
39	23	34	38	2	3	1	2023-03-20 23:11:45	2023-03-20 23:11:45	7fbdd42a-ac25-4f20-9823-d517aca9155b
40	24	\N	40	1	4	0	2023-03-20 23:11:45	2023-03-20 23:11:45	2a8f5c37-683e-45a9-af7a-0e8e07a4c348
41	24	36	40	2	3	1	2023-03-20 23:11:45	2023-03-20 23:11:45	7894120d-a622-4e39-91e3-81187df7e6f1
42	25	\N	42	1	4	0	2023-03-20 23:11:45	2023-03-20 23:11:45	557aeb55-8a58-4f85-8c3b-650caac0e6dc
43	25	38	42	2	3	1	2023-03-20 23:11:45	2023-03-20 23:11:45	e88aae29-9777-422d-a080-4defe993422f
44	26	\N	44	1	4	0	2023-03-20 23:11:45	2023-03-20 23:11:45	459794fc-78e9-4701-a842-d48709809b5c
45	26	40	44	2	3	1	2023-03-20 23:11:45	2023-03-20 23:11:45	18ec6ee3-2a69-474c-a091-861f92bff7c9
46	27	\N	46	1	4	0	2023-03-23 16:56:38	2023-03-23 16:56:38	bedc64fe-4c6d-49c9-ba64-35cb7be12f50
47	27	42	46	2	3	1	2023-03-23 16:56:38	2023-03-23 16:56:38	cab7bc34-fb4a-43fb-9b38-d225a68518f8
48	28	\N	48	1	4	0	2023-03-23 16:56:38	2023-03-23 16:56:38	2bcbfebf-b5cc-419f-93a2-a53d5aba04e5
49	28	44	48	2	3	1	2023-03-23 16:56:38	2023-03-23 16:56:38	7d05b61a-1867-4cd0-a9e6-4a7e3f6534cf
50	29	\N	50	1	4	0	2023-03-23 16:56:38	2023-03-23 16:56:38	98d85e02-ed5b-4399-bb3e-5b26dd729f57
51	29	46	50	2	3	1	2023-03-23 16:56:38	2023-03-23 16:56:38	b62a1589-2937-41c7-9c64-52fe867c7d25
52	30	\N	52	1	4	0	2023-03-23 16:56:38	2023-03-23 16:56:38	8ffbf206-c3cf-4e3c-8e32-15e0065c79e9
53	30	48	52	2	3	1	2023-03-23 16:56:38	2023-03-23 16:56:38	8aa365e5-692f-49d2-b59f-d1b6f9102f86
54	31	\N	54	1	4	0	2023-03-23 16:56:38	2023-03-23 16:56:38	c2df9370-a807-4e5c-ae2f-abaecc5b0adf
55	31	50	54	2	3	1	2023-03-23 16:56:38	2023-03-23 16:56:38	cc9b3555-6b07-40f0-97db-02e9fbbef316
56	32	\N	56	1	4	0	2023-03-23 16:56:38	2023-03-23 16:56:38	6c82dc21-5698-4f74-9973-172fe4e095ec
57	32	52	56	2	3	1	2023-03-23 16:56:38	2023-03-23 16:56:38	da70e31b-0823-4ebe-a6b6-cc9e3d6d3819
58	33	\N	58	1	4	0	2023-03-23 16:56:38	2023-03-23 16:56:38	f144e438-9e49-4dfe-bf61-d935a74b5af4
59	33	54	58	2	3	1	2023-03-23 16:56:38	2023-03-23 16:56:38	5d737517-a349-43b9-8fa0-1be24469403f
60	34	\N	60	1	4	0	2023-03-23 16:56:38	2023-03-23 16:56:38	855e583a-6286-43fc-8123-0db75d4fe42c
61	34	56	60	2	3	1	2023-03-23 16:56:38	2023-03-23 16:56:38	49750f36-bbd2-4a96-be6d-67418e437ccc
62	35	\N	62	1	4	0	2023-03-23 17:02:15	2023-03-23 17:02:15	567851bc-130e-4c52-99b1-004a7a93be67
63	35	58	62	2	3	1	2023-03-23 17:02:15	2023-03-23 17:02:15	edf37151-32ef-4f4a-96eb-b23a05941499
64	36	\N	64	1	4	0	2023-03-23 17:02:15	2023-03-23 17:02:15	dbb1a7f3-21c3-4189-908d-7f091714b5a2
65	36	60	64	2	3	1	2023-03-23 17:02:15	2023-03-23 17:02:15	058632ad-2bf7-4219-b9b9-73a1fb46b084
66	37	\N	66	1	4	0	2023-03-23 17:02:15	2023-03-23 17:02:15	74c678f2-7e83-48c0-accd-8ed6158af125
67	37	62	66	2	3	1	2023-03-23 17:02:15	2023-03-23 17:02:15	c616e658-479b-4ed6-8d95-7683aad69f17
68	38	\N	68	1	4	0	2023-03-23 17:02:15	2023-03-23 17:02:15	9a299022-75cf-41e7-b031-3a654a96a14c
69	38	64	68	2	3	1	2023-03-23 17:02:15	2023-03-23 17:02:15	89c1e3f4-6556-4d77-9b93-41dcc5e95534
\.


--
-- Data for Name: structures; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.structures (id, "maxLevels", "dateCreated", "dateUpdated", "dateDeleted", uid) FROM stdin;
1	\N	2023-03-09 23:07:39	2023-03-09 23:07:39	\N	5b7458fb-60ad-473e-83f1-ecb060883cc4
2	\N	2023-03-09 23:18:18	2023-03-09 23:18:18	2023-03-09 23:18:19	1bdd639e-63bc-451a-bf3d-16eff6a8eebf
3	\N	2023-03-09 23:18:18	2023-03-09 23:18:18	2023-03-09 23:18:19	2004b2ff-a6fe-45e4-8d80-1b640cb54859
4	\N	2023-03-09 23:18:19	2023-03-09 23:18:19	2023-03-09 23:18:22	eaca5984-cdb1-4a1c-ae38-23fe6a2f2d8f
5	\N	2023-03-09 23:18:22	2023-03-09 23:18:22	2023-03-09 23:18:23	aa9fe73e-7632-44d7-90f4-bdf63bbab217
6	\N	2023-03-09 23:18:23	2023-03-09 23:18:23	2023-03-09 23:18:25	3d55a260-78a3-49dd-8f88-4a97ae785d45
7	\N	2023-03-09 23:18:25	2023-03-09 23:18:25	2023-03-09 23:18:28	faa30c70-ad84-4801-a641-964f51439c86
9	\N	2023-03-09 23:18:33	2023-03-09 23:18:33	\N	638338c8-d40d-4ccf-b869-33657b2b7ac8
10	\N	2023-03-09 23:18:34	2023-03-09 23:18:34	2023-03-09 23:18:34	44d433c6-bd64-413b-ad18-9a34f8961d61
11	\N	2023-03-09 23:19:24	2023-03-09 23:19:24	2023-03-09 23:19:24	49bf66fc-ee6a-46f8-bc93-3744b163bfc4
12	\N	2023-03-09 23:19:24	2023-03-09 23:19:24	2023-03-09 23:19:24	11903953-b601-4358-8ba5-02153f62ca84
13	\N	2023-03-09 23:19:24	2023-03-09 23:19:24	2023-03-09 23:19:28	a430f1cd-4d0f-48d6-9f04-f657b4388669
14	\N	2023-03-09 23:19:28	2023-03-09 23:19:28	2023-03-09 23:19:31	b19be1a1-9c7d-48c7-8ab5-ae18b7a54d4c
15	\N	2023-03-09 23:19:31	2023-03-09 23:19:31	2023-03-09 23:19:34	d9a80fd7-aa4b-4e6e-8366-aee44dd5c865
16	\N	2023-03-09 23:19:34	2023-03-09 23:19:34	2023-03-09 23:19:39	a7000589-3e29-444e-8e64-6b0e7cbcd8b8
17	\N	2023-03-09 23:19:39	2023-03-09 23:19:39	2023-03-09 23:19:41	a7c1b51c-f43d-498d-8c77-cb3bdded48ff
19	\N	2023-03-09 23:19:49	2023-03-09 23:19:49	\N	a05aef80-52ad-4a36-b6a4-00c94831cc9d
20	\N	2023-03-09 23:19:50	2023-03-09 23:19:50	2023-03-09 23:19:50	733b6959-9edf-484c-9f23-c7c9df1f3b19
21	\N	2023-03-09 23:28:07	2023-03-09 23:28:07	\N	41535823-ff5a-4d78-a1ea-ba40eb9521ae
22	\N	2023-03-09 23:35:42	2023-03-09 23:35:42	2023-03-09 23:35:42	aff4d02e-f837-42cd-bbdf-25978d6f55dd
23	\N	2023-03-20 23:11:45	2023-03-20 23:11:45	2023-03-20 23:11:45	4f8e82f3-daa9-4c6f-9acc-bdd5fbf0e5fe
24	\N	2023-03-20 23:11:45	2023-03-20 23:11:45	2023-03-20 23:11:45	bcf84559-5239-4eb5-9b0e-14d87c46e457
25	\N	2023-03-20 23:11:45	2023-03-20 23:11:45	2023-03-20 23:11:45	2efbbfdf-6baf-4869-bfcc-492625539352
26	\N	2023-03-20 23:11:45	2023-03-20 23:11:45	2023-03-20 23:11:45	9ed59a37-0a07-4825-b9f3-da1a9bd03d19
27	\N	2023-03-23 16:56:38	2023-03-23 16:56:38	2023-03-23 16:56:38	93e58b34-e504-451c-a2c0-ea9b6c06f797
28	\N	2023-03-23 16:56:38	2023-03-23 16:56:38	2023-03-23 16:56:38	53b10cb2-6559-4c7a-959a-c67d82eba284
29	\N	2023-03-23 16:56:38	2023-03-23 16:56:38	2023-03-23 16:56:38	7fb89203-deac-479c-b3d3-172106a2a068
30	\N	2023-03-23 16:56:38	2023-03-23 16:56:38	2023-03-23 16:56:38	489ddb77-4cce-4e71-bc9e-c6b22c67b98b
31	\N	2023-03-23 16:56:38	2023-03-23 16:56:38	2023-03-23 16:56:38	f4ecfdda-de92-4d42-8742-0af4135abcc0
32	\N	2023-03-23 16:56:38	2023-03-23 16:56:38	2023-03-23 16:56:38	8c91da8c-000f-4b23-bdc0-849f0ba90e87
33	\N	2023-03-23 16:56:38	2023-03-23 16:56:38	2023-03-23 16:56:38	3dcf0385-11ba-4576-ad3b-52d30529459a
34	\N	2023-03-23 16:56:38	2023-03-23 16:56:38	2023-03-23 16:56:38	674586e1-edaf-4692-b3fb-5ff8cd7233e4
35	\N	2023-03-23 17:02:15	2023-03-23 17:02:15	2023-03-23 17:02:15	602b6bde-229c-4154-91de-f0dcd4f389a0
36	\N	2023-03-23 17:02:15	2023-03-23 17:02:15	2023-03-23 17:02:15	47079e20-227a-40d2-9c36-2da794c80512
37	\N	2023-03-23 17:02:15	2023-03-23 17:02:15	2023-03-23 17:02:15	fb8920ee-cc82-4d4c-bff1-ae92ffbedda2
38	\N	2023-03-23 17:02:15	2023-03-23 17:02:15	2023-03-23 17:02:15	f3d17b6b-7b19-4377-b579-43ce76b31020
\.


--
-- Data for Name: systemmessages; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.systemmessages (id, language, key, subject, body, "dateCreated", "dateUpdated", uid) FROM stdin;
\.


--
-- Data for Name: taggroups; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.taggroups (id, name, handle, "fieldLayoutId", "dateCreated", "dateUpdated", "dateDeleted", uid) FROM stdin;
\.


--
-- Data for Name: tags; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.tags (id, "groupId", "deletedWithGroup", "dateCreated", "dateUpdated") FROM stdin;
\.


--
-- Data for Name: tokens; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.tokens (id, token, route, "usageLimit", "usageCount", "expiryDate", "dateCreated", "dateUpdated", uid) FROM stdin;
\.


--
-- Data for Name: usergroups; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.usergroups (id, name, handle, description, "dateCreated", "dateUpdated", uid) FROM stdin;
\.


--
-- Data for Name: usergroups_users; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.usergroups_users (id, "groupId", "userId", "dateCreated", "dateUpdated", uid) FROM stdin;
\.


--
-- Data for Name: userpermissions; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.userpermissions (id, name, "dateCreated", "dateUpdated", uid) FROM stdin;
\.


--
-- Data for Name: userpermissions_usergroups; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.userpermissions_usergroups (id, "permissionId", "groupId", "dateCreated", "dateUpdated", uid) FROM stdin;
\.


--
-- Data for Name: userpermissions_users; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.userpermissions_users (id, "permissionId", "userId", "dateCreated", "dateUpdated", uid) FROM stdin;
\.


--
-- Data for Name: userpreferences; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.userpreferences ("userId", preferences) FROM stdin;
1	{"language": "en-US"}
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.users (id, username, "photoId", "firstName", "lastName", email, password, admin, locked, suspended, pending, "lastLoginDate", "lastLoginAttemptIp", "invalidLoginWindowStart", "invalidLoginCount", "lastInvalidLoginDate", "lockoutDate", "hasDashboard", "verificationCode", "verificationCodeIssuedDate", "unverifiedEmail", "passwordResetRequired", "lastPasswordChangeDate", "dateCreated", "dateUpdated", active, "fullName", "affiliatedSiteId") FROM stdin;
1	example	\N	\N	\N	epo@lsst.org	$2y$13$viwCIwk.GNV5zvz5LWCr/eF1YMm.qE6FoeAP7IuCvJmc2vLfjeDs2	t	f	f	f	2023-03-23 16:56:37	\N	\N	\N	\N	\N	t	\N	\N	\N	f	2023-03-08 19:30:17	2023-03-08 19:30:17	2023-03-23 16:56:37	t	\N	\N
\.


--
-- Data for Name: volumefolders; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.volumefolders (id, "parentId", "volumeId", name, path, "dateCreated", "dateUpdated", uid) FROM stdin;
\.


--
-- Data for Name: volumes; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.volumes (id, "fieldLayoutId", name, handle, "titleTranslationMethod", "titleTranslationKeyFormat", "sortOrder", "dateCreated", "dateUpdated", "dateDeleted", uid, fs, "transformFs", "transformSubpath", "altTranslationMethod", "altTranslationKeyFormat", subpath, "propagationMethod") FROM stdin;
\.


--
-- Data for Name: webauthn; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.webauthn (id, "userId", "credentialId", credential, "credentialName", "dateLastUsed", "dateCreated", "dateUpdated", uid) FROM stdin;
\.


--
-- Data for Name: widgets; Type: TABLE DATA; Schema: public; Owner: craft
--

COPY public.widgets (id, "userId", type, "sortOrder", colspan, settings, "dateCreated", "dateUpdated", uid) FROM stdin;
1	1	craft\\widgets\\RecentEntries	1	\N	{"limit": 10, "siteId": 3, "section": "*"}	2023-03-08 19:30:19	2023-03-08 19:30:19	0f162599-bc6b-4e37-873c-3f0a16e406ca
2	1	craft\\widgets\\CraftSupport	2	\N	[]	2023-03-08 19:30:19	2023-03-08 19:30:19	3eb4f124-b94a-4c53-b7e6-f72c9e66523b
3	1	craft\\widgets\\Updates	3	\N	[]	2023-03-08 19:30:19	2023-03-08 19:30:19	d7029583-9d78-4e2c-af99-c854c1d9d007
4	1	craft\\widgets\\Feed	4	\N	{"url": "https://craftcms.com/news.rss", "limit": 5, "title": "Craft News"}	2023-03-08 19:30:19	2023-03-08 19:30:19	547bd18e-35d6-4aa4-9180-1cb11d087ec3
\.


--
-- Name: announcements_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.announcements_id_seq', 1, false);


--
-- Name: assetindexdata_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.assetindexdata_id_seq', 1, false);


--
-- Name: assetindexingsessions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.assetindexingsessions_id_seq', 1, false);


--
-- Name: authenticator_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.authenticator_id_seq', 1, false);


--
-- Name: categorygroups_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.categorygroups_id_seq', 1, true);


--
-- Name: categorygroups_sites_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.categorygroups_sites_id_seq', 2, true);


--
-- Name: ckeditor_references_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.ckeditor_references_id_seq', 1, false);


--
-- Name: content_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.content_id_seq', 127, true);


--
-- Name: craftidtokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.craftidtokens_id_seq', 1, false);


--
-- Name: deprecationerrors_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.deprecationerrors_id_seq', 18, true);


--
-- Name: drafts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.drafts_id_seq', 5, true);


--
-- Name: elements_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.elements_id_seq', 64, true);


--
-- Name: elements_sites_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.elements_sites_id_seq', 127, true);


--
-- Name: entrytypes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.entrytypes_id_seq', 3, true);


--
-- Name: fieldlayouts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.fieldlayouts_id_seq', 6, true);


--
-- Name: fields_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.fields_id_seq', 9, true);


--
-- Name: globalsets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.globalsets_id_seq', 1, false);


--
-- Name: gqlschemas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.gqlschemas_id_seq', 1, true);


--
-- Name: gqltokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.gqltokens_id_seq', 1, true);


--
-- Name: imagetransformindex_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.imagetransformindex_id_seq', 1, false);


--
-- Name: imagetransforms_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.imagetransforms_id_seq', 1, false);


--
-- Name: info_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.info_id_seq', 1, false);


--
-- Name: migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.migrations_id_seq', 318, true);


--
-- Name: neoblockstructures_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.neoblockstructures_id_seq', 91, true);


--
-- Name: neoblocktypegroups_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.neoblocktypegroups_id_seq', 1, false);


--
-- Name: neoblocktypes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.neoblocktypes_id_seq', 1, true);


--
-- Name: plugins_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.plugins_id_seq', 7, true);


--
-- Name: queue_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.queue_id_seq', 204, true);


--
-- Name: recoverycodes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.recoverycodes_id_seq', 1, false);


--
-- Name: relations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.relations_id_seq', 1, false);


--
-- Name: revisions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.revisions_id_seq', 43, true);


--
-- Name: searchindexqueue_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.searchindexqueue_id_seq', 1, false);


--
-- Name: sections_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.sections_id_seq', 2, true);


--
-- Name: sections_sites_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.sections_sites_id_seq', 4, true);


--
-- Name: sessions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.sessions_id_seq', 4, true);


--
-- Name: shunnedmessages_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.shunnedmessages_id_seq', 1, false);


--
-- Name: sitegroups_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.sitegroups_id_seq', 2, true);


--
-- Name: sites_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.sites_id_seq', 3, true);


--
-- Name: structureelements_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.structureelements_id_seq', 69, true);


--
-- Name: structures_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.structures_id_seq', 38, true);


--
-- Name: systemmessages_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.systemmessages_id_seq', 1, false);


--
-- Name: taggroups_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.taggroups_id_seq', 1, false);


--
-- Name: tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.tokens_id_seq', 1, false);


--
-- Name: usergroups_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.usergroups_id_seq', 1, false);


--
-- Name: usergroups_users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.usergroups_users_id_seq', 1, false);


--
-- Name: userpermissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.userpermissions_id_seq', 1, false);


--
-- Name: userpermissions_usergroups_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.userpermissions_usergroups_id_seq', 1, false);


--
-- Name: userpermissions_users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.userpermissions_users_id_seq', 1, false);


--
-- Name: userpreferences_userId_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public."userpreferences_userId_seq"', 1, false);


--
-- Name: volumefolders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.volumefolders_id_seq', 1, false);


--
-- Name: volumes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.volumes_id_seq', 1, false);


--
-- Name: webauthn_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.webauthn_id_seq', 1, false);


--
-- Name: widgets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: craft
--

SELECT pg_catalog.setval('public.widgets_id_seq', 4, true);


--
-- Name: addresses addresses_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.addresses
    ADD CONSTRAINT addresses_pkey PRIMARY KEY (id);


--
-- Name: announcements announcements_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.announcements
    ADD CONSTRAINT announcements_pkey PRIMARY KEY (id);


--
-- Name: assetindexdata assetindexdata_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.assetindexdata
    ADD CONSTRAINT assetindexdata_pkey PRIMARY KEY (id);


--
-- Name: assetindexingsessions assetindexingsessions_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.assetindexingsessions
    ADD CONSTRAINT assetindexingsessions_pkey PRIMARY KEY (id);


--
-- Name: assets assets_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.assets
    ADD CONSTRAINT assets_pkey PRIMARY KEY (id);


--
-- Name: assets_sites assets_sites_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.assets_sites
    ADD CONSTRAINT assets_sites_pkey PRIMARY KEY ("assetId", "siteId");


--
-- Name: imagetransformindex assettransformindex_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.imagetransformindex
    ADD CONSTRAINT assettransformindex_pkey PRIMARY KEY (id);


--
-- Name: imagetransforms assettransforms_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.imagetransforms
    ADD CONSTRAINT assettransforms_pkey PRIMARY KEY (id);


--
-- Name: authenticator authenticator_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.authenticator
    ADD CONSTRAINT authenticator_pkey PRIMARY KEY (id);


--
-- Name: bulkopevents bulkopevents_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.bulkopevents
    ADD CONSTRAINT bulkopevents_pkey PRIMARY KEY (key, "senderClass", "eventName");


--
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id);


--
-- Name: categorygroups categorygroups_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.categorygroups
    ADD CONSTRAINT categorygroups_pkey PRIMARY KEY (id);


--
-- Name: categorygroups_sites categorygroups_sites_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.categorygroups_sites
    ADD CONSTRAINT categorygroups_sites_pkey PRIMARY KEY (id);


--
-- Name: changedattributes changedattributes_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.changedattributes
    ADD CONSTRAINT changedattributes_pkey PRIMARY KEY ("elementId", "siteId", attribute);


--
-- Name: changedfields changedfields_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.changedfields
    ADD CONSTRAINT changedfields_pkey PRIMARY KEY ("elementId", "siteId", "fieldId", "layoutElementUid");


--
-- Name: ckeditor_references ckeditor_references_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.ckeditor_references
    ADD CONSTRAINT ckeditor_references_pkey PRIMARY KEY (id);


--
-- Name: content content_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.content
    ADD CONSTRAINT content_pkey PRIMARY KEY (id);


--
-- Name: contentblocks contentblocks_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.contentblocks
    ADD CONSTRAINT contentblocks_pkey PRIMARY KEY (id);


--
-- Name: craftidtokens craftidtokens_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.craftidtokens
    ADD CONSTRAINT craftidtokens_pkey PRIMARY KEY (id);


--
-- Name: deprecationerrors deprecationerrors_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.deprecationerrors
    ADD CONSTRAINT deprecationerrors_pkey PRIMARY KEY (id);


--
-- Name: drafts drafts_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.drafts
    ADD CONSTRAINT drafts_pkey PRIMARY KEY (id);


--
-- Name: elementactivity elementactivity_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.elementactivity
    ADD CONSTRAINT elementactivity_pkey PRIMARY KEY ("elementId", "userId", type);


--
-- Name: elements_bulkops elements_bulkops_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.elements_bulkops
    ADD CONSTRAINT elements_bulkops_pkey PRIMARY KEY ("elementId", key);


--
-- Name: elements_owners elements_owners_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.elements_owners
    ADD CONSTRAINT elements_owners_pkey PRIMARY KEY ("elementId", "ownerId");


--
-- Name: elements elements_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.elements
    ADD CONSTRAINT elements_pkey PRIMARY KEY (id);


--
-- Name: elements_sites elements_sites_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.elements_sites
    ADD CONSTRAINT elements_sites_pkey PRIMARY KEY (id);


--
-- Name: entries_authors entries_authors_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.entries_authors
    ADD CONSTRAINT entries_authors_pkey PRIMARY KEY ("entryId", "authorId");


--
-- Name: entries entries_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.entries
    ADD CONSTRAINT entries_pkey PRIMARY KEY (id);


--
-- Name: entrytypes entrytypes_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.entrytypes
    ADD CONSTRAINT entrytypes_pkey PRIMARY KEY (id);


--
-- Name: fieldlayouts fieldlayouts_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.fieldlayouts
    ADD CONSTRAINT fieldlayouts_pkey PRIMARY KEY (id);


--
-- Name: fields fields_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.fields
    ADD CONSTRAINT fields_pkey PRIMARY KEY (id);


--
-- Name: globalsets globalsets_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.globalsets
    ADD CONSTRAINT globalsets_pkey PRIMARY KEY (id);


--
-- Name: gqlschemas gqlschemas_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.gqlschemas
    ADD CONSTRAINT gqlschemas_pkey PRIMARY KEY (id);


--
-- Name: gqltokens gqltokens_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.gqltokens
    ADD CONSTRAINT gqltokens_pkey PRIMARY KEY (id);


--
-- Name: info info_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.info
    ADD CONSTRAINT info_pkey PRIMARY KEY (id);


--
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- Name: neoblocks neoblocks_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.neoblocks
    ADD CONSTRAINT neoblocks_pkey PRIMARY KEY (id);


--
-- Name: neoblockstructures neoblockstructures_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.neoblockstructures
    ADD CONSTRAINT neoblockstructures_pkey PRIMARY KEY (id);


--
-- Name: neoblocktypegroups neoblocktypegroups_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.neoblocktypegroups
    ADD CONSTRAINT neoblocktypegroups_pkey PRIMARY KEY (id);


--
-- Name: neoblocktypes neoblocktypes_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.neoblocktypes
    ADD CONSTRAINT neoblocktypes_pkey PRIMARY KEY (id);


--
-- Name: oauth_access_tokens oauth_access_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.oauth_access_tokens
    ADD CONSTRAINT oauth_access_tokens_pkey PRIMARY KEY (id);


--
-- Name: oauth_auth_codes oauth_auth_codes_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.oauth_auth_codes
    ADD CONSTRAINT oauth_auth_codes_pkey PRIMARY KEY (id);


--
-- Name: oauth_clients oauth_clients_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.oauth_clients
    ADD CONSTRAINT oauth_clients_pkey PRIMARY KEY (id);


--
-- Name: oauth_refresh_tokens oauth_refresh_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.oauth_refresh_tokens
    ADD CONSTRAINT oauth_refresh_tokens_pkey PRIMARY KEY (id);


--
-- Name: searchindex pk_vniuwjguiogzdxkieliiqxqbjzkeqlkfubjp; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.searchindex
    ADD CONSTRAINT pk_vniuwjguiogzdxkieliiqxqbjzkeqlkfubjp PRIMARY KEY ("elementId", attribute, "fieldId", "siteId");


--
-- Name: plugins plugins_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.plugins
    ADD CONSTRAINT plugins_pkey PRIMARY KEY (id);


--
-- Name: projectconfig projectconfig_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.projectconfig
    ADD CONSTRAINT projectconfig_pkey PRIMARY KEY (path);


--
-- Name: queue queue_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.queue
    ADD CONSTRAINT queue_pkey PRIMARY KEY (id);


--
-- Name: recoverycodes recoverycodes_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.recoverycodes
    ADD CONSTRAINT recoverycodes_pkey PRIMARY KEY (id);


--
-- Name: relations relations_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.relations
    ADD CONSTRAINT relations_pkey PRIMARY KEY (id);


--
-- Name: resourcepaths resourcepaths_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.resourcepaths
    ADD CONSTRAINT resourcepaths_pkey PRIMARY KEY (hash);


--
-- Name: revisions revisions_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.revisions
    ADD CONSTRAINT revisions_pkey PRIMARY KEY (id);


--
-- Name: searchindexqueue_fields searchindexqueue_fields_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.searchindexqueue_fields
    ADD CONSTRAINT searchindexqueue_fields_pkey PRIMARY KEY ("jobId", "fieldHandle");


--
-- Name: searchindexqueue searchindexqueue_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.searchindexqueue
    ADD CONSTRAINT searchindexqueue_pkey PRIMARY KEY (id);


--
-- Name: sections_entrytypes sections_entrytypes_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.sections_entrytypes
    ADD CONSTRAINT sections_entrytypes_pkey PRIMARY KEY ("sectionId", "typeId");


--
-- Name: sections sections_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.sections
    ADD CONSTRAINT sections_pkey PRIMARY KEY (id);


--
-- Name: sections_sites sections_sites_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.sections_sites
    ADD CONSTRAINT sections_sites_pkey PRIMARY KEY (id);


--
-- Name: sequences sequences_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.sequences
    ADD CONSTRAINT sequences_pkey PRIMARY KEY (name);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: shunnedmessages shunnedmessages_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.shunnedmessages
    ADD CONSTRAINT shunnedmessages_pkey PRIMARY KEY (id);


--
-- Name: sitegroups sitegroups_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.sitegroups
    ADD CONSTRAINT sitegroups_pkey PRIMARY KEY (id);


--
-- Name: sites sites_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.sites
    ADD CONSTRAINT sites_pkey PRIMARY KEY (id);


--
-- Name: sso_identities sso_identities_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.sso_identities
    ADD CONSTRAINT sso_identities_pkey PRIMARY KEY (provider, "identityId", "userId");


--
-- Name: structureelements structureelements_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.structureelements
    ADD CONSTRAINT structureelements_pkey PRIMARY KEY (id);


--
-- Name: structures structures_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.structures
    ADD CONSTRAINT structures_pkey PRIMARY KEY (id);


--
-- Name: systemmessages systemmessages_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.systemmessages
    ADD CONSTRAINT systemmessages_pkey PRIMARY KEY (id);


--
-- Name: taggroups taggroups_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.taggroups
    ADD CONSTRAINT taggroups_pkey PRIMARY KEY (id);


--
-- Name: tags tags_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.tags
    ADD CONSTRAINT tags_pkey PRIMARY KEY (id);


--
-- Name: tokens tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.tokens
    ADD CONSTRAINT tokens_pkey PRIMARY KEY (id);


--
-- Name: usergroups usergroups_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.usergroups
    ADD CONSTRAINT usergroups_pkey PRIMARY KEY (id);


--
-- Name: usergroups_users usergroups_users_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.usergroups_users
    ADD CONSTRAINT usergroups_users_pkey PRIMARY KEY (id);


--
-- Name: userpermissions userpermissions_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.userpermissions
    ADD CONSTRAINT userpermissions_pkey PRIMARY KEY (id);


--
-- Name: userpermissions_usergroups userpermissions_usergroups_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.userpermissions_usergroups
    ADD CONSTRAINT userpermissions_usergroups_pkey PRIMARY KEY (id);


--
-- Name: userpermissions_users userpermissions_users_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.userpermissions_users
    ADD CONSTRAINT userpermissions_users_pkey PRIMARY KEY (id);


--
-- Name: userpreferences userpreferences_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.userpreferences
    ADD CONSTRAINT userpreferences_pkey PRIMARY KEY ("userId");


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: volumefolders volumefolders_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.volumefolders
    ADD CONSTRAINT volumefolders_pkey PRIMARY KEY (id);


--
-- Name: volumes volumes_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.volumes
    ADD CONSTRAINT volumes_pkey PRIMARY KEY (id);


--
-- Name: webauthn webauthn_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.webauthn
    ADD CONSTRAINT webauthn_pkey PRIMARY KEY (id);


--
-- Name: widgets widgets_pkey; Type: CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.widgets
    ADD CONSTRAINT widgets_pkey PRIMARY KEY (id);


--
-- Name: idx_afpukestkjrfanifhxrpqwajwupjixdkinch; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_afpukestkjrfanifhxrpqwajwupjixdkinch ON public.contentblocks USING btree ("fieldId");


--
-- Name: idx_ahphgoxedyycjhoyeqoijskrwupxhrdtqymm; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_ahphgoxedyycjhoyeqoijskrwupxhrdtqymm ON public.elements USING btree (archived, "dateDeleted", "draftId", "revisionId", "canonicalId");


--
-- Name: idx_albkympyzzslrnnemldbgkuilrgwcoscfbfx; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_albkympyzzslrnnemldbgkuilrgwcoscfbfx ON public.users USING btree (suspended);


--
-- Name: idx_andtknctnpwkhourguoxugfokepsdmxakgep; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_andtknctnpwkhourguoxugfokepsdmxakgep ON public.sections USING btree ("dateDeleted");


--
-- Name: idx_aysetvoavqtvoowjcefpgswpmyfzdrksoxbi; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_aysetvoavqtvoowjcefpgswpmyfzdrksoxbi ON public.volumes USING btree ("fieldLayoutId");


--
-- Name: idx_bahdwklmljlkbkpdcvjujtmenfohytejazfx; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_bahdwklmljlkbkpdcvjujtmenfohytejazfx ON public.userpermissions_users USING btree ("userId");


--
-- Name: idx_bdnqqrnbjeouzjvhgogvtgajchliaghvffrz; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_bdnqqrnbjeouzjvhgogvtgajchliaghvffrz ON public.oauth_clients USING btree (owner_type, owner_id);


--
-- Name: idx_bjokqwugatubbfrlrruubzofbufaqdggybyd; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_bjokqwugatubbfrlrruubzofbufaqdggybyd ON public.changedfields USING btree ("elementId", "siteId", "dateUpdated");


--
-- Name: idx_bjzzkupbvenzjeoanpqkkojhgipodsbhggaj; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_bjzzkupbvenzjeoanpqkkojhgipodsbhggaj ON public.queue USING btree (channel, fail, "timeUpdated", "timePushed");


--
-- Name: idx_bplkvseerranfoyeindpdzxhzqwnkissgoif; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_bplkvseerranfoyeindpdzxhzqwnkissgoif ON public.entries USING btree ("postDate");


--
-- Name: idx_brgxtjtxjdhsmuzjgfumcwgvnyzbubeboioi; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_brgxtjtxjdhsmuzjgfumcwgvnyzbubeboioi ON public.elements_sites USING btree (title, "siteId");


--
-- Name: idx_bspetcmdwzxiirmrwbqrppabejgyqelurffb; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_bspetcmdwzxiirmrwbqrppabejgyqelurffb ON public.structureelements USING btree (root);


--
-- Name: idx_byxxeckpjohwcvqsxxsdqdivybkqawqwkuys; Type: INDEX; Schema: public; Owner: craft
--

CREATE UNIQUE INDEX idx_byxxeckpjohwcvqsxxsdqdivybkqawqwkuys ON public.userpermissions_users USING btree ("permissionId", "userId");


--
-- Name: idx_cazqdwjiqucoetmcnowafqonibwwmdaxmhhy; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_cazqdwjiqucoetmcnowafqonibwwmdaxmhhy ON public.volumefolders USING btree ("volumeId");


--
-- Name: idx_cbfoghplzpigqelgdphtinlgaincmuubuedo; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_cbfoghplzpigqelgdphtinlgaincmuubuedo ON public.tokens USING btree ("expiryDate");


--
-- Name: idx_cctaasliynxfvtlozwtomqsxgarucyhnvjdp; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_cctaasliynxfvtlozwtomqsxgarucyhnvjdp ON public.changedattributes USING btree ("elementId", "siteId", "dateUpdated");


--
-- Name: idx_chlaqtxvyyuhagbcrkxbwwcyqxpvfesipdvd; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_chlaqtxvyyuhagbcrkxbwwcyqxpvfesipdvd ON public.users USING btree ("verificationCode");


--
-- Name: idx_ciklauopswtsmrndsvhzjqsmkkgcvqdffdqk; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_ciklauopswtsmrndsvhzjqsmkkgcvqdffdqk ON public.entries USING btree ("expiryDate");


--
-- Name: idx_clivfvkvtkguayrkdiajzzeyabbzdllceobi; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_clivfvkvtkguayrkdiajzzeyabbzdllceobi ON public.ckeditor_references USING btree ("targetId");


--
-- Name: idx_cobhwjqkzzdzlezwzuzldxoecpymgoiiyzgz; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_cobhwjqkzzdzlezwzuzldxoecpymgoiiyzgz ON public.elements USING btree (archived, "dateCreated");


--
-- Name: idx_cpxkquuvdmsfrqoydzfmxocklkjrjmwcbwmq; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_cpxkquuvdmsfrqoydzfmxocklkjrjmwcbwmq ON public.entries USING btree ("fieldId");


--
-- Name: idx_cvbnqtquviohgyheolranouhtiuvoecovozl; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_cvbnqtquviohgyheolranouhtiuvoecovozl ON public.queue USING btree (channel, fail, "timeUpdated", priority, id, "timePushed", delay);


--
-- Name: idx_czdparheosvlahwafuviyoycmnyuszgckuzm; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_czdparheosvlahwafuviyoycmnyuszgckuzm ON public.users USING btree (lower((username)::text));


--
-- Name: idx_dqghhxlskfyuqbdmcweufhiobpgxyfxcztuh; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_dqghhxlskfyuqbdmcweufhiobpgxyfxcztuh ON public.searchindex USING btree (keywords);


--
-- Name: idx_dtbivswrbtzotuceytyxfnikgykfuszryblm; Type: INDEX; Schema: public; Owner: craft
--

CREATE UNIQUE INDEX idx_dtbivswrbtzotuceytyxfnikgykfuszryblm ON public.migrations USING btree (track, name);


--
-- Name: idx_dukqfsryeqyltqahysgceoscymcozkwbutri; Type: INDEX; Schema: public; Owner: craft
--

CREATE UNIQUE INDEX idx_dukqfsryeqyltqahysgceoscymcozkwbutri ON public.elements_sites USING btree ("elementId", "siteId");


--
-- Name: idx_ebfwoacyiskvdursrjffbooumoxdsmyzrehf; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_ebfwoacyiskvdursrjffbooumoxdsmyzrehf ON public.neoblocks USING btree ("typeId");


--
-- Name: idx_edwiwwstsmrwlqpaqavjdkitqfrlxqjtiiii; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_edwiwwstsmrwlqpaqavjdkitqfrlxqjtiiii ON public.categorygroups USING btree ("structureId");


--
-- Name: idx_enighbtpnbpebjbaqlchbuvqyqufhlrdjjsw; Type: INDEX; Schema: public; Owner: craft
--

CREATE UNIQUE INDEX idx_enighbtpnbpebjbaqlchbuvqyqufhlrdjjsw ON public.relations USING btree ("fieldId", "sourceId", "sourceSiteId", "targetId");


--
-- Name: idx_epnozuqvvfrgatsziezikswtijbtozchoykz; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_epnozuqvvfrgatsziezikswtijbtozchoykz ON public.imagetransformindex USING btree ("assetId", format, "transformString");


--
-- Name: idx_eynkchznbvcoxotuwlufiqnhzvljkwkmjejy; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_eynkchznbvcoxotuwlufiqnhzvljkwkmjejy ON public.announcements USING btree ("dateRead");


--
-- Name: idx_ezgezhvauqpziokzlxhyvbtgtwneqxbubkix; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_ezgezhvauqpziokzlxhyvbtgtwneqxbubkix ON public.structureelements USING btree (rgt);


--
-- Name: idx_ezrujhmemdjxgvsrpcqocdnlwtbcbopwbphy; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_ezrujhmemdjxgvsrpcqocdnlwtbcbopwbphy ON public.imagetransforms USING btree (handle);


--
-- Name: idx_fhipcmukevmeyjlxiobwxeomcgylrqhpqexg; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_fhipcmukevmeyjlxiobwxeomcgylrqhpqexg ON public.oauth_refresh_tokens USING btree (expires_at);


--
-- Name: idx_fiuyrpjpvhjgdwbppkmnfevrxipemxzcltjt; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_fiuyrpjpvhjgdwbppkmnfevrxipemxzcltjt ON public.users USING btree (pending);


--
-- Name: idx_fsvvzpaieiviwgxyievnryhltxhbuyvftbmm; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_fsvvzpaieiviwgxyievnryhltxhbuyvftbmm ON public.elements USING btree ("fieldLayoutId");


--
-- Name: idx_fygcsjbujnwfoxdfwucnsdzjkjbkjgkgkyop; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_fygcsjbujnwfoxdfwucnsdzjkjbkjgkgkyop ON public.neoblockstructures USING btree ("ownerId");


--
-- Name: idx_gaqmgzxgaxjulkdxsvdhslbbecjausvhxmzk; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_gaqmgzxgaxjulkdxsvdhslbbecjausvhxmzk ON public.oauth_access_tokens USING btree (client_id);


--
-- Name: idx_ggrimmthqepbktydhazgjjshqaljahjinmbz; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_ggrimmthqepbktydhazgjjshqaljahjinmbz ON public.neoblocktypegroups USING btree ("fieldId");


--
-- Name: idx_ghhqkxcnetcfsqtutunpqxmaxwylyxynixov; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_ghhqkxcnetcfsqtutunpqxmaxwylyxynixov ON public.assets USING btree (filename, "folderId");


--
-- Name: idx_giqxppljdsyqrhdtzokroxppufkaeyhvbtta; Type: INDEX; Schema: public; Owner: craft
--

CREATE UNIQUE INDEX idx_giqxppljdsyqrhdtzokroxppufkaeyhvbtta ON public.content USING btree ("elementId", "siteId");


--
-- Name: idx_gpixrrqmzreqjvlmjiezvikaapbexgrqwara; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_gpixrrqmzreqjvlmjiezvikaapbexgrqwara ON public.relations USING btree ("sourceSiteId");


--
-- Name: idx_hbcmemlbxdyarrcjzlvetorvsmlfoatjhwkn; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_hbcmemlbxdyarrcjzlvetorvsmlfoatjhwkn ON public.bulkopevents USING btree ("timestamp");


--
-- Name: idx_hhcmhkxqvprskryargthqfzaxefpttbhmkhl; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_hhcmhkxqvprskryargthqfzaxefpttbhmkhl ON public.fieldlayouts USING btree (type);


--
-- Name: idx_hkuwnhhxntghlktrkutzstxfydphxceumazs; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_hkuwnhhxntghlktrkutzstxfydphxceumazs ON public.elements USING btree (archived, "dateDeleted", "draftId", "revisionId", "canonicalId", enabled);


--
-- Name: idx_hkyrjutzetavxnubtkyvkyaffjujjkthnryy; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_hkyrjutzetavxnubtkyvkyaffjujjkthnryy ON public.usergroups_users USING btree ("userId");


--
-- Name: idx_hrbycetnqaokxzxxhijnmajwjfangkqmxnlr; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_hrbycetnqaokxzxxhijnmajwjfangkqmxnlr ON public.fields USING btree (context);


--
-- Name: idx_hsgszhlnzwqrtjjeqnvlfiryyydmlugbuhey; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_hsgszhlnzwqrtjjeqnvlfiryyydmlugbuhey ON public.oauth_auth_codes USING btree (client_id);


--
-- Name: idx_hsmpsoprriffjadvjyanrenazneajohsydwr; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_hsmpsoprriffjadvjyanrenazneajohsydwr ON public.sessions USING btree ("dateUpdated");


--
-- Name: idx_htjodyehcaidhtppsslacpljjpmruevsmsth; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_htjodyehcaidhtppsslacpljjpmruevsmsth ON public.taggroups USING btree ("dateDeleted");


--
-- Name: idx_huzgbevvoorszyeagjcagjjjtoetmhajmlvx; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_huzgbevvoorszyeagjcagjjjtoetmhajmlvx ON public.entries_authors USING btree ("authorId");


--
-- Name: idx_hvewyzgbkdeualarfdoqdoxpoikczpaovtfm; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_hvewyzgbkdeualarfdoqdoxpoikczpaovtfm ON public.users USING btree (active);


--
-- Name: idx_hvyxffhweupoxvivpyglljtzqkakstjjifdl; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_hvyxffhweupoxvivpyglljtzqkakstjjifdl ON public.categorygroups USING btree ("dateDeleted");


--
-- Name: idx_hzlycxuhwpbjtebtmvfaneyzazxiefoabwkv; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_hzlycxuhwpbjtebtmvfaneyzazxiefoabwkv ON public.drafts USING btree ("creatorId", provisional);


--
-- Name: idx_ieuhvbdjryehvthlqlxpzbkyiifuvsirqzcg; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_ieuhvbdjryehvthlqlxpzbkyiifuvsirqzcg ON public.queue USING btree (channel, fail, "timeUpdated", delay);


--
-- Name: idx_ihugvlehzcrjqveiiuduyupzgktrzisuvmsy; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_ihugvlehzcrjqveiiuduyupzgktrzisuvmsy ON public.entries_authors USING btree ("entryId", "sortOrder");


--
-- Name: idx_iitqylksrfvzxzuapdhnyxoxzzkgsvpijrgg; Type: INDEX; Schema: public; Owner: craft
--

CREATE UNIQUE INDEX idx_iitqylksrfvzxzuapdhnyxoxzzkgsvpijrgg ON public.plugins USING btree (handle);


--
-- Name: idx_iixwathfqlzqwjlbmqbhcuisvqsxmgylchpo; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_iixwathfqlzqwjlbmqbhcuisvqsxmgylchpo ON public.fields USING btree (handle, context);


--
-- Name: idx_impxoxdjoxkqtqjpvdsfiysrbjifircslxey; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_impxoxdjoxkqtqjpvdsfiysrbjifircslxey ON public.announcements USING btree ("userId", unread, "dateRead", "dateCreated");


--
-- Name: idx_inbkaxgefwbvjbazaaulvomojkglxldbspxz; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_inbkaxgefwbvjbazaaulvomojkglxldbspxz ON public.elements USING btree ("dateDeleted");


--
-- Name: idx_jbcflhponqmenkymutoqtmiddinimucrpdpv; Type: INDEX; Schema: public; Owner: craft
--

CREATE UNIQUE INDEX idx_jbcflhponqmenkymutoqtmiddinimucrpdpv ON public.revisions USING btree ("canonicalId", num);


--
-- Name: idx_jexlcsampkbuoskfnzehulstktaxxyrdcdid; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_jexlcsampkbuoskfnzehulstktaxxyrdcdid ON public.entries USING btree (status);


--
-- Name: idx_jgibftukxjetnogalukregfadkxsdawwflhr; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_jgibftukxjetnogalukregfadkxsdawwflhr ON public.sites USING btree ("dateDeleted");


--
-- Name: idx_jqlkdhljzfkrnvghtmeoqtowcfqkluybsuao; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_jqlkdhljzfkrnvghtmeoqtowcfqkluybsuao ON public.relations USING btree ("sourceId");


--
-- Name: idx_jrsjlumqcizxyprjttiaulnclhvecfuawwwe; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_jrsjlumqcizxyprjttiaulnclhvecfuawwwe ON public.tags USING btree ("groupId");


--
-- Name: idx_jwoebkonewvlbhawqcbfzfbkjigzlvbxcrbv; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_jwoebkonewvlbhawqcbfzfbkjigzlvbxcrbv ON public.searchindexqueue USING btree ("elementId", "siteId", reserved);


--
-- Name: idx_jwxikyyhlmbamuklmqpjiltcoegecxkxgmmc; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_jwxikyyhlmbamuklmqpjiltcoegecxkxgmmc ON public.sites USING btree (handle);


--
-- Name: idx_kkrijyhqkcvtahzrhmwkyqcojzjtjndglzeh; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_kkrijyhqkcvtahzrhmwkyqcojzjtjndglzeh ON public.oauth_access_tokens USING btree (user_id);


--
-- Name: idx_knzbwxdgzclahofpjcgvvtqmjnovkbvzpgml; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_knzbwxdgzclahofpjcgvvtqmjnovkbvzpgml ON public.categorygroups_sites USING btree ("siteId");


--
-- Name: idx_kqwglrthwrgnetnamdlsogahidjhzegxknrs; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_kqwglrthwrgnetnamdlsogahidjhzegxknrs ON public.entries USING btree ("typeId");


--
-- Name: idx_kszwjtnvnxuvdfwziuyxhhychweuxiwksixs; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_kszwjtnvnxuvdfwziuyxhhychweuxiwksixs ON public.contentblocks USING btree ("primaryOwnerId");


--
-- Name: idx_ladgdbhlsurrxlpleqhtthxhxdrzoidzsqiz; Type: INDEX; Schema: public; Owner: craft
--

CREATE UNIQUE INDEX idx_ladgdbhlsurrxlpleqhtthxhxdrzoidzsqiz ON public.gqltokens USING btree ("accessToken");


--
-- Name: idx_lefhlivseghmbixtzjsdqaqjxrkawqbxkwiu; Type: INDEX; Schema: public; Owner: craft
--

CREATE UNIQUE INDEX idx_lefhlivseghmbixtzjsdqaqjxrkawqbxkwiu ON public.neoblocktypes USING btree (handle, "fieldId");


--
-- Name: idx_lgcfmaoruaclheggcthgzadgfetpiplmyjql; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_lgcfmaoruaclheggcthgzadgfetpiplmyjql ON public.sections USING btree ("structureId");


--
-- Name: idx_lhgxckgsipfbqdxyzuaxxxilumcgvoblqlfi; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_lhgxckgsipfbqdxyzuaxxxilumcgvoblqlfi ON public.sitegroups USING btree (name);


--
-- Name: idx_lmnamkpakfpxylxppjumulufeaazaagwcwqd; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_lmnamkpakfpxylxppjumulufeaazaagwcwqd ON public.fieldlayouts USING btree ("dateDeleted");


--
-- Name: idx_lnnfvidyhksgcxhjppsqoyzbariaclmdzdrr; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_lnnfvidyhksgcxhjppsqoyzbariaclmdzdrr ON public.usergroups USING btree (handle);


--
-- Name: idx_lpksmjmveccnsrkpbnugxqusgyjdzqoywbvn; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_lpksmjmveccnsrkpbnugxqusgyjdzqoywbvn ON public.sections_sites USING btree ("siteId");


--
-- Name: idx_lrdphlquzerlvshbgleetamjnvunbxkimquz; Type: INDEX; Schema: public; Owner: craft
--

CREATE UNIQUE INDEX idx_lrdphlquzerlvshbgleetamjnvunbxkimquz ON public.categorygroups_sites USING btree ("groupId", "siteId");


--
-- Name: idx_lvssevusbsugfkpcdepwtexvpqonukcsnbff; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_lvssevusbsugfkpcdepwtexvpqonukcsnbff ON public.oauth_auth_codes USING btree (expires_at);


--
-- Name: idx_lxngxourrbtrquymqeuhceibyedwsiykcaeb; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_lxngxourrbtrquymqeuhceibyedwsiykcaeb ON public.taggroups USING btree (handle);


--
-- Name: idx_manrdamryvcnldojmrubkxmuoivfrpahcgow; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_manrdamryvcnldojmrubkxmuoivfrpahcgow ON public.sections USING btree (handle);


--
-- Name: idx_mgcqmhicqmesuwxutezcloooxtwsphrieesn; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_mgcqmhicqmesuwxutezcloooxtwsphrieesn ON public.sites USING btree ("sortOrder");


--
-- Name: idx_mgveypgpibttbkayyprazmablbyigsjrldvm; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_mgveypgpibttbkayyprazmablbyigsjrldvm ON public.entries USING btree ("primaryOwnerId");


--
-- Name: idx_mldidricpatzlwkjjilvmyeeapicvvwmuflz; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_mldidricpatzlwkjjilvmyeeapicvvwmuflz ON public.sessions USING btree (token);


--
-- Name: idx_nawskbsnsxyqknkyleuhcxomzbhshfoxhigh; Type: INDEX; Schema: public; Owner: craft
--

CREATE UNIQUE INDEX idx_nawskbsnsxyqknkyleuhcxomzbhshfoxhigh ON public.structureelements USING btree ("structureId", "elementId");


--
-- Name: idx_nflovomtkbniebozshzekzqbbgttbbobmxdw; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_nflovomtkbniebozshzekzqbbgttbbobmxdw ON public.elements_bulkops USING btree ("timestamp");


--
-- Name: idx_nrfmzosxjlexgdbgtrlgomjwswsaeuxjwwzs; Type: INDEX; Schema: public; Owner: craft
--

CREATE UNIQUE INDEX idx_nrfmzosxjlexgdbgtrlgomjwswsaeuxjwwzs ON public.tokens USING btree (token);


--
-- Name: idx_nrjflhydzcninqizfsvbcjlqtrvvwxkuflfl; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_nrjflhydzcninqizfsvbcjlqtrvvwxkuflfl ON public.fields USING btree ("dateDeleted");


--
-- Name: idx_nuucwivwaiwcfootwunxqqabypxqpafoelun; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_nuucwivwaiwcfootwunxqqabypxqpafoelun ON public.assets USING btree ("volumeId");


--
-- Name: idx_oimeubatkhgopmzdkvjqsqlbonhalqawzvrz; Type: INDEX; Schema: public; Owner: craft
--

CREATE UNIQUE INDEX idx_oimeubatkhgopmzdkvjqsqlbonhalqawzvrz ON public.searchindexqueue_fields USING btree ("jobId", "fieldHandle");


--
-- Name: idx_omchwwcrahpibfvddujjlaiwigjqlxhoybwt; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_omchwwcrahpibfvddujjlaiwigjqlxhoybwt ON public.neoblocktypes USING btree ("fieldLayoutId");


--
-- Name: idx_oozccixxzpgeaaetiauwwgnecueottqevdaf; Type: INDEX; Schema: public; Owner: craft
--

CREATE UNIQUE INDEX idx_oozccixxzpgeaaetiauwwgnecueottqevdaf ON public.userpermissions USING btree (name);


--
-- Name: idx_palywqhywzbmjqnalnwbqghpgtlzjpxeyhtu; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_palywqhywzbmjqnalnwbqghpgtlzjpxeyhtu ON public.structureelements USING btree (lft);


--
-- Name: idx_plvswfitbmnpyldctenrwvaljruvhadtrvyb; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_plvswfitbmnpyldctenrwvaljruvhadtrvyb ON public.elements_sites USING btree (enabled);


--
-- Name: idx_ptszygmkpvygvbmpxjzoisodbniinsrmtflt; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_ptszygmkpvygvbmpxjzoisodbniinsrmtflt ON public.taggroups USING btree (name);


--
-- Name: idx_qdxzkbvmvzbeqzkkvobnjgpzjvlaxpcadgzo; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_qdxzkbvmvzbeqzkkvobnjgpzjvlaxpcadgzo ON public.neoblockstructures USING btree ("structureId");


--
-- Name: idx_qeuopcsbnaosbkqqxfhjpvntbanwxiabxxgl; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_qeuopcsbnaosbkqqxfhjpvntbanwxiabxxgl ON public.entries USING btree ("sectionId");


--
-- Name: idx_qjsodtssdvffysngvtzpepjizniiwhbqqdlr; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_qjsodtssdvffysngvtzpepjizniiwhbqqdlr ON public.structureelements USING btree ("elementId");


--
-- Name: idx_qmaxtcayxejnigqjarpqzykarwjekdqlxpln; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_qmaxtcayxejnigqjarpqzykarwjekdqlxpln ON public.structures USING btree ("dateDeleted");


--
-- Name: idx_qvjfvpcibeakvajuerorqgniwfycccrpepjt; Type: INDEX; Schema: public; Owner: craft
--

CREATE UNIQUE INDEX idx_qvjfvpcibeakvajuerorqgniwfycccrpepjt ON public.userpermissions_usergroups USING btree ("permissionId", "groupId");


--
-- Name: idx_qwrrqzlbnydibkjwbnatgbrijksamdivmwyk; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_qwrrqzlbnydibkjwbnatgbrijksamdivmwyk ON public.drafts USING btree (saved);


--
-- Name: idx_qxkpczoskzwikbueehjmfypqjdrwjeedovys; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_qxkpczoskzwikbueehjmfypqjdrwjeedovys ON public.oauth_access_tokens USING btree (expires_at);


--
-- Name: idx_rcwwtcqtwwmxlcobbhjlkmkqhegglzzvkxyn; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_rcwwtcqtwwmxlcobbhjlkmkqhegglzzvkxyn ON public.users USING btree (locked);


--
-- Name: idx_rfrrxpzmpalgaepvjmgrjplgfauyhaplxohd; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_rfrrxpzmpalgaepvjmgrjplgfauyhaplxohd ON public.globalsets USING btree ("fieldLayoutId");


--
-- Name: idx_rqamknuhquzqdrijvdpqzgmikbbyqytezrag; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_rqamknuhquzqdrijvdpqzgmikbbyqytezrag ON public.elements USING btree (enabled);


--
-- Name: idx_rrzbluqofubnvcqqycpifkgtindbgwcyksjp; Type: INDEX; Schema: public; Owner: craft
--

CREATE UNIQUE INDEX idx_rrzbluqofubnvcqqycpifkgtindbgwcyksjp ON public.sections_sites USING btree ("sectionId", "siteId");


--
-- Name: idx_rtvinnwitpuagujurnjlmzjscztbqreyzurd; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_rtvinnwitpuagujurnjlmzjscztbqreyzurd ON public.neoblockstructures USING btree ("siteId");


--
-- Name: idx_sgafcaxymockwqtveshxruamkvuzxwklvlkw; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_sgafcaxymockwqtveshxruamkvuzxwklvlkw ON public.elements_sites USING btree (slug, "siteId");


--
-- Name: idx_shvwkeggdgvbeoehmzzxxomsepxkwivxltqv; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_shvwkeggdgvbeoehmzzxxomsepxkwivxltqv ON public.globalsets USING btree ("sortOrder");


--
-- Name: idx_skvylletqqntywdkccisarprkzdykjtkmevu; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_skvylletqqntywdkccisarprkzdykjtkmevu ON public.content USING btree ("siteId");


--
-- Name: idx_sobbrovgrecglrzbtaifvkxmrhvsoseraray; Type: INDEX; Schema: public; Owner: craft
--

CREATE UNIQUE INDEX idx_sobbrovgrecglrzbtaifvkxmrhvsoseraray ON public.usergroups_users USING btree ("groupId", "userId");


--
-- Name: idx_stqbhskfruuxbidvtfatdochlqfzkgvmxabk; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_stqbhskfruuxbidvtfatdochlqfzkgvmxabk ON public.volumefolders USING btree ("parentId");


--
-- Name: idx_svdeatpajzpxttoklqebyethecmltiswqygt; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_svdeatpajzpxttoklqebyethecmltiswqygt ON public.userpermissions_usergroups USING btree ("groupId");


--
-- Name: idx_talvvwqgsahgejdaesdshctoqoqggbpaltmu; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_talvvwqgsahgejdaesdshctoqoqggbpaltmu ON public.volumes USING btree (handle);


--
-- Name: idx_tfbetwcnwoatxojadydpyjjyyumhizvpysps; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_tfbetwcnwoatxojadydpyjjyyumhizvpysps ON public.volumes USING btree (name);


--
-- Name: idx_tgueioqdmawrukamyecvkrsgwhqwiszouzho; Type: INDEX; Schema: public; Owner: craft
--

CREATE UNIQUE INDEX idx_tgueioqdmawrukamyecvkrsgwhqwiszouzho ON public.deprecationerrors USING btree (key, fingerprint);


--
-- Name: idx_tgxyrvmgdwrbjfunbxmmofcymeodgwvfwnbf; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_tgxyrvmgdwrbjfunbxmmofcymeodgwvfwnbf ON public.entrytypes USING btree ("dateDeleted");


--
-- Name: idx_tjjugpfomgmbvqcorstiqpvvitaxmpvnkdlh; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_tjjugpfomgmbvqcorstiqpvvitaxmpvnkdlh ON public.elements_sites USING btree ("siteId");


--
-- Name: idx_tjrsskmlhjrwnomtmenwciwecwombmjwybxg; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_tjrsskmlhjrwnomtmenwciwecwombmjwybxg ON public.categorygroups USING btree (handle);


--
-- Name: idx_trswzhkocvddrgovbtggfpmhheauiagqknvn; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_trswzhkocvddrgovbtggfpmhheauiagqknvn ON public.neoblocktypes USING btree ("fieldId");


--
-- Name: idx_twypfqnvnnkbnspddemxuqwmbxmptmbyezkx; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_twypfqnvnnkbnspddemxuqwmbxmptmbyezkx ON public.imagetransforms USING btree (name);


--
-- Name: idx_txpntdlrzqqkmhphlagqhwktsjcgxkikqvey; Type: INDEX; Schema: public; Owner: craft
--

CREATE UNIQUE INDEX idx_txpntdlrzqqkmhphlagqhwktsjcgxkikqvey ON public.gqltokens USING btree (name);


--
-- Name: idx_tzyrkvqfeakbvbqzgkwgcdbmecowginnxern; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_tzyrkvqfeakbvbqzgkwgcdbmecowginnxern ON public.assetindexdata USING btree ("volumeId");


--
-- Name: idx_ubkabnygwumubafpidcgjanoidpmowyeqofd; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_ubkabnygwumubafpidcgjanoidpmowyeqofd ON public.categorygroups USING btree (name);


--
-- Name: idx_udinehmziquupruhaumllimvhlsywydbfwtu; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_udinehmziquupruhaumllimvhlsywydbfwtu ON public.elements USING btree ("canonicalId");


--
-- Name: idx_ueupghtmiigzgolcrajmpzafcdnphvaqplaa; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_ueupghtmiigzgolcrajmpzafcdnphvaqplaa ON public.searchindex USING gin (keywords_vector) WITH (fastupdate=yes);


--
-- Name: idx_ugvlatkxtphejgzhufaacqvijkewkgzdtfmq; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_ugvlatkxtphejgzhufaacqvijkewkgzdtfmq ON public.neoblocks USING btree ("primaryOwnerId");


--
-- Name: idx_umhzhcxsageflumxnopendgynbciztededtf; Type: INDEX; Schema: public; Owner: craft
--

CREATE UNIQUE INDEX idx_umhzhcxsageflumxnopendgynbciztededtf ON public.ckeditor_references USING btree ("fieldId", "fieldInstanceUid", "sourceId", "sourceSiteId", "targetId");


--
-- Name: idx_usheeowjflbbunovibfpsnnxabxpkfapmnvc; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_usheeowjflbbunovibfpsnnxabxpkfapmnvc ON public.globalsets USING btree (handle);


--
-- Name: idx_uujuwkxzkhnfhwppozfteabwpcsmfuyuujhw; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_uujuwkxzkhnfhwppozfteabwpcsmfuyuujhw ON public.sections USING btree (name);


--
-- Name: idx_uxrkugqpbsyyunllhdmlerojzipsiwldkvjk; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_uxrkugqpbsyyunllhdmlerojzipsiwldkvjk ON public.neoblocktypes USING btree (name, "fieldId");


--
-- Name: idx_vaqmtyrlukdtnvunpvmcnaznvyxtfqkmydnu; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_vaqmtyrlukdtnvunpvmcnaznvyxtfqkmydnu ON public.assets USING btree ("folderId");


--
-- Name: idx_vebqjsygypjvhyptmltlkjsqnvejynpzfdqw; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_vebqjsygypjvhyptmltlkjsqnvejynpzfdqw ON public.content USING btree (title);


--
-- Name: idx_vgjyjszwhvvugqnxzvzmktoqggwrulawqdjd; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_vgjyjszwhvvugqnxzvzmktoqggwrulawqdjd ON public.oauth_refresh_tokens USING btree (access_token_id);


--
-- Name: idx_vhlpoqjgacczbgvnyxmrjnsrsxewoaejtqxw; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_vhlpoqjgacczbgvnyxmrjnsrsxewoaejtqxw ON public.neoblocktypes USING btree ("groupId");


--
-- Name: idx_vigasuefmuvlynakcoqstuuqbzlhanwojmgz; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_vigasuefmuvlynakcoqstuuqbzlhanwojmgz ON public.entrytypes USING btree ("fieldLayoutId");


--
-- Name: idx_vsxivhxszlahnebfawnooezebvauusbistic; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_vsxivhxszlahnebfawnooezebvauusbistic ON public.neoblocktypegroups USING btree (name, "fieldId");


--
-- Name: idx_vwkmrhpasyxbwsjtiyqbbvwlppuhwpzcswci; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_vwkmrhpasyxbwsjtiyqbbvwlppuhwpzcswci ON public.categorygroups USING btree ("fieldLayoutId");


--
-- Name: idx_wlthxelhhobepjcjvfjozlcqdokenvwijouz; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_wlthxelhhobepjcjvfjozlcqdokenvwijouz ON public.neoblocks USING btree ("fieldId");


--
-- Name: idx_wnydwnkzzdmuqqdoeflevwjmldvibygksteh; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_wnydwnkzzdmuqqdoeflevwjmldvibygksteh ON public.oauth_auth_codes USING btree (user_id);


--
-- Name: idx_wrixxsdhmztycgiknqlnlhndroxkhhhmmkve; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_wrixxsdhmztycgiknqlnlhndroxkhhhmmkve ON public.globalsets USING btree (name);


--
-- Name: idx_wvdumrmdebxwhnplpsrwmefdrcbzhulemllp; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_wvdumrmdebxwhnplpsrwmefdrcbzhulemllp ON public.elements USING btree (type);


--
-- Name: idx_wzcnumfkxnjfsokhjgtqkzpbssxmeifupnqn; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_wzcnumfkxnjfsokhjgtqkzpbssxmeifupnqn ON public.volumes USING btree ("dateDeleted");


--
-- Name: idx_xirfxzhbkziqntogvyyuhiruuizvjxxwhpvb; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_xirfxzhbkziqntogvyyuhiruuizvjxxwhpvb ON public.usergroups USING btree (name);


--
-- Name: idx_xjhcjlmrrynhupspevgpfbkgvejqnuyrpavg; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_xjhcjlmrrynhupspevgpfbkgvejqnuyrpavg ON public.users USING btree (lower((email)::text));


--
-- Name: idx_xkizszyfksdclfsvolylsgoljhslmjbgfwfl; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_xkizszyfksdclfsvolylsgoljhslmjbgfwfl ON public.imagetransformindex USING btree ("assetId", "transformString");


--
-- Name: idx_xmaodrwoxlvfvixbbugfnhlahstxlfyapree; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_xmaodrwoxlvfvixbbugfnhlahstxlfyapree ON public.sessions USING btree ("userId");


--
-- Name: idx_xpzawnbpsmxbaeccjpkjiuweyomhzguijtoi; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_xpzawnbpsmxbaeccjpkjiuweyomhzguijtoi ON public.elements_owners USING btree ("sortOrder");


--
-- Name: idx_xtqbsuuagcekhvlxmwjjcyzomavmfwmqxguo; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_xtqbsuuagcekhvlxmwjjcyzomavmfwmqxguo ON public.systemmessages USING btree (language);


--
-- Name: idx_xumorfjcragsrvjusdajjurngjhfrxjzjtjk; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_xumorfjcragsrvjusdajjurngjhfrxjzjtjk ON public.elements_sites USING btree (lower((uri)::text), "siteId");


--
-- Name: idx_xxgnwfkpjzxfabzictjotphxcecddxdlawul; Type: INDEX; Schema: public; Owner: craft
--

CREATE UNIQUE INDEX idx_xxgnwfkpjzxfabzictjotphxcecddxdlawul ON public.volumefolders USING btree (name, "parentId", "volumeId");


--
-- Name: idx_yoymzhwypquzqwmtcygtafrhgsshmdamqgsg; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_yoymzhwypquzqwmtcygtafrhgsshmdamqgsg ON public.elementactivity USING btree ("elementId", "timestamp", "userId");


--
-- Name: idx_yskprtqgthevgpmbwcrbgrfoelgkfmjwroaq; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_yskprtqgthevgpmbwcrbgrfoelgkfmjwroaq ON public.sessions USING btree (uid);


--
-- Name: idx_yspxcadkjkaekjobfaoibyaibbhnwpybhtgb; Type: INDEX; Schema: public; Owner: craft
--

CREATE UNIQUE INDEX idx_yspxcadkjkaekjobfaoibyaibbhnwpybhtgb ON public.shunnedmessages USING btree ("userId", message);


--
-- Name: idx_zbmuywnukxpojwrwjshihiyxcqotzihcbizl; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_zbmuywnukxpojwrwjshihiyxcqotzihcbizl ON public.neoblockstructures USING btree ("fieldId");


--
-- Name: idx_zjfhuojszxvaodpapjyimxbtxlsprfdxnvsm; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_zjfhuojszxvaodpapjyimxbtxlsprfdxnvsm ON public.structureelements USING btree (level);


--
-- Name: idx_zjohvrlblfdadivvcwnnzrqfukaegenxuysy; Type: INDEX; Schema: public; Owner: craft
--

CREATE UNIQUE INDEX idx_zjohvrlblfdadivvcwnnzrqfukaegenxuysy ON public.systemmessages USING btree (key, language);


--
-- Name: idx_zjusvacgfhfuqydyblhhqdpiwbfqajhunlqf; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_zjusvacgfhfuqydyblhhqdpiwbfqajhunlqf ON public.categories USING btree ("groupId");


--
-- Name: idx_zknnxxyaolkzyfsnohgjcnotmsrmokirhwni; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_zknnxxyaolkzyfsnohgjcnotmsrmokirhwni ON public.relations USING btree ("targetId");


--
-- Name: idx_zusqvpphwlncwxazfgdtjmxmfwggbshlskvt; Type: INDEX; Schema: public; Owner: craft
--

CREATE INDEX idx_zusqvpphwlncwxazfgdtjmxmfwggbshlskvt ON public.widgets USING btree ("userId");


--
-- Name: neoblocks fk_adcchzhaicckuigihzhahtjndgdqjajrcftj; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.neoblocks
    ADD CONSTRAINT fk_adcchzhaicckuigihzhahtjndgdqjajrcftj FOREIGN KEY ("fieldId") REFERENCES public.fields(id) ON DELETE CASCADE;


--
-- Name: changedattributes fk_aeabvoxazvnewuuuytdjhvcvpkihfmflouod; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.changedattributes
    ADD CONSTRAINT fk_aeabvoxazvnewuuuytdjhvcvpkihfmflouod FOREIGN KEY ("siteId") REFERENCES public.sites(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: elementactivity fk_ahvursxgpnyazzaapcksykheioqnvzneonmo; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.elementactivity
    ADD CONSTRAINT fk_ahvursxgpnyazzaapcksykheioqnvzneonmo FOREIGN KEY ("userId") REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: userpermissions_usergroups fk_alglcecigqjbnqwxyirsldoaibezpooynagu; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.userpermissions_usergroups
    ADD CONSTRAINT fk_alglcecigqjbnqwxyirsldoaibezpooynagu FOREIGN KEY ("groupId") REFERENCES public.usergroups(id) ON DELETE CASCADE;


--
-- Name: oauth_access_tokens fk_azpmcwquclzrbhllvqoovocajppcedwisywy; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.oauth_access_tokens
    ADD CONSTRAINT fk_azpmcwquclzrbhllvqoovocajppcedwisywy FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: searchindexqueue_fields fk_azzqopxfqyetxbtpmixocqoylyiseqotnmds; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.searchindexqueue_fields
    ADD CONSTRAINT fk_azzqopxfqyetxbtpmixocqoylyiseqotnmds FOREIGN KEY ("jobId") REFERENCES public.searchindexqueue(id) ON DELETE CASCADE;


--
-- Name: entries fk_bbafrokgrxohjapgrgtuxfpyacepldchfyez; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.entries
    ADD CONSTRAINT fk_bbafrokgrxohjapgrgtuxfpyacepldchfyez FOREIGN KEY (id) REFERENCES public.elements(id) ON DELETE CASCADE;


--
-- Name: neoblocks fk_cichydoyqmjybonparuzkgmskueomokxbxlu; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.neoblocks
    ADD CONSTRAINT fk_cichydoyqmjybonparuzkgmskueomokxbxlu FOREIGN KEY (id) REFERENCES public.elements(id) ON DELETE CASCADE;


--
-- Name: changedfields fk_clurczyucupkcyvroacjdkmpxtdwgshrfeii; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.changedfields
    ADD CONSTRAINT fk_clurczyucupkcyvroacjdkmpxtdwgshrfeii FOREIGN KEY ("elementId") REFERENCES public.elements(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: tags fk_cuhbmuesvgdipyexujoejflklgiepwnldyus; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.tags
    ADD CONSTRAINT fk_cuhbmuesvgdipyexujoejflklgiepwnldyus FOREIGN KEY (id) REFERENCES public.elements(id) ON DELETE CASCADE;


--
-- Name: sections_sites fk_cwobexpcqymtrnntqilasurnazoucfzlbnfw; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.sections_sites
    ADD CONSTRAINT fk_cwobexpcqymtrnntqilasurnazoucfzlbnfw FOREIGN KEY ("sectionId") REFERENCES public.sections(id) ON DELETE CASCADE;


--
-- Name: entries_authors fk_czkgnmabelwlyebdjhudyyhuviokmkwqucgf; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.entries_authors
    ADD CONSTRAINT fk_czkgnmabelwlyebdjhudyyhuviokmkwqucgf FOREIGN KEY ("entryId") REFERENCES public.entries(id) ON DELETE CASCADE;


--
-- Name: assets fk_dgvfuuehzivhsizmqtsyzccesywvcxcfexhp; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.assets
    ADD CONSTRAINT fk_dgvfuuehzivhsizmqtsyzccesywvcxcfexhp FOREIGN KEY (id) REFERENCES public.elements(id) ON DELETE CASCADE;


--
-- Name: changedfields fk_dlfivxelsuoztyumwkczfmmyysmkngzhovfl; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.changedfields
    ADD CONSTRAINT fk_dlfivxelsuoztyumwkczfmmyysmkngzhovfl FOREIGN KEY ("siteId") REFERENCES public.sites(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: shunnedmessages fk_dswlvxvcqkioflyjnefclmgcjeamueipatsq; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.shunnedmessages
    ADD CONSTRAINT fk_dswlvxvcqkioflyjnefclmgcjeamueipatsq FOREIGN KEY ("userId") REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: categories fk_dvkqrdkmegxawxctcogyudogcvnbyasmoxqy; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT fk_dvkqrdkmegxawxctcogyudogcvnbyasmoxqy FOREIGN KEY ("groupId") REFERENCES public.categorygroups(id) ON DELETE CASCADE;


--
-- Name: globalsets fk_dxgovqreehvlssmugbrcddkcntxeqfcrukvi; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.globalsets
    ADD CONSTRAINT fk_dxgovqreehvlssmugbrcddkcntxeqfcrukvi FOREIGN KEY ("fieldLayoutId") REFERENCES public.fieldlayouts(id) ON DELETE SET NULL;


--
-- Name: entries fk_ebkolpdofzbdrhdrvyrraqsmyfgjcpfswjhd; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.entries
    ADD CONSTRAINT fk_ebkolpdofzbdrhdrvyrraqsmyfgjcpfswjhd FOREIGN KEY ("parentId") REFERENCES public.entries(id) ON DELETE SET NULL;


--
-- Name: oauth_refresh_tokens fk_elhhuumkqrlnlobxmutpgqnvwwqthxarmqkm; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.oauth_refresh_tokens
    ADD CONSTRAINT fk_elhhuumkqrlnlobxmutpgqnvwwqthxarmqkm FOREIGN KEY (access_token_id) REFERENCES public.oauth_access_tokens(id) ON DELETE CASCADE;


--
-- Name: neoblocktypes fk_erxntflbrwbiqeffoljlltbbcwrowwxhsiyp; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.neoblocktypes
    ADD CONSTRAINT fk_erxntflbrwbiqeffoljlltbbcwrowwxhsiyp FOREIGN KEY ("entryTypeId") REFERENCES public.entrytypes(id) ON DELETE SET NULL;


--
-- Name: content fk_etsduborvmyafyazncktwqwwcuieaovuiukm; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.content
    ADD CONSTRAINT fk_etsduborvmyafyazncktwqwwcuieaovuiukm FOREIGN KEY ("elementId") REFERENCES public.elements(id) ON DELETE CASCADE;


--
-- Name: changedfields fk_ezsnkukvnstwrowqsfwxjqcskxvhlgdmbqzc; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.changedfields
    ADD CONSTRAINT fk_ezsnkukvnstwrowqsfwxjqcskxvhlgdmbqzc FOREIGN KEY ("fieldId") REFERENCES public.fields(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: categories fk_fgfefpmrtlqdpdpumxeabpmgyrhxcaggsjto; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT fk_fgfefpmrtlqdpdpumxeabpmgyrhxcaggsjto FOREIGN KEY ("parentId") REFERENCES public.categories(id) ON DELETE SET NULL;


--
-- Name: revisions fk_fkoqomggzqztffibmkgsgbfzdjlxjcevdfxz; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.revisions
    ADD CONSTRAINT fk_fkoqomggzqztffibmkgsgbfzdjlxjcevdfxz FOREIGN KEY ("creatorId") REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: elements_sites fk_fsqfjpregvmntnhmtkbjzqfgorxgkunzfqoc; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.elements_sites
    ADD CONSTRAINT fk_fsqfjpregvmntnhmtkbjzqfgorxgkunzfqoc FOREIGN KEY ("siteId") REFERENCES public.sites(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: structureelements fk_ftwnryriihwfwpbrteqgzlmbpmsjdntuyybw; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.structureelements
    ADD CONSTRAINT fk_ftwnryriihwfwpbrteqgzlmbpmsjdntuyybw FOREIGN KEY ("structureId") REFERENCES public.structures(id) ON DELETE CASCADE;


--
-- Name: globalsets fk_gdjommkchndhkmwkmmsdwysipgsmgkudorjp; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.globalsets
    ADD CONSTRAINT fk_gdjommkchndhkmwkmmsdwysipgsmgkudorjp FOREIGN KEY (id) REFERENCES public.elements(id) ON DELETE CASCADE;


--
-- Name: oauth_auth_codes fk_gfbjhfuwvhzvitlappnviifwfodmqpbyzouf; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.oauth_auth_codes
    ADD CONSTRAINT fk_gfbjhfuwvhzvitlappnviifwfodmqpbyzouf FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: categorygroups fk_gqkmqejphvnziwplatavikasgccedtkxrman; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.categorygroups
    ADD CONSTRAINT fk_gqkmqejphvnziwplatavikasgccedtkxrman FOREIGN KEY ("fieldLayoutId") REFERENCES public.fieldlayouts(id) ON DELETE SET NULL;


--
-- Name: neoblocktypegroups fk_gsnyfadzjpjstgtsnhotoynkkzjvphschtep; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.neoblocktypegroups
    ADD CONSTRAINT fk_gsnyfadzjpjstgtsnhotoynkkzjvphschtep FOREIGN KEY ("fieldId") REFERENCES public.fields(id) ON DELETE CASCADE;


--
-- Name: neoblockstructures fk_gtdmkdyvrlvjjcjjbxjdkrqptlfmgxuurpxg; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.neoblockstructures
    ADD CONSTRAINT fk_gtdmkdyvrlvjjcjjbxjdkrqptlfmgxuurpxg FOREIGN KEY ("ownerId") REFERENCES public.elements(id) ON DELETE CASCADE;


--
-- Name: sections fk_gxwfcoodrtrzgzgucbyopwqpobislmlziqzh; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.sections
    ADD CONSTRAINT fk_gxwfcoodrtrzgzgucbyopwqpobislmlziqzh FOREIGN KEY ("structureId") REFERENCES public.structures(id) ON DELETE SET NULL;


--
-- Name: craftidtokens fk_hnesjxrrdsvwyebwtfcxpqfimkffemjyevyy; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.craftidtokens
    ADD CONSTRAINT fk_hnesjxrrdsvwyebwtfcxpqfimkffemjyevyy FOREIGN KEY ("userId") REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: categorygroups fk_hocrzgqlabxtogtltcildlnjoevqfyggnkip; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.categorygroups
    ADD CONSTRAINT fk_hocrzgqlabxtogtltcildlnjoevqfyggnkip FOREIGN KEY ("structureId") REFERENCES public.structures(id) ON DELETE CASCADE;


--
-- Name: assets fk_hzklnxrotihowkhmedeaowemwzdniyphpoev; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.assets
    ADD CONSTRAINT fk_hzklnxrotihowkhmedeaowemwzdniyphpoev FOREIGN KEY ("folderId") REFERENCES public.volumefolders(id) ON DELETE CASCADE;


--
-- Name: sites fk_iahwwwvswszsjosvadvyvzfqemrniekhclyp; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.sites
    ADD CONSTRAINT fk_iahwwwvswszsjosvadvyvzfqemrniekhclyp FOREIGN KEY ("groupId") REFERENCES public.sitegroups(id) ON DELETE CASCADE;


--
-- Name: assets_sites fk_igvlhoisuudhrsmwjuvmztaxzgyvczeghgkl; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.assets_sites
    ADD CONSTRAINT fk_igvlhoisuudhrsmwjuvmztaxzgyvczeghgkl FOREIGN KEY ("siteId") REFERENCES public.sites(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: assets_sites fk_itadgmkpzwayarqmexicupfidjrwgapccpia; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.assets_sites
    ADD CONSTRAINT fk_itadgmkpzwayarqmexicupfidjrwgapccpia FOREIGN KEY ("assetId") REFERENCES public.assets(id) ON DELETE CASCADE;


--
-- Name: relations fk_ixkjlpxnffvlufiybwshijtphabqairiopju; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.relations
    ADD CONSTRAINT fk_ixkjlpxnffvlufiybwshijtphabqairiopju FOREIGN KEY ("fieldId") REFERENCES public.fields(id) ON DELETE CASCADE;


--
-- Name: neoblockstructures fk_iyslwpkevbtwmnwepbtwatgfalwdcpgfhwts; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.neoblockstructures
    ADD CONSTRAINT fk_iyslwpkevbtwmnwepbtwatgfalwdcpgfhwts FOREIGN KEY ("structureId") REFERENCES public.structures(id) ON DELETE CASCADE;


--
-- Name: relations fk_jfplttwfznpetbietgqljlhrnzkfwqoyqixq; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.relations
    ADD CONSTRAINT fk_jfplttwfznpetbietgqljlhrnzkfwqoyqixq FOREIGN KEY ("sourceId") REFERENCES public.elements(id) ON DELETE CASCADE;


--
-- Name: elements_sites fk_jjncevartgvsjxezdoidfiholivhgvqmqdok; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.elements_sites
    ADD CONSTRAINT fk_jjncevartgvsjxezdoidfiholivhgvqmqdok FOREIGN KEY ("elementId") REFERENCES public.elements(id) ON DELETE CASCADE;


--
-- Name: webauthn fk_jotyiurwjtotusiogzidkkarnyttcagxezyf; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.webauthn
    ADD CONSTRAINT fk_jotyiurwjtotusiogzidkkarnyttcagxezyf FOREIGN KEY ("userId") REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: recoverycodes fk_jqiwifrcoicfslymwcsrjyvnnmlrjsgwhzco; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.recoverycodes
    ADD CONSTRAINT fk_jqiwifrcoicfslymwcsrjyvnnmlrjsgwhzco FOREIGN KEY ("userId") REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: elements_owners fk_jxkholswdhxmhwcffzmkhfgpobxfixgbawyk; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.elements_owners
    ADD CONSTRAINT fk_jxkholswdhxmhwcffzmkhfgpobxfixgbawyk FOREIGN KEY ("elementId") REFERENCES public.elements(id) ON DELETE CASCADE;


--
-- Name: ckeditor_references fk_kaswsehchpgfsogldexaliytzwwdidepzdnu; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.ckeditor_references
    ADD CONSTRAINT fk_kaswsehchpgfsogldexaliytzwwdidepzdnu FOREIGN KEY ("sourceSiteId") REFERENCES public.sites(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: oauth_access_tokens fk_kfzxtvpvnbhopxrmmfoodcerhdfepsikzxol; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.oauth_access_tokens
    ADD CONSTRAINT fk_kfzxtvpvnbhopxrmmfoodcerhdfepsikzxol FOREIGN KEY (client_id) REFERENCES public.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: tags fk_kmguahbsuyszkwqhnzogkaiqommyjgwjhkln; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.tags
    ADD CONSTRAINT fk_kmguahbsuyszkwqhnzogkaiqommyjgwjhkln FOREIGN KEY ("groupId") REFERENCES public.taggroups(id) ON DELETE CASCADE;


--
-- Name: elementactivity fk_kpslsfprkfimfmcrgkkoilzqlknsmdwmigje; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.elementactivity
    ADD CONSTRAINT fk_kpslsfprkfimfmcrgkkoilzqlknsmdwmigje FOREIGN KEY ("elementId") REFERENCES public.elements(id) ON DELETE CASCADE;


--
-- Name: volumes fk_ktffztxwfmufwlifdzspsixdnothdjqmhgyd; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.volumes
    ADD CONSTRAINT fk_ktffztxwfmufwlifdzspsixdnothdjqmhgyd FOREIGN KEY ("fieldLayoutId") REFERENCES public.fieldlayouts(id) ON DELETE SET NULL;


--
-- Name: announcements fk_lfytbkutjsytekxzqajtcyxakqgovjcaibuh; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.announcements
    ADD CONSTRAINT fk_lfytbkutjsytekxzqajtcyxakqgovjcaibuh FOREIGN KEY ("userId") REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: categories fk_lsmakrvtvkffxtsesaibxxzvegmiesynishk; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT fk_lsmakrvtvkffxtsesaibxxzvegmiesynishk FOREIGN KEY (id) REFERENCES public.elements(id) ON DELETE CASCADE;


--
-- Name: neoblockstructures fk_mdjxphvdjyahpbtcfhdfgmyfaahyhxnkfyjb; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.neoblockstructures
    ADD CONSTRAINT fk_mdjxphvdjyahpbtcfhdfgmyfaahyhxnkfyjb FOREIGN KEY ("fieldId") REFERENCES public.fields(id) ON DELETE CASCADE;


--
-- Name: usergroups_users fk_meinpycglsjvtkqpvsmffbcwgnvohtmywhko; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.usergroups_users
    ADD CONSTRAINT fk_meinpycglsjvtkqpvsmffbcwgnvohtmywhko FOREIGN KEY ("groupId") REFERENCES public.usergroups(id) ON DELETE CASCADE;


--
-- Name: userpermissions_usergroups fk_mjotybmndftkapftebcfokakuqowjgutzmno; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.userpermissions_usergroups
    ADD CONSTRAINT fk_mjotybmndftkapftebcfokakuqowjgutzmno FOREIGN KEY ("permissionId") REFERENCES public.userpermissions(id) ON DELETE CASCADE;


--
-- Name: assetindexdata fk_mkeosvipzsnectyuiwjuqsbwukzobkvjzjig; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.assetindexdata
    ADD CONSTRAINT fk_mkeosvipzsnectyuiwjuqsbwukzobkvjzjig FOREIGN KEY ("sessionId") REFERENCES public.assetindexingsessions(id) ON DELETE CASCADE;


--
-- Name: neoblocktypes fk_mqbfucbxqvrxrxuluaprmgeukfkpljicqhvv; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.neoblocktypes
    ADD CONSTRAINT fk_mqbfucbxqvrxrxuluaprmgeukfkpljicqhvv FOREIGN KEY ("fieldLayoutId") REFERENCES public.fieldlayouts(id) ON DELETE SET NULL;


--
-- Name: neoblocktypes fk_mwqbcfzxncrfzyoyhlmvdejrsbpzqwopofrx; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.neoblocktypes
    ADD CONSTRAINT fk_mwqbcfzxncrfzyoyhlmvdejrsbpzqwopofrx FOREIGN KEY ("groupId") REFERENCES public.neoblocktypegroups(id) ON DELETE SET NULL;


--
-- Name: neoblocks fk_naifctbgkdnwimgwkzmamqmwybhyejuxtuea; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.neoblocks
    ADD CONSTRAINT fk_naifctbgkdnwimgwkzmamqmwybhyejuxtuea FOREIGN KEY ("primaryOwnerId") REFERENCES public.elements(id) ON DELETE CASCADE;


--
-- Name: changedfields fk_nashfwyzsnzaxynarradqdhljyuefsndgrnr; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.changedfields
    ADD CONSTRAINT fk_nashfwyzsnzaxynarradqdhljyuefsndgrnr FOREIGN KEY ("userId") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: users fk_nczsjsgavwojuhbodxnkqywxzlbovrldibcg; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT fk_nczsjsgavwojuhbodxnkqywxzlbovrldibcg FOREIGN KEY ("photoId") REFERENCES public.assets(id) ON DELETE SET NULL;


--
-- Name: sessions fk_ndjvyspsfjuefmmzzuxntepkzhwyolaoxzio; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT fk_ndjvyspsfjuefmmzzuxntepkzhwyolaoxzio FOREIGN KEY ("userId") REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: ckeditor_references fk_neinirdulalqeiejmwogotdhptzhzsvoareh; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.ckeditor_references
    ADD CONSTRAINT fk_neinirdulalqeiejmwogotdhptzhzsvoareh FOREIGN KEY ("fieldId") REFERENCES public.fields(id) ON DELETE CASCADE;


--
-- Name: userpermissions_users fk_nfhlqwniwzezfsklyjnyoytmmyzifxprfbri; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.userpermissions_users
    ADD CONSTRAINT fk_nfhlqwniwzezfsklyjnyoytmmyzifxprfbri FOREIGN KEY ("userId") REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: users fk_ninsxgwmuglchqukbthaahrtstuqhukfjeyp; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT fk_ninsxgwmuglchqukbthaahrtstuqhukfjeyp FOREIGN KEY ("affiliatedSiteId") REFERENCES public.sites(id) ON DELETE SET NULL;


--
-- Name: changedattributes fk_nrjtpwfieqybwtvdiyyjvsdmnqixyodkeivt; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.changedattributes
    ADD CONSTRAINT fk_nrjtpwfieqybwtvdiyyjvsdmnqixyodkeivt FOREIGN KEY ("userId") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: assets fk_oeqosappwkxvmsmxrldfzpqgolkbezqycseg; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.assets
    ADD CONSTRAINT fk_oeqosappwkxvmsmxrldfzpqgolkbezqycseg FOREIGN KEY ("volumeId") REFERENCES public.volumes(id) ON DELETE CASCADE;


--
-- Name: userpermissions_users fk_olczuytxlmyjmxvxiifdxisfistvtmyybbvo; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.userpermissions_users
    ADD CONSTRAINT fk_olczuytxlmyjmxvxiifdxisfistvtmyybbvo FOREIGN KEY ("permissionId") REFERENCES public.userpermissions(id) ON DELETE CASCADE;


--
-- Name: elements fk_owmsvyntaxtvsdbjbjkjzjnwabqdqmzqrwbv; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.elements
    ADD CONSTRAINT fk_owmsvyntaxtvsdbjbjkjzjnwabqdqmzqrwbv FOREIGN KEY ("fieldLayoutId") REFERENCES public.fieldlayouts(id) ON DELETE SET NULL;


--
-- Name: gqltokens fk_oyvqmognsvfjqrtlvthnojhjbxrldnbkcxyu; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.gqltokens
    ADD CONSTRAINT fk_oyvqmognsvfjqrtlvthnojhjbxrldnbkcxyu FOREIGN KEY ("schemaId") REFERENCES public.gqlschemas(id) ON DELETE SET NULL;


--
-- Name: addresses fk_pmnajtgsypzrymlesbgpkawnjqeyysowyyix; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.addresses
    ADD CONSTRAINT fk_pmnajtgsypzrymlesbgpkawnjqeyysowyyix FOREIGN KEY ("primaryOwnerId") REFERENCES public.elements(id) ON DELETE CASCADE;


--
-- Name: assets fk_pnxhbyyqmnvkawpexhykimhgidjdaqddihzc; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.assets
    ADD CONSTRAINT fk_pnxhbyyqmnvkawpexhykimhgidjdaqddihzc FOREIGN KEY ("uploaderId") REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: neoblocktypes fk_qbmwneszahfnjrvtewetujdewoafrydvegyj; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.neoblocktypes
    ADD CONSTRAINT fk_qbmwneszahfnjrvtewetujdewoafrydvegyj FOREIGN KEY ("fieldId") REFERENCES public.fields(id) ON DELETE CASCADE;


--
-- Name: volumefolders fk_qfnoadomvzgxbsqnfwligwnhtjnecddqjzmf; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.volumefolders
    ADD CONSTRAINT fk_qfnoadomvzgxbsqnfwligwnhtjnecddqjzmf FOREIGN KEY ("parentId") REFERENCES public.volumefolders(id) ON DELETE CASCADE;


--
-- Name: sections_entrytypes fk_qgubfhesycptbhtjwykppctrquuvrhqvabyu; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.sections_entrytypes
    ADD CONSTRAINT fk_qgubfhesycptbhtjwykppctrquuvrhqvabyu FOREIGN KEY ("typeId") REFERENCES public.entrytypes(id) ON DELETE CASCADE;


--
-- Name: elements fk_qhluglpzcgzxmhbldtijzwpxjeyksljbmdgc; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.elements
    ADD CONSTRAINT fk_qhluglpzcgzxmhbldtijzwpxjeyksljbmdgc FOREIGN KEY ("canonicalId") REFERENCES public.elements(id) ON DELETE SET NULL;


--
-- Name: sections_sites fk_qoqkxsxxjpcchmtziixxhfayltlatxqfsemn; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.sections_sites
    ADD CONSTRAINT fk_qoqkxsxxjpcchmtziixxhfayltlatxqfsemn FOREIGN KEY ("siteId") REFERENCES public.sites(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: drafts fk_qustkpxiopphluisaavtsxllcdmyeisukyyk; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.drafts
    ADD CONSTRAINT fk_qustkpxiopphluisaavtsxllcdmyeisukyyk FOREIGN KEY ("creatorId") REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: drafts fk_rgmvykwkcosshecgurbrlzizvrokyfwxvwkg; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.drafts
    ADD CONSTRAINT fk_rgmvykwkcosshecgurbrlzizvrokyfwxvwkg FOREIGN KEY ("canonicalId") REFERENCES public.elements(id) ON DELETE CASCADE;


--
-- Name: contentblocks fk_rkfpmcowusymxmtgnhelhpwupcfzuqekluiw; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.contentblocks
    ADD CONSTRAINT fk_rkfpmcowusymxmtgnhelhpwupcfzuqekluiw FOREIGN KEY ("fieldId") REFERENCES public.fields(id) ON DELETE CASCADE;


--
-- Name: authenticator fk_rlseprykhpbyzcjhmhpefhfwabfhdemgqxgo; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.authenticator
    ADD CONSTRAINT fk_rlseprykhpbyzcjhmhpefhfwabfhdemgqxgo FOREIGN KEY ("userId") REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: contentblocks fk_rusvuqzhykfncgfthcwxtaiqtfpgoxqpqyqy; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.contentblocks
    ADD CONSTRAINT fk_rusvuqzhykfncgfthcwxtaiqtfpgoxqpqyqy FOREIGN KEY ("primaryOwnerId") REFERENCES public.elements(id) ON DELETE CASCADE;


--
-- Name: entries fk_sjvesmhyxjsllqhbkmrdkdekpbesrrbalyxw; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.entries
    ADD CONSTRAINT fk_sjvesmhyxjsllqhbkmrdkdekpbesrrbalyxw FOREIGN KEY ("typeId") REFERENCES public.entrytypes(id) ON DELETE CASCADE;


--
-- Name: volumefolders fk_ssnhjlkimuehfzrovpepyaowxdusgqyeramx; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.volumefolders
    ADD CONSTRAINT fk_ssnhjlkimuehfzrovpepyaowxdusgqyeramx FOREIGN KEY ("volumeId") REFERENCES public.volumes(id) ON DELETE CASCADE;


--
-- Name: assetindexdata fk_tclalbdhnfvgghswnrdjntuwrotckdvmgolk; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.assetindexdata
    ADD CONSTRAINT fk_tclalbdhnfvgghswnrdjntuwrotckdvmgolk FOREIGN KEY ("volumeId") REFERENCES public.volumes(id) ON DELETE CASCADE;


--
-- Name: entries fk_tdkrrosqeqxzwutbuhctakupsezbnlgixljr; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.entries
    ADD CONSTRAINT fk_tdkrrosqeqxzwutbuhctakupsezbnlgixljr FOREIGN KEY ("sectionId") REFERENCES public.sections(id) ON DELETE CASCADE;


--
-- Name: sections_entrytypes fk_thaahjkaarminptmjdnkouzsyohkoicyivme; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.sections_entrytypes
    ADD CONSTRAINT fk_thaahjkaarminptmjdnkouzsyohkoicyivme FOREIGN KEY ("sectionId") REFERENCES public.sections(id) ON DELETE CASCADE;


--
-- Name: relations fk_tkiokqhvnvtnetmftywwpwuvozhwybxavyhs; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.relations
    ADD CONSTRAINT fk_tkiokqhvnvtnetmftywwpwuvozhwybxavyhs FOREIGN KEY ("sourceSiteId") REFERENCES public.sites(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: announcements fk_tnxasvojzcnxirocdoetwqufciqmjlgnygok; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.announcements
    ADD CONSTRAINT fk_tnxasvojzcnxirocdoetwqufciqmjlgnygok FOREIGN KEY ("pluginId") REFERENCES public.plugins(id) ON DELETE CASCADE;


--
-- Name: revisions fk_ttbcxghpecgztalrkhxzdvigzkompkddpubo; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.revisions
    ADD CONSTRAINT fk_ttbcxghpecgztalrkhxzdvigzkompkddpubo FOREIGN KEY ("canonicalId") REFERENCES public.elements(id) ON DELETE CASCADE;


--
-- Name: entries_authors fk_txyvsozbpsryxpcgrpqecjiuqcziysltqkve; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.entries_authors
    ADD CONSTRAINT fk_txyvsozbpsryxpcgrpqecjiuqcziysltqkve FOREIGN KEY ("authorId") REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: ckeditor_references fk_tydjroyhofdyttqzmhweqwgfmourkcqvoegb; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.ckeditor_references
    ADD CONSTRAINT fk_tydjroyhofdyttqzmhweqwgfmourkcqvoegb FOREIGN KEY ("sourceId") REFERENCES public.elements(id) ON DELETE CASCADE;


--
-- Name: elements fk_valuwqbtgsosexfvknlglvbxynhrqkvuxkev; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.elements
    ADD CONSTRAINT fk_valuwqbtgsosexfvknlglvbxynhrqkvuxkev FOREIGN KEY ("revisionId") REFERENCES public.revisions(id) ON DELETE CASCADE;


--
-- Name: users fk_vccrjapordsgkljqskhclqrclbrdkfupjmbq; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT fk_vccrjapordsgkljqskhclqrclbrdkfupjmbq FOREIGN KEY (id) REFERENCES public.elements(id) ON DELETE CASCADE;


--
-- Name: entries fk_vkkwhxzozwqnebadhzbstyibcahoflvoptfy; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.entries
    ADD CONSTRAINT fk_vkkwhxzozwqnebadhzbstyibcahoflvoptfy FOREIGN KEY ("fieldId") REFERENCES public.fields(id) ON DELETE CASCADE;


--
-- Name: elements fk_vkoyutrhhtgpgkozpztzbpevjnzfxjihyqkh; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.elements
    ADD CONSTRAINT fk_vkoyutrhhtgpgkozpztzbpevjnzfxjihyqkh FOREIGN KEY ("draftId") REFERENCES public.drafts(id) ON DELETE CASCADE;


--
-- Name: taggroups fk_vxqqjjedmurgbidejpcjktypdrowtlgdckbd; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.taggroups
    ADD CONSTRAINT fk_vxqqjjedmurgbidejpcjktypdrowtlgdckbd FOREIGN KEY ("fieldLayoutId") REFERENCES public.fieldlayouts(id) ON DELETE SET NULL;


--
-- Name: categorygroups_sites fk_wadkpoqhhrbbuxtcygsvxchkzodppzypyixl; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.categorygroups_sites
    ADD CONSTRAINT fk_wadkpoqhhrbbuxtcygsvxchkzodppzypyixl FOREIGN KEY ("siteId") REFERENCES public.sites(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: addresses fk_wkdkhoxxmtvspezdfmkztzmqmexfpegdakbb; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.addresses
    ADD CONSTRAINT fk_wkdkhoxxmtvspezdfmkztzmqmexfpegdakbb FOREIGN KEY (id) REFERENCES public.elements(id) ON DELETE CASCADE;


--
-- Name: entries fk_xbkplvqswnsfgydncddhncykxamdgeknlhul; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.entries
    ADD CONSTRAINT fk_xbkplvqswnsfgydncddhncykxamdgeknlhul FOREIGN KEY ("primaryOwnerId") REFERENCES public.elements(id) ON DELETE CASCADE;


--
-- Name: categorygroups_sites fk_xbpupctnnimzzxgnbdastszrkiewbufyqbsv; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.categorygroups_sites
    ADD CONSTRAINT fk_xbpupctnnimzzxgnbdastszrkiewbufyqbsv FOREIGN KEY ("groupId") REFERENCES public.categorygroups(id) ON DELETE CASCADE;


--
-- Name: changedattributes fk_xcgzezakjwrrxihtazzonglwpbhtbicqncab; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.changedattributes
    ADD CONSTRAINT fk_xcgzezakjwrrxihtazzonglwpbhtbicqncab FOREIGN KEY ("elementId") REFERENCES public.elements(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: elements_owners fk_xijygndldbgwxablxxtnwybhcnfzoojhjzow; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.elements_owners
    ADD CONSTRAINT fk_xijygndldbgwxablxxtnwybhcnfzoojhjzow FOREIGN KEY ("ownerId") REFERENCES public.elements(id) ON DELETE CASCADE;


--
-- Name: userpreferences fk_xmmqsveasoxyhgdjctaqgjosqzekggljhzzr; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.userpreferences
    ADD CONSTRAINT fk_xmmqsveasoxyhgdjctaqgjosqzekggljhzzr FOREIGN KEY ("userId") REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: oauth_auth_codes fk_xrvzyenxpjrnjvhumbtdbqcvtomlsuasuhih; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.oauth_auth_codes
    ADD CONSTRAINT fk_xrvzyenxpjrnjvhumbtdbqcvtomlsuasuhih FOREIGN KEY (client_id) REFERENCES public.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: neoblockstructures fk_ynakkjohwexnawukfvjkjtsssokkncffyawg; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.neoblockstructures
    ADD CONSTRAINT fk_ynakkjohwexnawukfvjkjtsssokkncffyawg FOREIGN KEY ("siteId") REFERENCES public.sites(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: neoblocktypes fk_ywfdburhzpnjscigslycslhiupfhfvqlfkkm; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.neoblocktypes
    ADD CONSTRAINT fk_ywfdburhzpnjscigslycslhiupfhfvqlfkkm FOREIGN KEY ("iconId") REFERENCES public.assets(id) ON DELETE SET NULL;


--
-- Name: content fk_ywwnwsbtwpcddsbrvidzxprhtpdcdsxtnpjz; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.content
    ADD CONSTRAINT fk_ywwnwsbtwpcddsbrvidzxprhtpdcdsxtnpjz FOREIGN KEY ("siteId") REFERENCES public.sites(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: widgets fk_zgsfdavvhqdgssrqfwougqzrcrhpnzqqxhsi; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.widgets
    ADD CONSTRAINT fk_zgsfdavvhqdgssrqfwougqzrcrhpnzqqxhsi FOREIGN KEY ("userId") REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: neoblocks fk_zliapailjxqiuuzxyryfeklshksehadmgzby; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.neoblocks
    ADD CONSTRAINT fk_zliapailjxqiuuzxyryfeklshksehadmgzby FOREIGN KEY ("typeId") REFERENCES public.neoblocktypes(id) ON DELETE CASCADE;


--
-- Name: sso_identities fk_znvwmizmmdiiwdfylbqrdpocdfiacllptjgp; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.sso_identities
    ADD CONSTRAINT fk_znvwmizmmdiiwdfylbqrdpocdfiacllptjgp FOREIGN KEY ("userId") REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: entrytypes fk_zqlqbsqrnkmzdjhgubyhgnjdgfesoifyqqmc; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.entrytypes
    ADD CONSTRAINT fk_zqlqbsqrnkmzdjhgubyhgnjdgfesoifyqqmc FOREIGN KEY ("fieldLayoutId") REFERENCES public.fieldlayouts(id) ON DELETE SET NULL;


--
-- Name: contentblocks fk_ztpncfkjdkhbdiltuqwctakmrollkkumwkms; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.contentblocks
    ADD CONSTRAINT fk_ztpncfkjdkhbdiltuqwctakmrollkkumwkms FOREIGN KEY (id) REFERENCES public.elements(id) ON DELETE CASCADE;


--
-- Name: usergroups_users fk_zvzoaxooxyitjhqfdyfuuodkwuoyezlrwvlo; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.usergroups_users
    ADD CONSTRAINT fk_zvzoaxooxyitjhqfdyfuuodkwuoyezlrwvlo FOREIGN KEY ("userId") REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: elementactivity fk_zwyayuhrkjazztyzsevpwpprxfahmldnwsba; Type: FK CONSTRAINT; Schema: public; Owner: craft
--

ALTER TABLE ONLY public.elementactivity
    ADD CONSTRAINT fk_zwyayuhrkjazztyzsevpwpprxfahmldnwsba FOREIGN KEY ("siteId") REFERENCES public.sites(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

