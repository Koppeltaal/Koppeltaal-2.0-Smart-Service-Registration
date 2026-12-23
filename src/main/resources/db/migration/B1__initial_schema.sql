-- New databases start with the V1 application schema. Flyway owns its history table.
-- Existing installations keep their original V1 checksum and continue with V2 and later.

CREATE TABLE public.allowed_redirect (
    smart_service_id uuid NOT NULL,
    url varchar(255)
);

CREATE TABLE public.identity_provider (
    id uuid NOT NULL,
    created_by varchar(255),
    created_on timestamp(6) without time zone,
    client_id varchar(255),
    client_secret varchar(255),
    name varchar(255),
    openid_config_endpoint varchar(255),
    username_attribute varchar(255)
);

CREATE TABLE public.permission (
    id uuid NOT NULL,
    created_by varchar(255),
    created_on timestamp(6) without time zone,
    operation varchar(255),
    resource_type varchar(255),
    scope varchar(255),
    role_id uuid NOT NULL,
    CONSTRAINT permission_operation_check CHECK (operation::text = ANY (ARRAY[
        'CREATE'::varchar, 'READ'::varchar, 'UPDATE'::varchar, 'DELETE'::varchar
    ]::text[])),
    CONSTRAINT permission_resource_type_check CHECK (resource_type::text = ANY (ARRAY[
        'Account'::varchar, 'ActivityDefinition'::varchar, 'AdverseEvent'::varchar,
        'AllergyIntolerance'::varchar, 'Appointment'::varchar, 'AppointmentResponse'::varchar,
        'AuditEvent'::varchar, 'Basic'::varchar, 'Binary'::varchar,
        'BiologicallyDerivedProduct'::varchar, 'BodyStructure'::varchar, 'Bundle'::varchar,
        'CapabilityStatement'::varchar, 'CarePlan'::varchar, 'CareTeam'::varchar,
        'CatalogEntry'::varchar, 'ChargeItem'::varchar, 'ChargeItemDefinition'::varchar,
        'Claim'::varchar, 'ClaimResponse'::varchar, 'ClinicalImpression'::varchar,
        'CodeSystem'::varchar, 'Communication'::varchar, 'CommunicationRequest'::varchar,
        'CompartmentDefinition'::varchar, 'Composition'::varchar, 'ConceptMap'::varchar,
        'Condition'::varchar, 'Consent'::varchar, 'Contract'::varchar, 'Coverage'::varchar,
        'CoverageEligibilityRequest'::varchar, 'CoverageEligibilityResponse'::varchar,
        'DetectedIssue'::varchar, 'Device'::varchar, 'DeviceDefinition'::varchar,
        'DeviceMetric'::varchar, 'DeviceRequest'::varchar, 'DeviceUseStatement'::varchar,
        'DiagnosticReport'::varchar, 'DocumentManifest'::varchar, 'DocumentReference'::varchar,
        'EffectEvidenceSynthesis'::varchar, 'Encounter'::varchar, 'Endpoint'::varchar,
        'EnrollmentRequest'::varchar, 'EnrollmentResponse'::varchar, 'EpisodeOfCare'::varchar,
        'EventDefinition'::varchar, 'Evidence'::varchar, 'EvidenceVariable'::varchar,
        'ExampleScenario'::varchar, 'ExplanationOfBenefit'::varchar,
        'FamilyMemberHistory'::varchar, 'Flag'::varchar, 'Goal'::varchar,
        'GraphDefinition'::varchar, 'Group'::varchar, 'GuidanceResponse'::varchar,
        'HealthcareService'::varchar, 'ImagingStudy'::varchar, 'Immunization'::varchar,
        'ImmunizationEvaluation'::varchar, 'ImmunizationRecommendation'::varchar,
        'ImplementationGuide'::varchar, 'InsurancePlan'::varchar, 'Invoice'::varchar,
        'Library'::varchar, 'Linkage'::varchar, 'List'::varchar, 'Location'::varchar,
        'Measure'::varchar, 'MeasureReport'::varchar, 'Media'::varchar, 'Medication'::varchar,
        'MedicationAdministration'::varchar, 'MedicationDispense'::varchar,
        'MedicationKnowledge'::varchar, 'MedicationRequest'::varchar,
        'MedicationStatement'::varchar, 'MedicinalProduct'::varchar,
        'MedicinalProductAuthorization'::varchar, 'MedicinalProductContraindication'::varchar,
        'MedicinalProductIndication'::varchar, 'MedicinalProductIngredient'::varchar,
        'MedicinalProductInteraction'::varchar, 'MedicinalProductManufactured'::varchar,
        'MedicinalProductPackaged'::varchar, 'MedicinalProductPharmaceutical'::varchar,
        'MedicinalProductUndesirableEffect'::varchar, 'MessageDefinition'::varchar,
        'MessageHeader'::varchar, 'MolecularSequence'::varchar, 'NamingSystem'::varchar,
        'NutritionOrder'::varchar, 'Observation'::varchar, 'ObservationDefinition'::varchar,
        'OperationDefinition'::varchar, 'OperationOutcome'::varchar, 'Organization'::varchar,
        'OrganizationAffiliation'::varchar, 'Parameters'::varchar, 'Patient'::varchar,
        'PaymentNotice'::varchar, 'PaymentReconciliation'::varchar, 'Person'::varchar,
        'PlanDefinition'::varchar, 'Practitioner'::varchar, 'PractitionerRole'::varchar,
        'Procedure'::varchar, 'Provenance'::varchar, 'Questionnaire'::varchar,
        'QuestionnaireResponse'::varchar, 'RelatedPerson'::varchar, 'RequestGroup'::varchar,
        'ResearchDefinition'::varchar, 'ResearchElementDefinition'::varchar,
        'ResearchStudy'::varchar, 'ResearchSubject'::varchar, 'RiskAssessment'::varchar,
        'RiskEvidenceSynthesis'::varchar, 'Schedule'::varchar, 'SearchParameter'::varchar,
        'ServiceRequest'::varchar, 'Slot'::varchar, 'Specimen'::varchar,
        'SpecimenDefinition'::varchar, 'StructureDefinition'::varchar, 'StructureMap'::varchar,
        'Subscription'::varchar, 'Substance'::varchar, 'SubstanceNucleicAcid'::varchar,
        'SubstancePolymer'::varchar, 'SubstanceProtein'::varchar,
        'SubstanceReferenceInformation'::varchar, 'SubstanceSourceMaterial'::varchar,
        'SubstanceSpecification'::varchar, 'SupplyDelivery'::varchar, 'SupplyRequest'::varchar,
        'Task'::varchar, 'TerminologyCapabilities'::varchar, 'TestReport'::varchar,
        'TestScript'::varchar, 'ValueSet'::varchar, 'VerificationResult'::varchar,
        'VisionPrescription'::varchar
    ]::text[])),
    CONSTRAINT permission_scope_check CHECK (scope::text = ANY (ARRAY[
        'ALL'::varchar, 'OWN'::varchar, 'GRANTED'::varchar
    ]::text[]))
);

