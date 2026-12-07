// // ----------------------------------------------------------------
// // Resource of LRZa (Organization resources  imported from Chamber of Commerce database)

Instance: 8e18530e-2ce1-5dc2-b34b-7d5de91a5c07
InstanceOf: NlGfOrganization
Usage: #example
Title: "LRZa - Organization 1 - Organization"
Description: "Example: LRZa - Organization 1 - Organization"
* language = #en
* insert CustodianAssignedIdentifier("http://fhir.nl/fhir/NamingSystem/ura","11111111","http://kvk.nl", "50000535")
* name = "Huisartsenpraktijk De Linde"
* type[+] = https://www.cbs.nl/standaard-bedrijfsindeling#8621 "General medical practice activities"
* telecom[0].system = #phone
* telecom[=].value = "+3131599991"
* telecom[=].use = #work
* telecom[+].system = #email
* telecom[=].value = "info@cp1.example.org"
* telecom[=].use = #work
* address.line = "Vogelenzangweg 31"
* address.line[+].extension[0].url = "http://hl7.org/fhir/StructureDefinition/iso21090-ADXP-streetName"
* address.line[=].extension[0].valueString = "Vogelenzangweg"
* address.line[+].extension[0].url = "http://hl7.org/fhir/StructureDefinition/iso21090-ADXP-houseNumber"
* address.line[=].extension[0].valueString = "31"
* address.city = "Ulft"
* address.postalCode = "7071 PT"
* endpoint[+] = Reference(Endpoint/d6a4678b-755e-5ae3-bd36-67db6ae3d8c4) // Endpoint of this organization (Organization 1) from Data Source 1
* endpoint[+] = Reference(Endpoint/53c03a2e-53e9-4994-827c-98f6b4caf897) // Superseded Endpoint of the previous EHR system
* endpoint[+] = Reference(Endpoint/5109d912-c661-455f-b4d7-69d3390a804c) // Authorization server (metadata endpoint) of Data Source 1



Instance: ca56444f-f98c-5d9b-aad2-65a0729ac8f8
InstanceOf: NlGfOrganization
Usage: #example
Title: "LRZa - Organization 2 - Organization"
Description: "Example: LRZa - Organization 2 - Organization"
* language = #en
* insert CustodianAssignedIdentifier("http://fhir.nl/fhir/NamingSystem/ura", "22222222", "http://kvk.nl", "50000535")
* name = "Duinzicht Ziekenhuis"
* type[+].coding[+] = https://www.cbs.nl/standaard-bedrijfsindeling#8610 "Hospital activities"
* type[=].coding[+] = $sct#22232009 "Hospital"
* telecom[0].system = #phone
* telecom[=].value = "+31301234567"
* telecom[=].use = #work
* telecom[+].system = #email
* telecom[=].value = "info@cp2.example.org"
* telecom[=].use = #work
* address.line = "Catharinastraat 21"
* address.line.extension[0].url = "http://hl7.org/fhir/StructureDefinition/iso21090-ADXP-streetName"
* address.line.extension[=].valueString = "Catharinastraat"
* address.line.extension[+].url = "http://hl7.org/fhir/StructureDefinition/iso21090-ADXP-houseNumber"
* address.line.extension[=].valueString = "21"
* address.city = "Doetinchem"
* address.postalCode = "7001 BZ"
* endpoint[+] = Reference(Endpoint/1034376c-cc6e-5518-b292-e6dc24a68826) // Endpoint of this organization (Organization 2) from Data Source 2
* endpoint[+] = Reference(Endpoint/30d6d76b-389f-58b8-9d40-4311a52bdf57) // Endpoint of this organization (Organization 2) from Data Source 2
* endpoint[+] = Reference(Endpoint/7f702f1f-a5c9-5fbe-90df-82b58914f8e1) // Endpoint of this organization (Organization 2) from Data Source 2


Instance: 7c98f969-6c3b-5dd3-a18e-e9cf02c8497d
InstanceOf: NlGfOrganization
Usage: #example
Title: "LRZa - Organization 3 - Organization"
Description: "Example: LRZa - Organization 3 - Organization"
* language = #en
* insert CustodianAssignedIdentifier("http://fhir.nl/fhir/NamingSystem/ura", "33333333", "http://kvk.nl", "50000535")
* name = "Zorgcentrum De Horizon"
* type[+] = https://www.cbs.nl/standaard-bedrijfsindeling#8710 "Residential nursing care activities"
* telecom[0].system = #phone
* telecom[=].value = "+31301234567"
* telecom[=].use = #work
* telecom[+].system = #email
* telecom[=].value = "info@organization3.nl"
* telecom[=].use = #work
* address.line = "Smidsstraat 10"
* address.line.extension[0].url = "http://hl7.org/fhir/StructureDefinition/iso21090-ADXP-streetName"
* address.line.extension[=].valueString = "Smidsstraat"
* address.line.extension[+].url = "http://hl7.org/fhir/StructureDefinition/iso21090-ADXP-houseNumber"
* address.line.extension[=].valueString = "10"
* address.city = "Zelhem"
* address.postalCode = "7021 AC"
* endpoint[+] = Reference(Endpoint/588f74a0-16f1-5a8e-8d75-285dafe44bcf)
* endpoint[+] = Reference(Endpoint/fae7d741-08e7-5335-a0a6-8a279b64acac)

Instance: fe43d49a-4748-5c42-a731-e40d614be8f9
InstanceOf: NlGfOrganizationAffiliation
Usage: #example
Title: "Collaboration: Organization 1 works with Organization 2 in the region"
Description: "Example: regional collaboration of Huisartsenpraktijk De Linde (Organization 1) with Duinzicht Ziekenhuis (Organization 2). An OrganizationAffiliation grants no rights; service providers act on the basis of mandates (see GF Authentication)."
* language = #en
* insert CustodianAssignedIdentifier("urn:ietf:rfc:3986","urn:uuid:a7f6cdb4-c6c5-4dc4-b5a9-b0f95f682f01","http://fhir.nl/fhir/NamingSystem/ura", "11111111")
* active = true
* organization = Reference(Organization/8e18530e-2ce1-5dc2-b34b-7d5de91a5c07)
* participatingOrganization = Reference(Organization/ca56444f-f98c-5d9b-aad2-65a0729ac8f8)
* code = http://hl7.org/fhir/organization-role#member "Member"

