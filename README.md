# eUrnik

## Rešitev za urnike, sledenje ocenam in preprosto uporabo

Spletna aplikacija **eUrnik** je namenjena dijakom in učiteljem za hiter ter pregleden 
vpogled v šolski urnik in sprotne spremembe (nadomeščanja, odpadle ure). Aplikacija rešuje 
problem nepreglednih oglasnih desk in zamudnega iskanja aktualnega urnika prek mobilnega 
telefona ali računalnika. Uporabnikom omogoča takojšen pregled pouka za izbrani razred in dan.

## Ekipa in odgovornosti

| Član | GitHub uporabniško ime | Vloge in odgovornosti |
| :--- | :--- | :--- |
| Nino Lorenčič | `@sers-lorencic-nino` | Vodja projekta, skrbnik dokumentacije (`README.md`), koordinator predstavitve |
| Sinja Greiner | `@sers-greiner-sinja` | Oblikovalec uporabniškega vmesnika (UI/UX) in frontend razvijalec |
| Aljaž Leskovar | `@sers-leskovar-aljaz` | Backend razvijalec (PHP), načrtovalec baze (MySQL) in skrbnik objave na cPanelu |
| Mark Bečirović Novak | `@sers-becirovic_novak-mark` | Preizkuševalec aplikacije, skrbnik testnih primerov in razvijalec |

## MVP

**Prva uporabna različica vključuje:**
- Izbor razreda (npr. `4.dr`) in datuma oziroma dneva v tednu.
- Prikaz osnovnega urnika po šolskih urah (ura, predmet, učilnica, profesor).
- Prikaz sprememb v urniku (npr. nadomeščanje ali odpadla ura) za izbrani dan.

**Pozneje lahko dodamo:**
- Prijavo uporabnikov (dijaki in profesorji) ter shranjevanje privzetega razreda.
- Iskanje prostih učilnic ali iskanje urnika po posameznem profesorju.
- Samodejno obveščanje o spremembah v urniku.
- Izvoz urnika v koledar (`.ics`) ali PDF obliko.

## Prva funkcionalnost
Uporabnik na začetni strani izbere svoj razred in želeni datum (npr. `datum` in `razred`). 
Aplikacija nato iz podatkovne baze pridobi in pregledno prikaže vse šolske ure za izbrani 
razred na ta dan.

----------------------------

## Iskani podatki
 - ** Vhodni podatki iz obrazca:** `razred` in `datum`
 - ** Shranjevanje:** MySQL tabele s podatki o razredu in datum - izbira ob vstopu v aplikacijo, šolski uri in času, predmetu, učilnici, profesorju in dodatnih opombombah
 - ** Poizvedba PHP:** PHP bo v bazo poizvedel za razred in datum, nato pa jih uredil po uri naraščajoče ter vrnil seznam, prazen ali poln

----------------------------

## Predlog za `Merila uspešnosti` (seznam preizkusov)
- [ ] **Običajen potek:** Ko uporabnik vnese ali izbere veljaven podatek (npr. `datum` z vnesenimi obroki), aplikacija pravilno prikaže pričakovani rezultat.
- [ ] **Prazen rezultat:** Če uporabnik izbere podatek brez zapisov v bazi (npr. `datum` brez obrokov), se prikaže razumljivo sporočilo (npr. *»Za ta dan ni pouka.«*).
- [ ] **Napačen ali manjkajoč vnos:** Če uporabnik odda prazen obrazec ali neveljaven vnos, aplikacija ne javi sistemske napake PHP/SQL, ampak ga opozori na pravilen vnos.
- [ ] **Delovanje po objavi:** Po prenosu datotek in uvozu baze na **cPanel** prva funkcionalnost na javnem spletnem naslovu deluje enako kot v lokalnem okolju.

