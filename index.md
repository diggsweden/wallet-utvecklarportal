---
# SPDX-FileCopyrightText: 2026 Digg - Agency for Digital Government
#
# SPDX-License-Identifier: CC0-1.0

layout: default
title: Wallet Utvecklarportal
---

# Välkommen till Utvecklarportalen

<div class="card important" role="note">
  <main>
  <span class="icon icon-warning" aria-hidden="true"><svg viewBox="0 0 24 24" width="24" height="24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M10.3 3.9L1.8 18.5A2 2 0 0 0 3.5 21.5h17a2 2 0 0 0 1.7-3L13.7 3.9a2 2 0 0 0-3.4 0z"/><path d="M12 9.5v5"/><circle cx="12" cy="17.6" r="1" fill="currentColor" stroke="none"/></svg></span><strong>Viktig information om testdata
  och Testplattform för digital identitetsplånbok</strong>
  <p>Denna utvecklarportal
  och Testplattform för digital identitetsplånbok
  (inklusive testplånbok, test-PID, testutfärdare och verifieringsflöden)
  är enbart avsedda för test, demonstration och utvecklingsändamål.</p>
  <ul>
    <li><strong>Endast fiktiv testdata:</strong>
    Testplattformen och alla testflöden använder uteslutande fiktiv testdata.</li>
    <li><strong>Inga verkliga personuppgifter:</strong> Miljön får under inga omständigheter användas med verkliga personuppgifter eller produktionsdata.</li>
    <li><strong>Ej i produktion:</strong> Testtjänsterna (såsom Diggs test-PID-utfärdare och testplånbok) är inte produktionssatta tjänster och representerar inte en skarp driftsättning eller färdiga produktionsmiljöer.</li>
  </ul>
  </main>
</div>

Detta är navet för dig som vill förstå, integrera och testa lösningar mot det svenska plånbokssystemet (EUDI Wallet).
Utvecklarportalen riktar sig till utvecklare,
förlitande parter och utfärdare som vill ansluta sina tjänster eller prova på tekniken bakom den statliga
identitetsplånboken.

## Mål & Vision

Den här utvecklarportalen finns för att göra det enklare att integrera tekniskt mot det svenska plånbokssystemet.
Här hittar du dokumentation om testplattformen för att du som utvecklare snabbt ska kunna komma igång och ansluta dina
tjänster till infrastrukturen för digitala identiteter.

## Anslutning till testplattformen

Organisationer och företag kan ansöka om anslutning via sidan
[Testplattform för digital identitetsplånbok](https://www.digg.se/digitala-tjanster/digital-identitetsplanbok/testplattform-for-digital-identitetsplanbok).
När er organisation har godkänt användarvillkoren får ni tillgång till plånboksapparna och testplattformen.

## Förutsättningar

För att kunna följa instruktionerna på denna sida och integrera mot Testplattform för digital identitetsplånbok behöver
du:

* En miljö för att köra **Docker-containrar** (om du vill sätta upp en egen förlitande part eller utfärdare).
* En smartphone (**iOS eller Android**) för att testa mobilappen.

## Ekosystemets komponenter

Det svenska plånbokssystemet består av sex centrala delar som samverkar för ett säkert informationsutbyte:

1. **Digital plånbok (EUDI Wallet)** – Den mobila appen där användaren lagrar och väljer att dela sina intyg.
2. **PID-utfärdare** – Tjänsten som utfärdar och signerar det grundläggande identitetsintyget (PID) – i testplattformen
   tillhandahålls denna i dagsläget av Digg (i framtida produktion är det Polismyndigheten).

<div class="card info" role="note">
  <span class="icon icon-info" aria-hidden="true"><svg viewBox="0 0 256 256" fill="currentColor"><path d="M128,26A102,102,0,1,0,230,128,102.12,102.12,0,0,0,128,26Zm0,192a90,90,0,1,1,90-90A90.1,90.1,0,0,1,128,218Zm10-50a6,6,0,0,1-6,6,14,14,0,0,1-14-14V128a2,2,0,0,0-2-2,6,6,0,0,1,0-12,14,14,0,0,1,14,14v40a2,2,0,0,0,2,2A6,6,0,0,1,138,168ZM116,84a12,12,0,1,1,12,12A12,12,0,0,1,116,84Z"/></svg></span>
  Vi använder enbart fiktiva identiteter med svenska testpersonnummer.
</div>

<ol start="3">
  <li><strong>Övriga utfärdare</strong> – Tjänster som utfärdar andra attributsintyg till plånboken än PID.
    Testplattformen har ännu ingen registerförvaltare, se <a href="{{ '/pages/anslutning-issuer.html#begränsningar' | relative_url }}">Anslut som utfärdare</a>.</li>
  <li><strong>Förlitande part</strong> – Den organisation eller tjänst som tar emot och verifierar intyg från plånboken,
    se <a href="{{ '/pages/anslutning-fp.html' | relative_url }}">Anslut som förlitande part</a>.</li>
  <li><strong>Wallet Provider</strong> – Leverantören som tillhandahåller plånboksinfrastrukturen och kommunikationsprotokollen.</li>
  <li><strong>Tillitsramverk</strong> – Det regelverk och den tekniska infrastruktur (t.ex. tillitslistor) som säkerställer att alla
    aktörer litar på varandra.</li>
</ol>

<figure style="text-align: center;">
  <img src="{{ site.baseurl }}/assets/images/diagrams/ecosystem-overview.png" alt="Översikt av ekosystemet" style="display: block; width: 100%; height: auto;">
  <figcaption>Översikt av ekosystemets komponenter och deras samspel. Inkluderar Digital plånbok, PID-utfärdare, Övriga utfärdare, Förlitande part, Wallet Provider och Tillitsramverk.</figcaption>
</figure>

---

## Kom igång

Är du redo att börja testa?

* [**Guide: Prova mobilappen**](pages/planboksappen/prova-planboksappen.md) – Instruktioner för hur du installerar
  betaversionen och hämtar ditt första test-ID.
* [**Anslut som förlitande part**](pages/anslutning-fp.md) – Steg-för-steg för dig som vill integrera din tjänst som
  förlitande part.
* [**Anslut som utfärdare**](pages/anslutning-issuer.md) – Du bygger en tjänst som utfärdar attributsintyg till
  plånboken.
* [**Teknisk Referens: Standarder & Profiler**](pages/standarder-och-profiler.md) – Läs mer om de öppna standarder
  (t.ex. OpenID4VCI, SD-JWT) som ekosystemet bygger på.
* [**Ordlista**](pages/ordlista.md) – En ordlista med de vanligast förekommande termerna och begreppen

---

*Har du frågor? Kontakta oss på [testplattform@digg.se](mailto:testplattform@digg.se).*