Instance: c5d6c9d6-7562-589e-9b34-c20a3488daa1
InstanceOf: NlGfOrganizationAffiliation
Usage: #example
Title: "Collaboration: Organization 2 works with Organization 3 in the region"
Description: "Example: regional collaboration of Duinzicht Ziekenhuis (Organization 2) with Zorgcentrum De Horizon (Organization 3). An OrganizationAffiliation grants no rights; service providers act on the basis of mandates (see GF Authentication)."
* language = #en
* insert CustodianAssignedIdentifier("urn:ietf:rfc:3986","urn:uuid:6a41ef31-c95a-4894-a6ef-4c39d8ea3e2a","http://fhir.nl/fhir/NamingSystem/ura", "22222222")
* active = true
* organization = Reference(Organization/ca56444f-f98c-5d9b-aad2-65a0729ac8f8)
* participatingOrganization = Reference(Organization/7c98f969-6c3b-5dd3-a18e-e9cf02c8497d)
* code = http://hl7.org/fhir/organization-role#member "Member"


// Optional digital signature (Provenance) over the OrganizationAffiliation above.
// Signing is optional (see National Constraint "Mutation signing (optional)"); when present the LRZa
// Directory verifies it and it is synchronized to replicas so any party may verify it independently.
Instance: b7d9e2a1-4c3f-5a6b-8e0d-1f2a3b4c5d6e
InstanceOf: Provenance
Usage: #example
Title: "Signed Provenance for OrganizationAffiliation (Organization 2 works with Organization 3)"
Description: "Example: digital signature over the OrganizationAffiliation 'Organization 2 works with Organization 3 in the region'. The care provider (Organization 2) registered the affiliation itself and signs the stored resource version with its UZI server certificate. The detached JWS in signature.data is computed over the canonical JSON form of the OrganizationAffiliation using canonicalization type http://hl7.org/fhir/canonicalization/json#static (Resource.meta and narrative removed, then RFC 8785 JCS). See the [Mutation signing](signing.html) page for the step-by-step derivation of this value."
* language = #en
* target = Reference(OrganizationAffiliation/c5d6c9d6-7562-589e-9b34-c20a3488daa1)
* recorded = "2026-07-14T10:15:00Z"
* agent[+].type = $provenance-participant-type#author
* agent[=].who = Reference(Organization/ca56444f-f98c-5d9b-aad2-65a0729ac8f8) // care provider (Organization 2), responsible for the mutation
* agent[=].who.identifier.system = "http://fhir.nl/fhir/NamingSystem/ura" // URA register OID; the OID-URN form http://fhir.nl/fhir/NamingSystem/ura.22222222 is the certificate SAN
* agent[=].who.identifier.value = "22222222" // URA of Organization 2 (matches the certificate Subject Alternative Name)
* signature[+].type = $signature-type#1.2.840.10065.1.12.1.1 "Author's Signature"
* signature[=].when = "2026-07-14T10:15:00Z"
* signature[=].who = Reference(Organization/ca56444f-f98c-5d9b-aad2-65a0729ac8f8) // care provider signs with its certificate
* signature[=].who.identifier.system = "http://fhir.nl/fhir/NamingSystem/ura"
* signature[=].who.identifier.value = "22222222"
* signature[=].targetFormat = #"application/fhir+json;canonicalization=http://hl7.org/fhir/canonicalization/json#static"
* signature[=].sigFormat = #"application/jose"
* signature[=].data = "ZXlKaGJHY2lPaUpTVXpJMU5pSXNJblI1Y0NJNklrcFBVMFVpTENKallXNXZiaUk2SW1oMGRIQTZMeTlvYkRjdWIzSm5MMlpvYVhJdlkyRnViMjVwWTJGc2FYcGhkR2x2Ymk5cWMyOXVJM04wWVhScFl5SXNJbk5wWjFRaU9pSXlNREkyTFRBM0xURTBWREV3T2pFMU9qQXdXaUlzSW5OeVEyMXpJanBiZXlKamIyMXRTV1FpT25zaWFXUWlPaUoxY200NmIybGtPakV1TWk0NE5EQXVNVEF3TmpVdU1TNHhNaTR4TGpFaUxDSmtaWE5qSWpvaVFYVjBhRzl5SjNNZ1UybG5ibUYwZFhKbEluMTlYU3dpZURWaklqcGJJazFKU1VSa2FrTkRRV3cyWjBGM1NVSkJaMGxIUVZoUmRsTnVjamhOUVRCSFExTnhSMU5KWWpORVVVVkNRM2RWUVUxRVozaE9ha0V3UW1kT1ZrSkJUVTFNVmxKc1l6TlJaMWt5Vm5sa1IyeHRZVmRPYUdSSFZXZGlWMFl3V1RKb2NHSnRZMmRqYWtsM1RrUm9kMk50YkRKWldGSnNZVEpXTlV4dVFteGlWRUZsUm5jd2VVNXFRVE5OVkZGNFRYcEJNVTFxU21GR2R6QjZUbnBCTTAxVVVYaE5la0V4VFdwS1lVMUVaM2hPYWtFd1FtZE9Wa0pCVFUxTVZsSnNZek5SWjFreVZubGtSMnh0WVZkT2FHUkhWV2RpVjBZd1dUSm9jR0p0WTJkamFrbDNUa1JvZDJOdGJESlpXRkpzWVRKV05VeHVRbXhpVkVORFFWTkpkMFJSV1VwTGIxcEphSFpqVGtGUlJVSkNVVUZFWjJkRlVFRkVRME5CVVc5RFoyZEZRa0ZMWWxOdFkyaFVNSEppTldwd1Z6bEdiMjlVWjFsYVVqRkxLM05DVVhoM2RuSldkVFJUVVV4dVdEQXdUMXBvTWxWTFVXWkVOa1JOT1U4M2JsZFJVRzVTZGtoWlZrTkVOVXBzTldGa1ZUUkZVa2h0UlhneldXTlpZbTQ1VFhaNGIxYzJWMklyVTFReVFqaGtPRWR5Vkhab01XcDBjVzFLU1RCVVFraExNVzlVZWtoWGJGcEZkakV6ZGpWWmJXcElTMDFQU1RKTFJtMW9XblpHWVVjemJVeE5iRkU1YlRGc2JtTndaVWsyUlhoQ1JUVjBWMlZQTUZvMU16QmtaVnBHV1ZaaWJsWmhkemg0UWxwcVQwb3hNV1lyYmxwcFNVNW1UMFZUVWs5SlltSmpRVkpqVldaTGJWRnJRWE5GTkdsYWNrdE5hV05ZTVVWa1FuSlBTR3A1Yms5aVFXUkVWVFZLYUZkWVQxcEtWVVZ2Y2xobGRUQlRXamx3V0ZsWE5taFBlRXRSTldWR05WTk1abXhOYVhsYWRGbE1aMmRhWWxsdGRrRkpTa2gxTTFZM2IyRlJaVFJWVDJsNVkwZFBRa2s0TjFsYVEyWkRSRGhEUVhkRlFVRmhUMEpvVkVOQ1oycEJaRUpuVGxaSVVUUkZSbWRSVlRZNGRXNUpOWFZLVFd0dk9WVlROQzh2VDI5eGRHMU1SRTVRTkhkSWQxbEVWbEl3YWtKQ1ozZEdiMEZWTmpoMWJrazFkVXBOYTI4NVZWTTBMeTlQYjNGMGJVeEVUbEEwZDBSM1dVUldVakJVUVZGSUwwSkJWWGRCZDBWQ0wzcEJka0puVGxaSVVrVkZTMFJCYldocFVqRmpiVFEyWWpKc2EwOXFTWFZOVkZsMVRsUkpORXhxUlhWTlZFRjNUbmswZWt4cVRYVk5ha2w1VFdwSmVVMXFTWGRFVVZsS1MyOWFTV2gyWTA1QlVVVk1RbEZCUkdkblJVSkJRbmhxZVVORFdtSkNXRnBXVlZCQ1ZrcFZZelZSTm0xSU1saHpTREZ4VnpaMmNVNUJkVlJIU21JMFlXbFdNU3RFTUV4cWR6TnFiWGh5Y1Rka2VrOHJRMUJ3UVhoaFRGbHlkaThyWkRKNVZEWndkV1pPVVhncldXWjRNakV5T1d3d2RHWklZamxoWkcxNmNYWkxaR3BMY3pGVmFrUkdRV2R4ZVVGUk0ySk5VblJ1TVcxMU1UTjBXbkZPUlc1SVdtZFFSWGxsWmxnM1QzQnVSR2RFVEc1NmIwZHBOM00zTkZBNU5saHBkVVI0ZVRCQ2NYUkRVSHBwTkV4Tk4xVklkelJGV1U5dGIwRXZjbmRJTnpaS1prcFRVR0UxV2tFMGVEaDZPV3BpWVRrdlV5dE5VSGt4UnpGMVVHMUlRVlpEV2xSdlEyMU5lWE5pU0V0NllTOVZkQzlyV0ZSU1oxSlRlbXhzYnpjdkt6UllTVFJMTWxCU2QxVmtSMU51WW5KT2JXRmlkbVExYXpKcWEzVm1WSFJ5ZUZOUldrVkphRlpQU0ZRNFJUVmxSR3N4U3paR05VbE1XRTQ1VG1kNmJVMDRZV04zTWtWNVNGbG5QU0pkZlEuLkZCU01lRW1vZDRyMjJXUERodUlEQnZOaTdESHQwY2RaT251UHVFQjFOVkhmSTFZdmpwVnF5NlVmV2tVRW9vdGZ3ZzEyc0g2MnRzbTkzeWRHMDE2bGNSSUZLdVl0MEdWSldmMTJFX2FfMHl0dVFpckFlUkR3SEFWZU13ek1NQnk1QVpfUEJhdUpGa1d5Z09XR1J3UVhDZVFPTEZ0U2NscTVpZzFQWjVuMHJfR1RPYVV0TVJQbC1hellqWGxnd2R0Q3dvUEFLcnYzVVBiTldwOXlEdmRnTUVidVhLOHRHcGtLNUhyTXR1NHZUNmk3YVRHWV9aRmtqRTVTN3FqY1NIaUNUNjBLU1VIYXpRZlM5UWNibFUzMUV6NlJ0NFBoY3J0WmVmWm1VZ3paNWFucm1Qc0hZTzBCWjhaWkc2UU8yVVg5UkJ5SGdabWl3aXA5ZmgyclIxcjNOUQ=="


