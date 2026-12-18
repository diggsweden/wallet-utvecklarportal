---
# SPDX-FileCopyrightText: 2026 Digg - Agency for Digital Government
#
# SPDX-License-Identifier: CC0-1.0

layout: default
title: Stöd för OpenID4VP
description: Plånboksappens stöd för OpenID for Verifiable Presentations (OpenID4VP).
---

# Stöd för OpenID4VP

Denna sida beskriver vilka delar av
[OpenID for Verifiable Presentations (OpenID4VP)](https://openid.net/specs/openid-4-verifiable-presentations-1_0.html)
som plånboksappen stöder i dagsläget.

Tekniska termer från specifikationen behålls på engelska för att undvika tvetydigheter.

Observera att dokumentet inte är komplett och uppdateras löpande i takt med att stödet i appen utökas.

## Innehåll

{: .page-toc}

1. [Authorization request](#authorization-request)
   - [1.1 Parametrar](#parametrar)
   - [1.2 Scope values](#scope-values)
   - [1.3 Response type vp_token](#response-type-vp-token)
   - [1.4 Client identifiers och prefixes](#client-identifiers-och-prefixes)
   - [1.5 Request URI method POST](#request-uri-method-post)
   - [1.6 Verifier info](#verifier-info)
2. [Digital Credentials Query Language (DCQL)](#dcql)
   - [2.1 Credential query](#credential-query)
   - [2.2 Trusted authorities query](#trusted-authorities-query)
   - [2.3 Credential set query](#credential-set-query)
   - [2.4 Claims och claim sets](#claims-och-claim-sets)
3. [Response](#response)
   - [3.1 Response modes](#response-modes)
4. [Djuplänkning](#djuplankning)
5. [Wallet metadata](#wallet-metadata)
6. [Verifier attestation JWT](#verifier-attestation-jwt)
7. [High Assurance Interoperability Profile (HAIP)](#haip)
8. [Specifikationer](#specifikationer)

---

## 1. Authorization request {#authorization-request}

### 1.1 Parametrar {#parametrar}

| Parameter            | Stöds                                                                           |
| -------------------- | ------------------------------------------------------------------------------- |
| `dcql_query`         | <span class="status status-yes" role="img" aria-label="Ja"></span>                                                                              |
| `client_metadata`    | <span class="status status-yes" role="img" aria-label="Ja"></span>                                                                              |
| `request_uri_method` | <span class="status status-yes" role="img" aria-label="Ja"></span>                                                                              |
| `transaction_data`   | <span class="status status-no" role="img" aria-label="Nej"></span>                                                                              |
| `verifier_info`      | <span class="status status-yes" role="img" aria-label="Ja"></span>                                                                              |
| `nonce`              | <span class="status status-yes" role="img" aria-label="Ja"></span>                                                                              |
| `scope`              | <span class="status status-no" role="img" aria-label="Nej"></span>                                                                              |
| `response_mode`      | <span class="status status-yes" role="img" aria-label="Ja"></span>                                                                              |
| `client_id`          | Delvis – se [Client identifiers och prefixes](#client-identifiers-och-prefixes) |
| `state`              | <span class="status status-yes" role="img" aria-label="Ja"></span>                                                                              |

### 1.2 Scope values {#scope-values}

Stöds ej.

### 1.3 Response type vp_token {#response-type-vp-token}

Stöds.

### 1.4 Client identifiers och prefixes {#client-identifiers-och-prefixes}

Appen stöder client identifier prefix `x509_san_dns` och `x509_hash`.
I [Anslut som förlitande part](../anslutning-fp.md) används `x509_hash` med en certifikathash beräknad från
åtkomstcertifikatet.

Appen stöder ej
["pre-registered clients"](https://openid.net/specs/openid-4-verifiable-presentations-1_0.html#name-fallback).

| Prefix                     | Stöds |
| -------------------------- | ----- |
| `redirect_uri`             | <span class="status status-no" role="img" aria-label="Nej"></span>    |
| `openid_federation`        | <span class="status status-no" role="img" aria-label="Nej"></span>    |
| `decentralized_identifier` | <span class="status status-no" role="img" aria-label="Nej"></span>    |
| `verifier_attestation`     | <span class="status status-no" role="img" aria-label="Nej"></span>    |
| `x509_san_dns`             | <span class="status status-yes" role="img" aria-label="Ja"></span>    |
| `x509_hash`                | <span class="status status-yes" role="img" aria-label="Ja"></span>    |
| `origin`                   | <span class="status status-no" role="img" aria-label="Nej"></span>    |

### 1.5 Request URI method POST {#request-uri-method-post}

Appen stöder för närvarande ej att `wallet_metadata` eller `wallet_nonce` skickas med när POST-varianten av request URI
används.

### 1.6 Verifier info {#verifier-info}

Appen validerar i dagsläget inte metadata i verifier info eller PoP (Proof of Possession).

---

## 2. Digital Credentials Query Language (DCQL) {#dcql}

Observera att appen endast stöder credentials med formatet `dc+sd-jwt`.

### 2.1 Credential query {#credential-query}

| Parameter                              | Stöds                                    |
| -------------------------------------- | ---------------------------------------- |
| `id`                                   | <span class="status status-yes" role="img" aria-label="Ja"></span>                                       |
| `format`                               | Endast `dc+sd-jwt`                       |
| `meta`                                 | <span class="status status-yes" role="img" aria-label="Ja"></span>                                       |
| `trusted_authorities`                  | <span class="status status-no" role="img" aria-label="Nej"></span>                                       |
| `require_cryptographic_holder_binding` | Appen tillhandahåller alltid key binding |
| `claims`                               | <span class="status status-yes" role="img" aria-label="Ja"></span>                                       |
| `claim_sets`                           | <span class="status status-no" role="img" aria-label="Nej"></span>                                       |

### 2.2 Trusted authorities query {#trusted-authorities-query}

Stöds ej.
Appen har för närvarande ingen mekanism för att verifiera "trusted authorities".

### 2.3 Credential set query {#credential-set-query}

Appen har delvis stöd för credential sets.
När flera credentials anges i options-arrayen gör appen ingen antingen/eller-matchning,
utan väljer alltid det första alternativet.

Appen respekterar däremot flaggan required och låter användaren välja om icke-obligatoriska credential queries ska
presenteras eller inte.

### 2.4 Claims och claim sets {#claims-och-claim-sets}

Appen har stöd för DCQL queries som innehåller en lista med `claims` och även queries där `claims` saknas (då
presenteras endast en SD-JWT + Key binding utan några disclosures).

`claim_sets` ignoreras för närvarande.

---

## 3. Response {#response}

Appen stöder endast response type `vp_token`.

### 3.1 Response modes {#response-modes}

| Response mode     | Stöds |
| ----------------- | ----- |
| `direct_post`     | <span class="status status-yes" role="img" aria-label="Ja"></span>    |
| `direct_post.jwt` | <span class="status status-yes" role="img" aria-label="Ja"></span>    |

Vid `direct_post.jwt` krypterar appen svaret som en JWE.
Verifieraren anger `alg` i sin JWK i
`client_metadata.jwks` och erbjuder `enc`-värden i `encrypted_response_enc_values_supported`.
Om listan utelämnas används `A128GCM`.
När både `A256GCM` och `A128GCM` erbjuds föredrar appen `A256GCM`.
[OpenID4VP, avsnitt 8.3](https://openid.net/specs/openid-4-verifiable-presentations-1_0.html#section-8.3)

| JWE-parameter | Algoritmer | iOS | Android |
| --- | --- | --- | --- |
| `alg` | `ECDH-ES`, `ECDH-ES+A128KW`, `ECDH-ES+A192KW`, `ECDH-ES+A256KW` | <span class="status status-yes" role="img" aria-label="Ja"></span> | <span class="status status-yes" role="img" aria-label="Ja"></span> |
| `enc` | `A128GCM`, `A256GCM` | <span class="status status-yes" role="img" aria-label="Ja"></span> | <span class="status status-yes" role="img" aria-label="Ja"></span> |

---

## 4. Djuplänkning {#djuplankning}

Appen stöder endast presentation för länkar med följande URL-scheman:

- `openid4vp://`
- `haip-vp://`

## 5. Wallet metadata {#wallet-metadata}

Stöds ej.

## 6. Verifier attestation JWT {#verifier-attestation-jwt}

Stöds ej.

## 7. High Assurance Interoperability Profile (HAIP) {#haip}

Appen stöder ännu ej OpenID4VP-presentationer enligt HAIP.

---

## 8. Specifikationer {#specifikationer}

Avsnitten på den här sidan motsvarar följande avsnitt i specifikationerna.

| Avsnitt på sidan | Avsnitt i specifikationen |
| --- | --- |
| [1.2 Scope values](#scope-values) | [OpenID4VP 5.5. Using scope Parameter to Request Presentations](https://openid.net/specs/openid-4-verifiable-presentations-1_0.html#name-using-scope-parameter-to-re) |
| [1.3 Response type vp_token](#response-type-vp-token) | [OpenID4VP 5.6. Response Type vp_token](https://openid.net/specs/openid-4-verifiable-presentations-1_0.html#name-response-type-vp_token) |
| [1.4 Client identifiers och prefixes](#client-identifiers-och-prefixes) | [OpenID4VP 5.9.3. Defined Client Identifier Prefixes](https://openid.net/specs/openid-4-verifiable-presentations-1_0.html#section-5.9.3) |
| [1.5 Request URI method POST](#request-uri-method-post) | [OpenID4VP 5.10. Request URI Method post](https://openid.net/specs/openid-4-verifiable-presentations-1_0.html#name-request-uri-method-post) |
| [1.6 Verifier info](#verifier-info) | [OpenID4VP 5.11. Verifier Info](https://openid.net/specs/openid-4-verifiable-presentations-1_0.html#name-verifier-info) |
| [2.1 Credential query](#credential-query) | [OpenID4VP 6.1. Credential Query](https://openid.net/specs/openid-4-verifiable-presentations-1_0.html#name-credential-query) |
| [2.2 Trusted authorities query](#trusted-authorities-query) | [OpenID4VP 6.1.1. Trusted Authorities Query](https://openid.net/specs/openid-4-verifiable-presentations-1_0.html#name-trusted-authorities-query) |
| [2.3 Credential set query](#credential-set-query) | [OpenID4VP 6.2. Credential Set Query](https://openid.net/specs/openid-4-verifiable-presentations-1_0.html#name-credential-set-query) |
| [2.4 Claims och claim sets](#claims-och-claim-sets) | [OpenID4VP 6.4.1. Selecting Claims](https://openid.net/specs/openid-4-verifiable-presentations-1_0.html#name-selecting-claims) |
| [3 Response](#response) | [OpenID4VP 8. Response](https://openid.net/specs/openid-4-verifiable-presentations-1_0.html#name-response) |
| [4 Djuplänkning](#djuplankning) | [OpenID4VP 9. Wallet Invocation](https://openid.net/specs/openid-4-verifiable-presentations-1_0.html#name-wallet-invocation) |
| [5 Wallet metadata](#wallet-metadata) | [OpenID4VP 10. Wallet Metadata (Authorization Server Metadata)](https://openid.net/specs/openid-4-verifiable-presentations-1_0.html#name-wallet-metadata-authorizati) |
| [6 Verifier attestation JWT](#verifier-attestation-jwt) | [OpenID4VP 12. Verifier Attestation JWT](https://openid.net/specs/openid-4-verifiable-presentations-1_0.html#name-verifier-attestation-jwt) |
| [7 High Assurance Interoperability Profile (HAIP)](#haip) | [HAIP 5. OpenID for Verifiable Presentations](https://openid.net/specs/openid4vc-high-assurance-interoperability-profile-1_0.html#name-openid-for-verifiable-prese) |