CREATE TABLE public.permission_service_grant (
    permission_id uuid NOT NULL,
    smart_service_id uuid NOT NULL
);

CREATE TABLE public.role (
    id uuid NOT NULL,
    created_by varchar(255),
    created_on timestamp(6) without time zone,
    name varchar(255)
);

CREATE TABLE public.smart_service (
    id uuid NOT NULL,
    created_by varchar(255),
    created_on timestamp(6) without time zone,
    client_id varchar(255),
    fhir_store_device_id varchar(255),
    jwks_endpoint varchar(255),
    name varchar(255),
    public_key varchar(512),
    status varchar(255),
    role_id uuid,
    CONSTRAINT smart_service_status_check CHECK (status::text = ANY (ARRAY[
        'PENDING'::varchar, 'APPROVED'::varchar, 'REJECTED'::varchar
    ]::text[]))
);

CREATE TABLE public.smart_service_patient_idp (
    smart_service_id uuid NOT NULL,
    identity_provider_id uuid NOT NULL
);

CREATE TABLE public.smart_service_practitioner_idp (
    smart_service_id uuid NOT NULL,
    identity_provider_id uuid NOT NULL
);

CREATE TABLE public.smart_service_related_person_idp (
    smart_service_id uuid NOT NULL,
    identity_provider_id uuid NOT NULL
);