Instance: 8ee51b54-bafb-562d-87d1-9429f8bbfc1b
InstanceOf: NlGfOrganizationAffiliation
Usage: #example
Title: "Collaboration: Organization 3 works with Organization 1 in the region"
Description: "Example: regional collaboration of Zorgcentrum De Horizon (Organization 3) with Huisartsenpraktijk De Linde (Organization 1). An OrganizationAffiliation grants no rights; service providers act on the basis of mandates (see GF Authentication)."
* language = #en
* insert CustodianAssignedIdentifier("urn:ietf:rfc:3986","urn:uuid:7f420cc6-8f8a-4c8f-b0d9-bc6f121d83f4","http://fhir.nl/fhir/NamingSystem/ura", "33333333")
* active = true
* organization = Reference(Organization/7c98f969-6c3b-5dd3-a18e-e9cf02c8497d)
* participatingOrganization = Reference(Organization/8e18530e-2ce1-5dc2-b34b-7d5de91a5c07)
* code = http://hl7.org/fhir/organization-role#member "Member"


// // ----------------------------------------------------------------
// // Resource from Data Source Organization 1


Instance: d6a4678b-755e-5ae3-bd36-67db6ae3d8c4
InstanceOf: NlGfEndpoint
Usage: #example
Title: "Organization 1 - Endpoint"
Description: "Example: Organization 1 - Endpoint"
* language = #en
* insert CustodianAssignedIdentifier("urn:ietf:rfc:3986","urn:uuid:59654248-477c-4694-b156-e0042f0765a6","http://fhir.nl/fhir/NamingSystem/ura", "11111111")
* status = #active

* payloadType[+].coding = nl-gf-data-categories-cs#AdvanceDirective "Advance Directive"
* payloadMimeType[+] = #"application/fhir+json; fhirversion=4.0"
* connectionType = $endpoint-connection-type#hl7-fhir-rest
* name = "FHIR Endpoint 1"
* period.start = "2024-01-15"
* managingOrganization.identifier.system = "http://kvk.nl"
* managingOrganization.identifier.value = "51494752"
* managingOrganization.display = "ZorgICT Noord B.V."
* contact[0].system = #phone
* contact[=].value = "+3131599991"
* contact[=].use = #work
* contact[+].system = #email
* contact[=].value = "info@cp1.example.org"
* contact[=].use = #work
* address = "https://cp1-test.example.org/fhirr4"

