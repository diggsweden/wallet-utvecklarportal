---
# SPDX-FileCopyrightText: 2026 Digg - Agency for Digital Government
#
# SPDX-License-Identifier: CC0-1.0

layout: default
title: "Anslut som utfärdare"
description: Anslut en utfärdare av attributsintyg till testplattformen. Krav, certifikat och vad som går att testa.
---

# Anslut som utfärdare

**Roll:** Denna guide riktar sig till **utfärdare** som vill ansluta sin tjänst för attributsintyg till det svenska
plånbokssystemet.
En utfärdare är den organisation eller tjänst som utfärdar digitala intyg till användarens plånbok.
Guiden avser **Diggs plånboksapp** och **testplattformen** för test och utveckling.
Guiden beskriver [typerna av utfärdande](#typer-av-utfärdande),
[stöd för utfärdande i testplattformen](#stöd-för-utfärdande-i-testplattformen) och [hur du ansluter](#så-ansluter-du).
Vill du verifiera intyg som förlitande part (FP), se [Anslut som förlitande part](anslutning-fp.md).
I testplattformen finns också Diggs förlitande part (Diggs FP).
Det är en testtjänst som du kan använda för att verifiera intyg.

---

## Typer av utfärdande

EU:s arkitekturramverk ([ARF](https://eudi.dev/3.0.0/main/03-roles-within-the-eudi-wallet-ecosystem/) v3.0.0,
kapitel 3) skiljer på följande typer.

| Typ | Vem utfärdar | Var tilliten finns enligt ARF |
| :--- | :--- | :--- |
| **PID** (personidentifieringsuppgifter) | PID-utfärdare. Medlemsstaten bestämmer villkoren. | Tillitslista (LoTE), som EU-kommissionen publicerar |
| **QEAA** (kvalificerat attributsintyg) | Kvalificerad tillhandahållare av betrodda tjänster | Nationell Trusted List |
| **PuB-EAA** (attributsintyg från offentlig sektor) | Offentligt organ med ansvar för en autentisk källa, eller någon på dess uppdrag | Egen tillitslista (LoTE) för PuB-EAA-utfärdare |
| **EAA** (icke-kvalificerat attributsintyg) | En icke-kvalificerad tillhandahållare av betrodda tjänster | Utanför ARF ("out of scope of the ARF"). Tillitslistor kan finnas, och reglerna styrs av andra ramverk, till exempel för en bransch. |

> **Testplattformen gör ingen skillnad mellan QEAA, PuB-EAA och EAA.**
> Alla utfärdare använder samma publika certifikatmaterial, se [Begränsningar](#begränsningar).

PID tas med i tabellen för helhetens skull.
Den här guiden gäller utfärdare av attributsintyg.
Vill du läsa mer om PID,
se [Ordlistan](ordlista.md) och
[Prova plånboksappen](planboksappen/prova-planboksappen.md#3-första-uppstart-av-appen-och-hämtning-av-test-id-pid).

Enligt ARF gäller följande för alla typerna.
Det beskriver ekosystemet i produktion, och testplattformen följer det inte, se [Begränsningar](#begränsningar).

- Alla utfärdare av PID och attributsintyg, även icke-kvalificerade, registreras hos en registerförvaltare i sitt land.
  I registret finns intygstyper som utfärdaren vill utfärda.
- De registrerade får ett **åtkomstcertifikat** av en åtkomst-CA och ett **registreringscertifikat** (en JWT).
  Åtkomst-CA:ernas och registreringscertifikatsleverantörernas ankare finns i en tillitslista (LoTE).

---

## Stöd för utfärdande i testplattformen

| Område | Stöds | Stöds inte |
| :--- | :--- | :--- |
| **Protokoll** | OpenID4VCI med authorization code | Pre-authorized code (ett erbjudande om intyg (credential offer) med en engångskod, så att användaren inte loggar in i flödet), uppskjutet utfärdande (intyget hämtas vid ett senare tillfälle), HAIP |
| **Intygsformat** | `dc+sd-jwt` | `mso_mdoc` |
| **Utfärdarens metadata** | Signerad metadata med registreringscertifikat. Appen godtar även osignerad metadata. | |
| **Certifikatmaterial** | Gemensamt, publikt material för alla utfärdare | Eget certifikat för varje utfärdare, registrering |

| Vad du vill testa | Learning Credential | Egen intygstyp |
| :--- | :--- | :--- |
| Hämta intyget till plånboksappen | ✅ | ✅ |
| Verifiera med Diggs FP | ✅ | ❌ |
| Verifiera med en extern FP | ❌ | ❌ |

En extern FP kan inte verifiera ett Learning Credential eller en egen intygstyp,
eftersom registreringscertifikatet som Digg tillhandahåller bara täcker PID.
Se [Varför kan inte alla intyg verifieras?](#varför-kan-inte-alla-intyg-verifieras).

Du kan hämta ett Learning Credential från [Diggs testutfärdare](#prova-med-diggs-testutfärdare) eller från en egen
utfärdare, se [Så ansluter du](#så-ansluter-du).
Om du funderar på hur du testar PID, se [Prova plånboksappen](planboksappen/prova-planboksappen.md).

### Begränsningar

- **Verifiering.**
  Diggs FP stödjer bara PID och Learning Credential, och ett intyg av en egen typ kan inte presenteras.
  Se [Varför kan inte alla intyg verifieras?](#varför-kan-inte-alla-intyg-verifieras).
- **Ingen skillnad mellan typerna.**
  Testplattformen gör ingen skillnad mellan QEAA, PuB-EAA och EAA.
  Det finns ingen registerförvaltare, och alla använder samma publika certifikatmaterial.
  Certifikatmaterialet ersätter registreringen i testplattformen.
- **Intygen är betrodda som PID.**
  CA:n för signeringscertifikatet finns i tillitslistan under tjänstetypen för PID-utfärdare.
  Det gäller även Diggs exempelintyg, som är signerat med PID-utfärdarens nyckel.
  Tillitslistan har ingen tjänstetyp för utfärdare av attributsintyg.
- **Publik signeringsnyckel.**
  Alla som hämtar certifikatmaterialet kan signera intyg, även PID, med en CA som finns i tillitslistan.
  En signatur i testplattformen visar därför inte vem som har utfärdat intyget.
- **Testdata.**
  Intyg i testplattformen har ingen koppling till verkliga utbildningar eller personer.

### Varför kan inte alla intyg verifieras?

Två saker avgör om ett intyg kan verifieras:

- **FP:s registreringscertifikat måste täcka intygstypen.**
  Appen kräver ett registreringscertifikat i varje förfrågan och avvisar förfrågan om typen eller claims inte täcks,
  till exempel med "Credential type of query … is not registered".
  Certifikaten som Digg tillhandahåller för FP gäller bara PID.
  Jobbcentralen kan begära Learning Credential,
  men Digg tillhandahåller för tillfället inget sådant certifikat för externa FP.
- **FP:n måste lita på utfärdarens CA.**
  Diggs FP godtar intyg som är signerade med certifikatmaterialet för utfärdare,
  eftersom dess CA ligger i tillitslistan under tjänstetypen för PID-utfärdare.

En tillitslista där externa själva kan lägga till godkända intygstyper i ett registreringscertifikat från en gemensam CA
kan underlätta detta.

---

## Så ansluter du

### Steg 1: Kontrollera kraven

- **OpenID4VCI-stöd:** Din tjänst följer OpenID4VCI med authorization code (se vad appen stödjer under
  [OpenID4VCI-stöd](planboksappen/openid4vci.md)).
- **Intygsformat:** Intyget utfärdas som `dc+sd-jwt`, se [Steg 4](#steg-4-definiera-intyget).
- **Certifikatmaterial från Digg:** Utfärdaren behöver en signeringsnyckel med certifikat för att signera intygen och
  sin metadata, och ett registreringscertifikat att skicka med i metadatan.
  Plånboksappen godtar även osignerad metadata och metadata utan registreringscertifikat,
  se [OpenID4VCI-stöd](planboksappen/openid4vci.md#signerad-metadata).
  Ett registreringscertifikat som skickas med behöver vara betrott via tillitslistan och giltigt,
  även när metadatan är osignerad.
  Annars avvisar appen ett erbjudande om intyg från utfärdaren.
- **Nätverksåtkomst:** Utfärdaren och dess auktoriseringsserver ska kunna nås från telefonen över internet.
- **Plånboksappen:** Installerad och uppstartad enligt [Prova plånboksappen](planboksappen/prova-planboksappen.md).
- **Tillit till tillitslistan:** En förlitande part som verifierar intyget behöver lita på testplattformens
  tillitslista, se [Anslut som förlitande part](anslutning-fp.md#krav).

### Steg 2: Hämta certifikatmaterialet

Digg tillhandahåller publikt certifikatmaterial för utfärdare.
CA:n som utfärdat signeringscertifikatet finns i
[testplattformens tillitslista (LoTE)](https://wallet.sandbox.digg.se/trust-source/signed/trusted-entities.json),
under tjänstetypen `http://uri.etsi.org/19602/SvcType/PID/Issuance`, för PID-utfärdare.

- **Hämta och konfigurera .p12-filen:** Ladda ned
  [filen med signeringsnyckeln](https://wallet.sandbox.digg.se/trust-source/utvecklarportalen/issuer/issuer-signing-certificate.p12).
  Lösenordet är `abcd1234`, för både filen och de privata nycklarna.
  Signera intygen och utfärdarens metadata med signeringsnyckeln `pid_issuer`.
  Filen innehåller även krypteringsnycklarna `request-encryption` och `nonce-encryption`,
  som du inte behöver för att ansluta.

- **Hämta och konfigurera registreringscertifikatet:** Ladda ned
  [registreringscertifikatet som signerad JWT](https://wallet.sandbox.digg.se/trust-source/utvecklarportalen/issuer/registration_certificate.jwt).
  Lägg det i utfärdarens metadata, i `issuer_info`, med format `registration_cert`.

Materialet delas av alla som testar.
Digg kan byta ut det.
När materialet byts slutar intyg som är signerade med den gamla nyckeln att verifieras.

### Steg 3: Konfigurera auktoriseringsservern

Uppgifterna beskriver hur Diggs plånboksapp fungerar i dag mot utfärdarens auktoriseringsserver.
De är inte krav från EU:s arkitekturramverk (ARF).
Enligt ARF ska utfärdare stödja OpenID4VCI så som det profileras i
[HAIP](https://openid.net/specs/openid4vc-high-assurance-interoperability-profile-1_0.html), avsnitt 4 och 6.
HAIP ställer högre krav än appen, till exempel att auktoriseringsservern kräver klientautentisering och stöder DPoP.
Appen stöder ännu inte HAIP, se [OpenID4VCI-stöd](planboksappen/openid4vci.md#haip).

Utfärdarens auktoriseringsserver behöver fungera med plånboksappen:

- **Flöde:** authorization code.
- **PKCE:** Appen använder PKCE med `S256`.
- **Klient-ID:** `wallet-dev`.
- **Återgångsadress (redirect URI):** `wallet-app://authorize`.
- **Scope:** Anger intygskonfigurationen ett scope begär appen det.
- **Klientautentisering:** Om auktoriseringsserverns metadata anger stöd för `attest_jwt_client_auth` med
  signeringsalgoritmen `ES256`, skickar appen en WIA (Wallet Instance Attestation).
  Annars använder appen ingen klientautentisering.
- **Nyckelattestering:** Om intygskonfigurationen kräver nyckelattestering skickar appen en KA (Key Attestation) i
  proof-headern.
- **Tillit till plånboksenhetsintyget:** WIA och KA ingår i plånboksenhetsintyget (Wallet Unit Attestation, WUA).
  För att kontrollera dem behöver utfärdaren och auktoriseringsservern lita på testplattformens tillitslista,
  under tjänstetypen `http://uri.etsi.org/19602/SvcType/WalletSolution/Issuance`.
  Se
  [TS3: Wallet Unit Attestation](https://github.com/eu-digital-identity-wallet/eudi-doc-standards-and-technical-specifications/blob/main/docs/technical-specifications/ts3-wallet-unit-attestation.md).
- **DPoP:** Appen använder DPoP om det stöds.

### Steg 4: Definiera intyget

Intyget är en `dc+sd-jwt` ([SD-JWT VC](https://datatracker.ietf.org/doc/draft-ietf-oauth-sd-jwt-vc/)).
Finns intygstypen redan definierad följer du dess regler för `vct`, attribut och vilka som kan döljas.
Reglerna för en intygstyp beskrivs i dess *Attestation Rulebook*,
se
[ARF, avsnitt 3.15](https://eudi.dev/3.0.0/main/03-roles-within-the-eudi-wallet-ecosystem/#315-attestation-scheme-providers-for-qeaas-pub-eaas-and-eaas).
För en egen intygstyp bestämmer du:

- **VCT:** intygstypens identifierare, ett kollisionsresistent namn.
  Ge typen ett nytt `vct` vid en inkompatibel ändring.
- **Attribut (claims)** och vilka som kan döljas vid presentation.
  `iss`, `nbf`, `exp`, `cnf`, `vct`, `vct#integrity`, `aka_vcts` och `status` får inte kunna döljas.
  Appen visar inte registrerade claims som `iss`, `sub`, `iat` och `exp` bland intygets attribut.
- **Visning:** utfärdarens och intygets namn och attributens namn, i `display` i metadatan.
  Appen visar dem, se [OpenID4VCI-stöd](planboksappen/openid4vci.md#visning).

Ett intyg av en egen typ kan tas emot i appen, men inte presenteras i testplattformen,
se [Begränsningar](#begränsningar).

I utfärdarens metadata (`/.well-known/openid-credential-issuer`) anger du intyget under
`credential_configurations_supported`, med format `dc+sd-jwt`.
Appen stödjer proof type `jwt`, och utfärdaren måste ange den i `proof_types_supported`.

#### Intygets uppbyggnad

Ett Learning Credential med följande innehåll tas emot av plånboksappen och verifieras av Diggs FP:

| Del | Innehåll |
| :--- | :--- |
| Header | `alg` `ES256`, `typ` `dc+sd-jwt` och signeringscertifikatet i `x5c` |
| Claims om intyget | `iss`, `iat`, `exp` och `vct` |
| Nyckelbindning | `cnf` med plånbokens publika nyckel, som finns i nyckelbevisets header (`jwk`) |

Formatet för signerad metadata och för svaret på en credential request beskrivs i OpenID4VCI:
[Signed Metadata](https://openid.net/specs/openid-4-verifiable-credential-issuance-1_0.html#name-signed-metadata) och
[Credential Response](https://openid.net/specs/openid-4-verifiable-credential-issuance-1_0.html#name-credential-response).

### Steg 5: Testa med plånboksappen

1. **Skapa ett erbjudande om intyg** i din utfärdare, med `credential_configuration_id` för intyget.
2. **Öppna den i appen.**
   Antingen:
   - skanna QR-koden med **Skanna QR-kod** i appens plusmeny, eller
   - öppna länken på telefonen (appen hanterar schemat `openid-credential-offer`).
3. **Godkänn intyget i appen.**
   Logga in mot din auktoriseringsserver, ange PIN-koden och godkänn intyget.

Skickas signerad metadata och registreringscertifikat med kontrollerar appen dem mot tillitslistan.
Intyget ska nu synas i appen.

### Steg 6: Verifiera intyget

Du kan verifiera ett Learning Credential från en egen utfärdare, som signerar med certifikatmaterialet för utfärdare,
med Diggs FP.
Intyget behöver ha följande:

- **VCT:** `urn:eu.europa.ec.eudi:learning:credential:1`.
- **Attribut (claims):** `given_name`, `family_name`, `achievement_title` och `assessment_grade`.

Följ sedan stegen under [Verifiera Learning Credential med Diggs FP](#verifiera-learning-credential-med-diggs-fp).

---

## Prova med Diggs testutfärdare

Diggs testutfärdare utfärdar ett **Learning Credential**, ett intyg om genomförd utbildning.
Testutfärdaren bygger på EU:s referensimplementation,
[eudi-srv-pid-issuer](https://github.com/eu-digital-identity-wallet/eudi-srv-pid-issuer).
Du kan hämta intyget för att se hur ett attributsintyg ser ut, utan att sätta upp en egen utfärdare.
Type metadata för Learning Credential publiceras av testutfärdaren:
[type metadata för Learning Credential](https://wallet.sandbox.digg.se/pid-issuer/type-metadata/urn%3Aeu.europa.ec.eudi%3Alearning%3Acredential%3A1).

### Hämta Learning Credential

1. Öppna testutfärdarens webbsida [wallet.sandbox.digg.se/pid-issuer](https://wallet.sandbox.digg.se/pid-issuer/),
   kryssa i `urn:eu.europa.ec.eudi:learning:credential:1:dc+sd-jwt-compact` och välj att generera ett erbjudande om
   intyg.
   Sidan visar en QR-kod och en länk som börjar med `openid-credential-offer://`.
   Intyg av olika kategorier, till exempel PID och Learning Credential, kan inte väljas tillsammans.
2. Öppna den i appen som i [Steg 5](#steg-5-testa-med-plånboksappen).
3. Logga in som en av testanvändarna, ange PIN-koden och godkänn intyget.

### Verifiera Learning Credential med Diggs FP

1. Öppna [Jobbcentralen i Diggs FP](https://wallet.sandbox.digg.se/demo-verifier/jobbcentralen) i datorns webbläsare.
2. Välj **Visa ditt intyg**.
   Sidan visar en QR-kod.
3. Skanna QR-koden med **Skanna QR-kod** i appens plusmeny.
4. Välj **Dela** i appen och ange PIN-koden.
5. Webbsidan visar namnet, utbildningen och betyget från intyget.

Använder du plånboksappen och webbläsaren på samma enhet väljer du **Har du plånboken på den här enheten?** och sedan
**Öppna wallet**.

---

## Support och fördjupning

### Kontakt

För tekniska frågor och hjälp med anslutningsprocessen och testplattformen, kontakta:
[digitalwallet@digg.se](mailto:digitalwallet@digg.se)

### Dokumentation och specifikationer

- **Huvudprojekt:** [diggsweden/wallet-ecosystem](https://github.com/diggsweden/wallet-ecosystem),
  med Compose-filer för att starta plånboksmiljöns tjänster lokalt, bland annat EU:s referensutfärdare och Keycloak.
- **FP:** [Anslut som förlitande part](anslutning-fp.md)
- **Appens stöd:** [OpenID4VCI-stöd](planboksappen/openid4vci.md)
- **Tekniska standarder:** [Standarder & Profiler](standarder-och-profiler.md) (OpenID4VP, OpenID4VCI, SD-JWT VC).
- **EUDIW-dokumentation:** [eudi-doc-architecture-and-reference-framework](https://eudi.dev/latest/)