ALTER TABLE ONLY public.smart_service
    ADD CONSTRAINT client_id_index UNIQUE (client_id);

ALTER TABLE ONLY public.identity_provider
    ADD CONSTRAINT identity_provider_pkey PRIMARY KEY (id);

ALTER TABLE ONLY public.permission
    ADD CONSTRAINT permission_pkey PRIMARY KEY (id);

ALTER TABLE ONLY public.permission_service_grant
    ADD CONSTRAINT permission_service_grant_pkey PRIMARY KEY (permission_id, smart_service_id);

ALTER TABLE ONLY public.role
    ADD CONSTRAINT role_pkey PRIMARY KEY (id);

ALTER TABLE ONLY public.smart_service_patient_idp
    ADD CONSTRAINT smart_service_patient_idp_pkey PRIMARY KEY (smart_service_id, identity_provider_id);

ALTER TABLE ONLY public.smart_service
    ADD CONSTRAINT smart_service_pkey PRIMARY KEY (id);

ALTER TABLE ONLY public.smart_service_practitioner_idp
    ADD CONSTRAINT smart_service_practitioner_idp_pkey PRIMARY KEY (smart_service_id, identity_provider_id);

ALTER TABLE ONLY public.smart_service_related_person_idp
    ADD CONSTRAINT smart_service_related_person_idp_pkey PRIMARY KEY (smart_service_id, identity_provider_id);

ALTER TABLE ONLY public.smart_service
    ADD CONSTRAINT unique_jwks_endpoint UNIQUE (jwks_endpoint);

ALTER TABLE ONLY public.permission
    ADD CONSTRAINT unique_permission UNIQUE (role_id, resource_type, operation);

ALTER TABLE ONLY public.smart_service
    ADD CONSTRAINT unique_public_key UNIQUE (public_key);

ALTER TABLE ONLY public.smart_service_related_person_idp
    ADD CONSTRAINT fk1tqyevpmkgimqnt3o671odvpk FOREIGN KEY (smart_service_id) REFERENCES public.smart_service(id);

ALTER TABLE ONLY public.smart_service_patient_idp
    ADD CONSTRAINT fk3jw6x4kivase9vtge8nbw42yk FOREIGN KEY (identity_provider_id) REFERENCES public.identity_provider(id);

ALTER TABLE ONLY public.allowed_redirect
    ADD CONSTRAINT fk4vnv1lt4xhpcy57hkeepfsfef FOREIGN KEY (smart_service_id) REFERENCES public.smart_service(id);

ALTER TABLE ONLY public.permission_service_grant
    ADD CONSTRAINT fkcgjhhrn71uynab1031epbovrx FOREIGN KEY (permission_id) REFERENCES public.permission(id);

ALTER TABLE ONLY public.smart_service
    ADD CONSTRAINT fkcosi5jmx6d18vmwqhv2h3gmr0 FOREIGN KEY (role_id) REFERENCES public.role(id);

ALTER TABLE ONLY public.permission_service_grant
    ADD CONSTRAINT fkdc1aains9omcxwoulinqyvr7j FOREIGN KEY (smart_service_id) REFERENCES public.smart_service(id);

ALTER TABLE ONLY public.smart_service_patient_idp
    ADD CONSTRAINT fkhqg7dyfxjble9mpmgygki43o1 FOREIGN KEY (smart_service_id) REFERENCES public.smart_service(id);

ALTER TABLE ONLY public.smart_service_practitioner_idp
    ADD CONSTRAINT fkjhbxxn4cy6v3n4k7s7k8n8hqg FOREIGN KEY (smart_service_id) REFERENCES public.smart_service(id);

ALTER TABLE ONLY public.smart_service_related_person_idp
    ADD CONSTRAINT fkjw4sngks1cislqtheirhg83u4 FOREIGN KEY (identity_provider_id) REFERENCES public.identity_provider(id);

ALTER TABLE ONLY public.permission
    ADD CONSTRAINT fkrvhjnns4bvlh4m1n97vb7vbar FOREIGN KEY (role_id) REFERENCES public.role(id);

ALTER TABLE ONLY public.smart_service_practitioner_idp
    ADD CONSTRAINT fks6gnups1834xpewybbufw5i7c FOREIGN KEY (identity_provider_id) REFERENCES public.identity_provider(id);