Instance: a1f3c0d2-9b47-5e18-8c6a-2d4f7e1b9a03
InstanceOf: NlGfEndpoint
Usage: #example
Title: "Organization 1 - Endpoint (STU3 and R4)"
Description: "Example: a single FHIR endpoint that advertises support for both FHIR STU3 (3.0) and R4 (4.0). A payload-version migration therefore does not require a separate endpoint; a Query Client selects the version it needs via the fhirversion MIME parameter."
* language = #en
* insert CustodianAssignedIdentifier("urn:ietf:rfc:3986","urn:uuid:7b2d9e64-3a1c-4f08-9d52-c1a8e0f4b7d9","http://fhir.nl/fhir/NamingSystem/ura", "11111111")
* status = #active

* payloadType[+].coding = nl-gf-data-categories-cs#AdvanceDirective "Advance Directive"
* payloadMimeType[+] = #"application/fhir+json; fhirversion=3.0"
* payloadMimeType[+] = #"application/fhir+json; fhirversion=4.0"
* connectionType = $endpoint-connection-type#hl7-fhir-rest
* name = "FHIR Endpoint 1 (STU3 + R4)"
* managingOrganization.identifier.system = "http://kvk.nl"
* managingOrganization.identifier.value = "51494752"
* managingOrganization.display = "ZorgICT Noord B.V."
* address = "https://cp1-test.example.org/fhir"


Instance: 53c03a2e-53e9-4994-827c-98f6b4caf897
InstanceOf: NlGfEndpoint
Usage: #example
Title: "Organization 1 - Endpoint (superseded)"
Description: "Example: superseded Endpoint of the previous EHR system of Organization. Period.end marks the cutover to the replacing Endpoint and the status was set to off after the old system was decommissioned."
* language = #en
* insert CustodianAssignedIdentifier("urn:ietf:rfc:3986","urn:uuid:88037f33-3bc5-4e93-8735-091f0f3d1b76","http://fhir.nl/fhir/NamingSystem/ura", "11111111")
* status = #off

* payloadType[+].coding = nl-gf-data-categories-cs#AdvanceDirective "Advance Directive"
* payloadMimeType[+] = #application/fhir+json
* connectionType = $endpoint-connection-type#hl7-fhir-rest
* name = "FHIR Endpoint 1 (previous EHR system)"
* period.start = "2023-01-15"
* period.end = "2024-01-14"
* managingOrganization.identifier.system = "http://kvk.nl"
* managingOrganization.identifier.value = "51494752"
* managingOrganization.display = "ZorgICT Noord B.V."
* contact[0].system = #email
* contact[=].value = "info@cp1.example.org"
* contact[=].use = #work
* address = "https://cp1-old.example.org/fhir"

Instance: 5109d912-c661-455f-b4d7-69d3390a804c
InstanceOf: NlGfEndpoint
Usage: #example
Title: "Organization 1 - Endpoint (authorization server)"
Description: "Example: the authorization server that protects the FHIR endpoints of Organization 1. The connectionType identifies the OAuth 2.0 flavor (Nuts), the address points to the metadata endpoint of the authorization server, and the payloadType is none."
* language = #en
* insert CustodianAssignedIdentifier("urn:ietf:rfc:3986","urn:uuid:6267e7bc-4fc1-41f6-9998-658bdb384ae1","http://fhir.nl/fhir/NamingSystem/ura", "11111111")
* status = #active
* payloadType[+].coding = $endpoint-payload-type#none "None"
* connectionType = nl-gf-authorization-server-cs#oauth-nuts "OAuth 2.0 NUTS"
* name = "Authorization server"
* period.start = "2024-01-15"
* managingOrganization.identifier.system = "http://kvk.nl"
* managingOrganization.identifier.value = "51494752"
* managingOrganization.display = "ZorgICT Noord B.V."
* address = "https://auth.cp1-test.example.org/.well-known/oauth-authorization-server"

// // ----------------------------------------------------------------
// // Resource from Data Source Organization 2

Instance: 1034376c-cc6e-5518-b292-e6dc24a68826
InstanceOf: NlGfEndpoint
Usage: #example
Title: "Organization 2 - Endpoint FHIR R4"
Description: "Example: Organization 2 - Endpoint FHIR R4"
* language = #en
* insert CustodianAssignedIdentifier("urn:ietf:rfc:3986","urn:uuid:430f7379-8ec2-4e55-b096-919995da61e2","http://fhir.nl/fhir/NamingSystem/ura", "22222222")
* status = #active

* payloadType[+].coding = nl-gf-data-categories-cs#AdvanceDirective "Advance Directive"
* payloadMimeType[+] = #"application/fhir+json; fhirversion=4.0"
* connectionType = $endpoint-connection-type#hl7-fhir-rest
* name = "FHIR Endpoint 2"
* managingOrganization.identifier.system = "http://kvk.nl"
* managingOrganization.identifier.value = "08013836"
* managingOrganization.display = "Zorgsoftware Midden B.V."
* contact[0].system = #phone
* contact[=].value = "+3131599991"
* contact[=].use = #work
* contact[+].system = #email
* contact[=].value = "info@examplesoft.example.org"
* contact[=].use = #work
* address = "https://cp2-test.example.org/fhirr4"

Instance: 30d6d76b-389f-58b8-9d40-4311a52bdf57
InstanceOf: NlGfEndpoint
Usage: #example
Title: "Organization 2 - Endpoint DICOM-WADO-RS"
Description: "Example: Organization 2 - Endpoint DICOM-WADO-RS"
* language = #en
* insert CustodianAssignedIdentifier("urn:ietf:rfc:3986","urn:uuid:d4c1d657-67a9-471c-9732-9c042e9a6d43","http://fhir.nl/fhir/NamingSystem/ura", "22222222")
* status = #active
* payloadType[+].coding = nl-gf-data-categories-cs#Imaging "Imaging"
* connectionType = $endpoint-connection-type#dicom-wado-rs
* name = "DICOM-WADO-RS Endpoint"
* managingOrganization.identifier.system = "http://kvk.nl"
* managingOrganization.identifier.value = "08013836"
* managingOrganization.display = "Zorgsoftware Midden B.V."
* contact[0].system = #phone
* contact[=].value = "+3131599991"
* contact[=].use = #work
* contact[+].system = #email
* contact[=].value = "info@examplesoft.example.org"
* contact[=].use = #work
* address = "https://cp2-test.example.org/dicom-wado-rs"

