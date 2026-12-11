---
# SPDX-FileCopyrightText: 2026 Digg - Agency for Digital Government
#
# SPDX-License-Identifier: CC0-1.0

layout: default
title: Aktuellt
description: >
  Här samlar vi information om störningar såväl som
  planerade och genomförda förändringar av testplattformen.
---

# Aktuellt

Testplattform för digital identitetsplånbok gör det möjligt för myndigheter,
företag och andra organisationer att testa sina tjänster,
bidra till utvecklingen och få kunskap om hur plånböckerna kan användas i praktiken.

I december 2026 lanserar vi Testplattform för digital identitetsplånbok som gör det möjligt för fler aktörer,
exempelvis förlitande parter och utfärdare av attributsintyg,
att testa lösningar och delta i utvecklingen av ekosystemet.
Läs mer på
[digg.se](https://www.digg.se/digitala-tjanster/digital-identitetsplanbok/testplattform-for-digital-identitetsplanbok).

---

## Pågående drift

Vi har inga kända driftstörningar.

<!-- Example message for service interruption. Please update with actual information.
<div class="card important" role="note">
  <header>Pågående driftstörning</header>
  <main>
    <div class="title">Test-PID kan för närvarande inte utfärdas</div>
    <p>Påverkan: aktivering av testplånbok och nya testflöden.</p>
  </main>
  <footer>
    <p>Uppdaterad 28 september klockan 14:20 · Nästa uppdatering klockan 16:00</p>
    <p><strong>Status: felsökning pågår</strong></p>
  </footer>
</div>
-->

## Kommande händelser

Vi har för närvarande inga kommande händelser att informera om.

<!--
<div class="card" role="note">
  <header>Planerat underhåll · 3 oktober klockan 09:00-10:00</header>
  <main>
    <div class="title">Underhåll av verifieringstjänsten</div>
    <p>Korta avbrott kan förekomma. Ingen åtgärd krävs för anslutna testare</p>
  </main>
</div>
-->

## Tidigare händelser

<div class="card" role="note">
  <header>Genomförd · 10 december</header>
  <main>
    <div class="title">Uppdatering av testplattformen</div>
    <p>
      Under vecka 50 gör vi uppdateringar i testplattformen kopplade till förändringar av hostnamn och certifikathantering.
      Det innebär att vi har uppdaterad information på utvecklarportalen och som ansluten aktör och testare av
      plånboksappen behöver ni göra följande:
    </p>
    <ol>
      <li>Ladda ner nya accesscertifikat och registreringscertifikat.</li>
      <li>
        Uppdatera e-tjänstens konfiguration så att den hämtar testplattformens tillitslista (List of Trusted Entities, LoTE)
        från den nya adressen.
      </li>
      <li>Uppdatera plånboksappen.</li>
    </ol>
  </main>
</div>

<div class="card" role="note">
  <header>Genomförd · 19 november</header>
  <main>
    <div class="title">Uppdatering av plånboksappen</div>
    <p>
      Plånboksappens uppdatering innehåller bland annat validering av den förlitande partens åtkomstcertifikat och
      registreringscertifikat.
    </p>
    <p>
      Uppdatera appen på de telefoner ni använder för test.
    </p>
  </main>
</div>