Instance: 7f702f1f-a5c9-5fbe-90df-82b58914f8e1
InstanceOf: NlGfEndpoint
Usage: #example
Title: "Organization 2 - Endpoint FHIR STU3"
Description: "Example: Organization 2 - Endpoint FHIR STU3"
* language = #en
* insert CustodianAssignedIdentifier("urn:ietf:rfc:3986","urn:uuid:2427ca0c-8a29-4a6a-aabd-50cf02f587a7","http://fhir.nl/fhir/NamingSystem/ura", "22222222")
* status = #active

* payloadType[+].coding = nl-gf-data-categories-cs#Request "Requests, transfers and orders"
* payloadType[+].coding = nl-gf-data-categories-cs#Procedure "Procedure"
* payloadType[+].coding = nl-gf-data-categories-cs#Patient "Patient"
* payloadType[+].coding = nl-gf-data-categories-cs#ObservationVitalSigns "Observation (category: Vital Signs)"
* payloadType[+].coding = nl-gf-data-categories-cs#ObservationLaboratory "Observation (category: Laboratory)"
* payloadType[+].coding = nl-gf-data-categories-cs#MedicationUse "Medication Use"
* payloadType[+].coding = nl-gf-data-categories-cs#MedicationRequest "Medication Request"
* payloadType[+].coding = nl-gf-data-categories-cs#Nutrition "Nutrition"
* payloadType[+].coding = nl-gf-data-categories-cs#Imaging "Imaging"
* payloadType[+].coding = nl-gf-data-categories-cs#Episode "Episodes of care and care plans"
* payloadType[+].coding = nl-gf-data-categories-cs#Encounter "Encounter"
* payloadType[+].coding = nl-gf-data-categories-cs#DiagnosticReport "Diagnostic Report"
* payloadType[+].coding = nl-gf-data-categories-cs#Condition "Condition"
* payloadType[+].coding = nl-gf-data-categories-cs#AllergyIntolerance "Allergy Intolerance"
* payloadMimeType[+] = #"application/fhir+json; fhirversion=3.0"
* connectionType = $endpoint-connection-type#hl7-fhir-rest
* name = "FHIR Endpoint 2 (health records)"
* managingOrganization.identifier.system = "http://kvk.nl"
* managingOrganization.identifier.value = "08013836"
* managingOrganization.display = "Zorgsoftware Midden B.V."
* contact[0].system = #phone
* contact[=].value = "+3131599991"
* contact[=].use = #work
* contact[+].system = #email
* contact[=].value = "info@examplesoft.example.org"
* contact[=].use = #work
* address = "https://cp2-test.example.org/fhirstu3"

Instance: 01b4a250-f331-477e-8762-1ad392473c63
InstanceOf: CustodianAssignedIdentifier
Usage: #inline
Title: "CustodianAssignedIdentifier for a HealthcareService registered at CiBG (responsible for the LRZa Directory)"
* system = "urn:ietf:rfc:3986"
* value = "urn:uuid:5cb05355-474b-4d30-8b0e-a9ca574b8274"
* use = #official
* assigner.identifier.system = "http://fhir.nl/fhir/NamingSystem/ura"
* assigner.identifier.value = "22222222"
* assigner.identifier.type = $provenance-participant-type#custodian

Instance: 11d46e82-1566-5772-8404-563aa31c3846
InstanceOf: NlGfHealthcareService
Usage: #example
Title: "Organization 2 - HealthcareService Polikliniek 't Vaatje"
Description: "Example consultation healthcare service named Polikliniek 't Vaatje at Organization 2."
* language = #en
* identifier = 01b4a250-f331-477e-8762-1ad392473c63
// * insert CustodianAssignedIdentifier("urn:ietf:rfc:3986","urn:uuid:5cb05355-474b-4d30-8b0e-a9ca574b8274","http://fhir.nl/fhir/NamingSystem/ura", "22222222")
* active = true
* providedBy = Reference(Organization/ca56444f-f98c-5d9b-aad2-65a0729ac8f8)
* active = true
* name = "Polikliniek 't Vaatje"
* type.coding[+] = NlGfServicetypeCS#10087 "Vascular surgery"
* type.coding[+] = $service-type#397 "Outpatients"
* type.coding[+] = NlGfServicetypeCS#10090 "Varicose veins"
* type[+] = NlGfServicetypeCS#10089 "Peripheral Arterial Disease (PAD)"
* specialty[+].coding = $sct#394609007 "Surgery-general"
* coverageArea[+].type = "Location"
* coverageArea[=].identifier.system = "https://www.cbs.nl/postcode"
* coverageArea[=].identifier.value = "PC4-4201"
* coverageArea[=].display = "Postal code 4201 (Gorinchem)"
* coverageArea[+].type = "Location"
* coverageArea[=].identifier.system = "https://www.cbs.nl/postcode"
* coverageArea[=].identifier.value = "PC4-4204"
* coverageArea[=].display = "Postal code 4204 (Gorinchem)"
* coverageArea[+].type = "Location"
* coverageArea[=].identifier.system = "https://www.cbs.nl/postcode"
* coverageArea[=].identifier.value = "PC4-4205"
* coverageArea[=].display = "Postal code 4205 (Gorinchem)"
* coverageArea[+].type = "Location"
* coverageArea[=].identifier.system = "https://www.cbs.nl/postcode"
* coverageArea[=].identifier.value = "PC4-4206"
* coverageArea[=].display = "Postal code 4206 (Gorinchem)"
* coverageArea[+].type = "Location"
* coverageArea[=].identifier.system = "https://www.cbs.nl/postcode"
* coverageArea[=].identifier.value = "PC4-4141"
* coverageArea[=].display = "Postal code 4141 (Leerdam)"
* coverageArea[+].type = "Location"
* coverageArea[=].identifier.system = "https://www.cbs.nl/postcode"
* coverageArea[=].identifier.value = "PC4-4142"
* coverageArea[=].display = "Postal code 4142 (Leerdam)"

Instance: d5cc8cb0-9ea2-5100-bd1b-d3d60075aee2
InstanceOf: NlGfHealthcareService
Usage: #example
Title: "Organization 2 - HealthcareService Neurochirurgie"
Description: "Example: Organization 2 - HealthcareService Neurochirurgie"
* language = #en
* insert CustodianAssignedIdentifier("urn:ietf:rfc:3986","urn:uuid:c79125e5-739f-4238-959c-cd5872518c1f","http://fhir.nl/fhir/NamingSystem/ura", "22222222")
* active = true
* providedBy = Reference(Organization/ca56444f-f98c-5d9b-aad2-65a0729ac8f8)
* active = true
* name = "Neurochirurgie"
* type.coding[+] = NlGfServicetypeCS#10276 "Neurology - neurosurgery"
* type.coding[+] = $service-type#216 "Neurosurgery"
* type.coding[+] = NlGfServicetypeCS#10287 "Radicular syndrome"
* type.coding[+] = NlGfServicetypeCS#10279 "Cerebrovascular conditions"
* specialty[+].coding = $sct#394610002 "Surgery-Neurosurgery"
* coverageArea[+].type = "Location"
* coverageArea[=].identifier.system = "https://www.cbs.nl/postcode"
* coverageArea[=].identifier.value = "PV-Zuid-Holland"
* coverageArea[=].display = "Province Zuid-Holland"
* coverageArea[+].type = "Location"
* coverageArea[=].identifier.system = "https://www.cbs.nl/postcode"
* coverageArea[=].identifier.value = "PV-Utrecht"
* coverageArea[=].display = "Province Utrecht"

Instance: 3b09ed4b-bd16-5562-b529-1ab18082cac8
InstanceOf: NlGfHealthcareService
Usage: #example
Title: "Organization 2 - HealthcareService Orthopedie"
Description: "Example: Organization 2 - HealthcareService Orthopedie"
* language = #en
* insert CustodianAssignedIdentifier("urn:ietf:rfc:3986","urn:uuid:9d47ca45-4166-4531-a23d-ef5fa613ece4","http://fhir.nl/fhir/NamingSystem/ura", "22222222")
* active = true
* providedBy = Reference(Organization/ca56444f-f98c-5d9b-aad2-65a0729ac8f8)
* active = true
* name = "Orthopedie"
* type.coding[+] = NlGfServicetypeCS#10305 "Orthopaedics"
* type.coding[+] = $service-type#218 "Orthopaedic Surgery"
* type.coding[+] = NlGfServicetypeCS#10306 "Joint conditions"
* type.coding[+] = NlGfServicetypeCS#10323 "Traumatology"
* specialty[+].coding = $sct#394801008 "Surgery-Trauma and orthopedics"

Instance: 02b32653-f18e-5e09-bab4-f49579d4f261
InstanceOf: NlGfHealthcareService
Usage: #example
Title: "Organization 2 - HealthcareService Interne Geneeskunde"
Description: "Example: Organization 2 - HealthcareService Interne Geneeskunde"
* language = #en
* insert CustodianAssignedIdentifier("urn:ietf:rfc:3986","urn:uuid:f6a508bd-9455-4afa-aad0-baec0833602d","http://fhir.nl/fhir/NamingSystem/ura", "22222222")
* active = true
* providedBy = Reference(Organization/ca56444f-f98c-5d9b-aad2-65a0729ac8f8)
* active = true
* name = "Interne Geneeskunde"
* type.coding[+] = NlGfServicetypeCS#10155 "Internal medicine"
* type.coding[+] = $service-type#382 "Medical Services"
* type.coding[+] = NlGfServicetypeCS#10158 "Endocrine conditions"
* type.coding[+] = NlGfServicetypeCS#10175 "Vascular conditions"
* specialty[+].coding = $sct#419192003 "Internal medicine"


Instance: 984b07e8-9165-5c12-a4f3-770bde81ac07
InstanceOf: NlGfHealthcareService
Usage: #example
Title: "Organization 2 - HealthcareService Geriatrie"
Description: "Example: Organization 2 - HealthcareService Geriatrie"
* language = #en
* insert CustodianAssignedIdentifier("urn:ietf:rfc:3986","urn:uuid:120325af-083c-40ee-b16e-01230fe65655","http://fhir.nl/fhir/NamingSystem/ura", "22222222")
* active = true
* providedBy = Reference(Organization/ca56444f-f98c-5d9b-aad2-65a0729ac8f8)
* active = true
* name = "Geriatrie"
* type.coding[+] = NlGfServicetypeCS#10110 "Geriatrics"
* type.coding[+] = $service-type#171 "Geriatric Medicine"
* type.coding[+] = NlGfServicetypeCS#10114 "Memory disorder / dementia"
* type.coding[+] = NlGfServicetypeCS#10112 "Functional decline"
* specialty[+].coding = $sct#394811001 "Geriatric medicine"

Instance: 9c55a4a8-dda1-59d0-bee5-eae2ca4a917b
InstanceOf: NlGfHealthcareService
Usage: #example
Title: "Organization 2 - HealthcareService Urologie"
Description: "Example: Organization 2 - HealthcareService Urologie"
* language = #en
* insert CustodianAssignedIdentifier("urn:ietf:rfc:3986","urn:uuid:08013141-16b2-42a0-8c9a-af57cee5511b","http://fhir.nl/fhir/NamingSystem/ura", "22222222")
* active = true
* providedBy = Reference(Organization/ca56444f-f98c-5d9b-aad2-65a0729ac8f8)
* active = true
* name = "Urologie"
* type.coding[+] = NlGfServicetypeCS#10386 "Urology"
* type.coding[+] = $service-type#222 "Urology"
* type.coding[+] = NlGfServicetypeCS#10395 "Urinary tract infection"
* type.coding[+] = NlGfServicetypeCS#10399 "Elevated PSA"
* specialty[+].coding = $sct#394612005 "Urology"



// // ----------------------------------------------------------------
// // Resource from Data Source Organization 3

Instance: e1ce0872-8a80-5fdd-8b30-a3b2203ef46b
InstanceOf: NlGfOrganization
Usage: #example
Title: "Organization 3 - Organization Nursing department"
Description: "Nursing department at Organization 3"
* language = #en
* insert CustodianAssignedIdentifier("urn:ietf:rfc:3986","urn:uuid:631cf10e-42d6-4165-9907-11e2333d4a85","http://fhir.nl/fhir/NamingSystem/ura", "33333333")
* name = "Nursing department at Organization 3"
* type[+] = https://www.cbs.nl/standaard-bedrijfsindeling#8710 "Residential nursing care activities"
* partOf = Reference(Organization/7c98f969-6c3b-5dd3-a18e-e9cf02c8497d)

Instance: bbec4d2a-1be2-539b-817e-f85ef6e895f2
InstanceOf: NlGfLocation
Usage: #example
Title: "Organization 3 - Location Main Building"
Description: "Example: Organization 3 - Location Main Building"
* language = #en
* insert CustodianAssignedIdentifier("http://kvk.nl","990064773193","http://kvk.nl", "50000535")
* status = #active
* name = "Main Building"
* type = $v3-RoleCode#SNF "Skilled nursing facility"
* physicalType = $location-physical-type#bu "Building"
* managingOrganization = Reference(Organization/7c98f969-6c3b-5dd3-a18e-e9cf02c8497d)
* address.line = "Smidsstraat 10"
* address.city = "Zelhem"
* address.postalCode = "7021 AC"
* address.country = "NL"

Instance: f37e7fdb-21b9-54ac-bd36-70c56f2f09c7
InstanceOf: NlGfLocation
Usage: #example
Title: "Organization 3 - Location Verpleeghuis Weltevree"
Description: "Example location Verpleeghuis Weltevree managed by the nursing department of Organization 3."
* language = #en
* insert CustodianAssignedIdentifier("http://kvk.nl","990064773194","http://kvk.nl", "50000535")
* status = #active
* name = "Verpleeghuis Weltevree"
* type = $v3-RoleCode#SNF "Skilled nursing facility"
* physicalType = $location-physical-type#bu "Building"
* managingOrganization = Reference(Organization/e1ce0872-8a80-5fdd-8b30-a3b2203ef46b)
* address.city = "Doetinchem"
* address.country = "NL"

Instance: 588f74a0-16f1-5a8e-8d75-285dafe44bcf
InstanceOf: NlGfEndpoint
Usage: #example
Title: "Organization 3 - Endpoint FHIR R4"
Description: "Example: Organization 3 - Endpoint FHIR R4"
* language = #en
* insert CustodianAssignedIdentifier("urn:ietf:rfc:3986","urn:uuid:8f224548-6d50-44b6-82c5-75826ee0900f","http://fhir.nl/fhir/NamingSystem/ura", "33333333")
* status = #active

* payloadType[+].coding = nl-gf-data-categories-cs#AdvanceDirective "Advance Directive"
* payloadMimeType[+] = #"application/fhir+json; fhirversion=4.0"
* connectionType = $endpoint-connection-type#hl7-fhir-rest
* name = "FHIR Endpoint 3"
* managingOrganization.identifier.system = "http://kvk.nl"
* managingOrganization.identifier.value = "34270859"
* managingOrganization.display = "Zorgdata Zuid B.V."
* contact[0].system = #phone
* contact[=].value = "+3131599991"
* contact[=].use = #work
* contact[+].system = #email
* contact[=].value = "info@example.org"
* contact[=].use = #work
* address = "https://cp3-test.example.org/fhirr4"

Instance: fae7d741-08e7-5335-a0a6-8a279b64acac
InstanceOf: NlGfEndpoint
Usage: #example
Title: "Organization 3 - Endpoint FHIR STU3"
Description: "Example: Organization 3 - Endpoint FHIR STU3"
* language = #en
* insert CustodianAssignedIdentifier("urn:ietf:rfc:3986","urn:uuid:72a349cc-7336-4a91-873d-fc9349769e1a","http://fhir.nl/fhir/NamingSystem/ura", "33333333")
* status = #active

* payloadType[+].coding = nl-gf-data-categories-cs#Request "Requests, transfers and orders"
* payloadType[+].coding = nl-gf-data-categories-cs#Procedure "Procedure"
* payloadType[+].coding = nl-gf-data-categories-cs#Patient "Patient"
* payloadType[+].coding = nl-gf-data-categories-cs#ObservationVitalSigns "Observation (category: Vital Signs)"
* payloadType[+].coding = nl-gf-data-categories-cs#ObservationLaboratory "Observation (category: Laboratory)"
* payloadType[+].coding = nl-gf-data-categories-cs#MedicationUse "Medication Use"
* payloadType[+].coding = nl-gf-data-categories-cs#MedicationRequest "Medication Request"
* payloadType[+].coding = nl-gf-data-categories-cs#Nutrition "Nutrition"
* payloadType[+].coding = nl-gf-data-categories-cs#Imaging "Imaging"
* payloadType[+].coding = nl-gf-data-categories-cs#Episode "Episodes of care and care plans"
* payloadType[+].coding = nl-gf-data-categories-cs#Encounter "Encounter"
* payloadType[+].coding = nl-gf-data-categories-cs#DiagnosticReport "Diagnostic Report"
* payloadType[+].coding = nl-gf-data-categories-cs#Condition "Condition"
* payloadType[+].coding = nl-gf-data-categories-cs#AllergyIntolerance "Allergy Intolerance"
* payloadMimeType[+] = #"application/fhir+json; fhirversion=3.0"
* connectionType = $endpoint-connection-type#hl7-fhir-rest
* name = "FHIR Endpoint 3 (health records)"
* managingOrganization.identifier.system = "http://kvk.nl"
* managingOrganization.identifier.value = "34270859"
* managingOrganization.display = "Zorgdata Zuid B.V."
* contact[0].system = #phone
* contact[=].value = "+3131599991"
* contact[=].use = #work
* contact[+].system = #email
* contact[=].value = "info@example.org"
* contact[=].use = #work
* address = "https://cp3-test.example.org/fhirstu3"


Instance: 96ab9671-f048-55b7-9dcd-dc2596a0a3e9
InstanceOf: NlGfHealthcareService
Usage: #example
Title: "Organization 3 - HealthcareService Geriatrie"
Description: "Example: Organization 3 - HealthcareService Geriatrie"
* language = #en
* insert CustodianAssignedIdentifier("urn:ietf:rfc:3986","urn:uuid:4fcf98c7-b198-4d61-8b3e-5ea39e33c405","http://fhir.nl/fhir/NamingSystem/ura", "33333333")
* active = true
* providedBy = Reference(Organization/7c98f969-6c3b-5dd3-a18e-e9cf02c8497d)
* active = true
* name = "Geriatrie"
* type.coding[+] = NlGfServicetypeCS#10110 "Geriatrics"
* type.coding[+] = $service-type#171 "Geriatric Medicine"
* type.coding[+] = NlGfServicetypeCS#10114 "Memory disorder / dementia"
* type.coding[+] = NlGfServicetypeCS#10112 "Functional decline"
* specialty[+].coding = $sct#394811001 "Geriatric medicine"


Instance: 4cec3d3b-5676-52aa-8c99-f4c7aecebc12
InstanceOf: NlGfHealthcareService
Usage: #example
Title: "Organization 3 - HealthcareService Verpleging"
Description: "Example: Organization 3 - HealthcareService Verpleging"
* language = #en
* insert CustodianAssignedIdentifier("urn:ietf:rfc:3986","urn:uuid:b48826dc-2d58-479a-bfd3-80b7a9d69757","http://fhir.nl/fhir/NamingSystem/ura", "33333333")
* active = true
* providedBy = Reference(Organization/e1ce0872-8a80-5fdd-8b30-a3b2203ef46b)
* name = "Verpleging"
* location[+] = Reference(Location/f37e7fdb-21b9-54ac-bd36-70c56f2f09c7)
* location[+] = Reference(Location/bbec4d2a-1be2-539b-817e-f85ef6e895f2)
* coverageArea[+].type = "Location"
* coverageArea[=].identifier.system = "https://www.cbs.nl/postcode"
* coverageArea[=].identifier.value = "PC4-4201"
* coverageArea[=].display = "Postal code 4201 (Gorinchem)"
* coverageArea[+].type = "Location"
* coverageArea[=].identifier.system = "https://www.cbs.nl/postcode"
* coverageArea[=].identifier.value = "PC4-4204"
* coverageArea[=].display = "Postal code 4204 (Gorinchem)"
* coverageArea[+].type = "Location"
* coverageArea[=].identifier.system = "https://www.cbs.nl/postcode"
* coverageArea[=].identifier.value = "PC4-4205"
* coverageArea[=].display = "Postal code 4205 (Gorinchem)"
* coverageArea[+].type = "Location"
* coverageArea[=].identifier.system = "https://www.cbs.nl/postcode"
* coverageArea[=].identifier.value = "PC4-4206"
* coverageArea[=].display = "Postal code 4206 (Gorinchem)"
* coverageArea[+].type = "Location"
* coverageArea[=].identifier.system = "https://www.cbs.nl/postcode"
* coverageArea[=].identifier.value = "PC4-4141"
* coverageArea[=].display = "Postal code 4141 (Leerdam)"
* coverageArea[+].type = "Location"
* coverageArea[=].identifier.system = "https://www.cbs.nl/postcode"
* coverageArea[=].identifier.value = "PC4-4142"
* coverageArea[=].display = "Postal code 4142 (Leerdam)"
* type.coding[+] = $service-type#59 "Nursing"
* type[=].coding[+] = NlGfServicetypeCS#10412 "Nursing"
* type[=].extension[supportedActivityDefinitions].valueCanonical = Canonical(nl-gf-nursing-care-6VV)
* type.coding[+] = NlGfServicetypeCS#10411 "Specialist nursing"
* type.coding[+] = NlGfServicetypeCS#10493 "10VV: Protected stay with intensive palliative terminal care"
* type.coding[+] = NlGfServicetypeCS#10486 "5VV: Protected living with intensive dementia care"
* type.coding[+] = NlGfServicetypeCS#10487 "6VV: Protected living with intensive personal care and nursing"
* type.coding[+] = NlGfServicetypeCS#10488 "7VV: Protected living with very intensive care due to specific conditions, with emphasis on support"
* type.coding[+] = NlGfServicetypeCS#10489 "8VV: Protected living with very intensive care due to specific conditions, with emphasis on personal care/nursing"


// // ----------------------------------------------------------------
// // Resulting Bundle for Query Directory

// Instance: 4003c5d1-984c-5c63-88f6-d09a67199c10
// InstanceOf: Bundle
// Usage: #example
// Title: "Bundle of care services in Query Directory"
// Description: "This bundle contains all care services from each Administration Directory for the Query Directory example"
// * type = #transaction
// * insert BundleEntryPUT(urn:uuid:,Organization, 8e18530e-2ce1-5dc2-b34b-7d5de91a5c07)
// * insert BundleEntryPUT(urn:uuid:,Organization, ca56444f-f98c-5d9b-aad2-65a0729ac8f8)
// * insert BundleEntryPUT(urn:uuid:,Organization, 7c98f969-6c3b-5dd3-a18e-e9cf02c8497d)


// * insert BundleEntryPUT(urn:uuid:,Endpoint, d6a4678b-755e-5ae3-bd36-67db6ae3d8c4)
// * insert BundleEntryPUT(urn:uuid:,OrganizationAffiliation, fe43d49a-4748-5c42-a731-e40d614be8f9)

// * insert BundleEntryPUT(urn:uuid:,Endpoint, 1034376c-cc6e-5518-b292-e6dc24a68826)
// * insert BundleEntryPUT(urn:uuid:,Endpoint, 30d6d76b-389f-58b8-9d40-4311a52bdf57)
// * insert BundleEntryPUT(urn:uuid:,Endpoint, 7f702f1f-a5c9-5fbe-90df-82b58914f8e1)
// * insert BundleEntryPUT(urn:uuid:,HealthcareService, 11d46e82-1566-5772-8404-563aa31c3846)
// * insert BundleEntryPUT(urn:uuid:,HealthcareService, d5cc8cb0-9ea2-5100-bd1b-d3d60075aee2)
// * insert BundleEntryPUT(urn:uuid:,HealthcareService, 3b09ed4b-bd16-5562-b529-1ab18082cac8)
// * insert BundleEntryPUT(urn:uuid:,HealthcareService, 02b32653-f18e-5e09-bab4-f49579d4f261)
// * insert BundleEntryPUT(urn:uuid:,HealthcareService, 984b07e8-9165-5c12-a4f3-770bde81ac07)
// * insert BundleEntryPUT(urn:uuid:,HealthcareService, 9c55a4a8-dda1-59d0-bee5-eae2ca4a917b)
// * insert BundleEntryPUT(urn:uuid:,OrganizationAffiliation, c5d6c9d6-7562-589e-9b34-c20a3488daa1)

// * insert BundleEntryPUT(urn:uuid:,Organization, e1ce0872-8a80-5fdd-8b30-a3b2203ef46b)
// * insert BundleEntryPUT(urn:uuid:,Location, bbec4d2a-1be2-539b-817e-f85ef6e895f2)
// * insert BundleEntryPUT(urn:uuid:,Location, f37e7fdb-21b9-54ac-bd36-70c56f2f09c7)
// * insert BundleEntryPUT(urn:uuid:,Endpoint, 588f74a0-16f1-5a8e-8d75-285dafe44bcf)
// * insert BundleEntryPUT(urn:uuid:,Endpoint, fae7d741-08e7-5335-a0a6-8a279b64acac)
// * insert BundleEntryPUT(urn:uuid:,HealthcareService, 96ab9671-f048-55b7-9dcd-dc2596a0a3e9)
// * insert BundleEntryPUT(urn:uuid:,HealthcareService, 4cec3d3b-5676-52aa-8c99-f4c7aecebc12)
// * insert BundleEntryPUT(urn:uuid:,OrganizationAffiliation, 8ee51b54-bafb-562d-87d1-9429f8bbfc1b)
