## Full-stack login (Next.js + Express + MSSQL)

Ebben a projektben egy nagyon tipikus webes működést rakunk össze: a felhasználó beírja a belépési adatokat a felületen, a szerver ezt ellenőrzi az adatbázisban, majd visszaküldi, hogy sikeres volt-e a belépés, és ha igen, ki lépett be és milyen jogosultsággal.

### Mi történik bejelentkezéskor?

1. A frontend (Next.js) megjelenít egy login űrlapot (felhasználónév + jelszó).
2. Amikor rányomsz a belépés gombra, a frontend egy HTTP kérést küld a backendnek JSON formában.
3. A backend (Node.js/Express) fogadja a kérést, kiolvassa belőle a felhasználónevet és jelszót.
4. A backend lekérdezést futtat az MSSQL adatbázisban:

   * megkeresi a `Users` táblában a felhasználót,
   * és a `Roles` táblából kiolvassa a szerepkör nevét (JOIN-nal).
5. A backend JSON választ küld vissza:

   * siker esetén: `success: true`, plusz a felhasználó adatai (pl. username, role),
   * hiba esetén: `success: false` és egy hibaüzenet.
6. A frontend a válasz alapján vagy hibát ír ki, vagy átvált egy üdvözlő képernyőre.

### Miért van szétbontva MVC szerint a backend?

Azért, hogy ne legyen „egy fájlban minden”, és jól elváljanak a felelősségek:

* **Route (útvonal):** csak azt mondja meg, hogy melyik URL milyen műveletet indít.
* **Controller (HTTP logika):** itt történik a kérés feldolgozása és a válasz összeállítása.
* **Model (adatbázis):** itt van az SQL lekérdezés és a DB-kapcsolat használata.

Ez azért fontos, mert később, amikor több végpont lesz (regisztráció, profil, jelszócsere), nem esik szét a projekt.

### Mit kell tudni a jelszóról ebben a verzióban?

Ebben a projektben a jelszóellenőrzés egyszerű összehasonlítás (plaintext). Ez nem „éles” megoldás, hanem arra jó, hogy a teljes folyamatot (frontend → API → DB → válasz) tisztán lássuk. (A jelszó-hash külön témakör.)

---

## Teljes mappa topológia

```txt
C83D5/
├── backend/
│   ├── .env
│   ├── package.json
│   ├── package-lock.json
│   ├── dbconfig.js
│   ├── server.js
│   ├── routes/
│   │   └── authRoutes.js
│   ├── controllers/
│   │   └── authController.js
│   └── models/
│       └── userModel.js
│
├── frontend/
│   ├── .env.local
│   ├── package.json
│   ├── package-lock.json
│   ├── next.config.js            (ha van)
│   ├── tsconfig.json             (ha TS)
│   └── app/
│       ├── layout.tsx
│       ├── page.tsx
│       ├── types.ts
│       ├── page.module.css
│       └── globals.css
│
└── sql/
    ├── schema.sql                (DB + táblák)
    └── seed.sql                  (alap szerepkörök + userek)
```

### Mit csinál egy-egy kulcsfájl?

**Backend**

* `.env`: DB elérés + backend port
* `dbconfig.js`: az MSSQL kapcsolati objektum
* `server.js`: Express indulás, middleware-ek, route-ok felcsatolása `/api/...` alá
* `routes/authRoutes.js`: itt van, hogy `POST /api/auth/login` melyik controller függvény
* `controllers/authController.js`: `req.body` kiolvasás, model meghívás, válasz JSON-ban
* `models/userModel.js`: SQL lekérdezés (Users + Roles JOIN)

**Frontend**

* `.env.local`: API base URL (amit a fetch használ)
* `app/page.tsx`: login űrlap + fetch + siker esetén üdvözlő nézet
* `app/types.ts`: TS típusok a válaszhoz
* `app/layout.tsx` + `globals.css`: alap keret és globális stílusok
* `page.module.css`: az oldal stílusai


## MVC – rövid összefoglaló

Az **MVC (Model–View–Controller)** egy szervezési elv, ami azt mondja meg, **hogyan osszuk fel a program feladatait**, hogy ne legyen minden egy helyen.

A lényege:
**minden rétegnek egyetlen, jól körülhatárolt szerepe van**.

---

## Model

**Feladata:** az **adatkezelés**.

* adatbázis-kapcsolat létrehozása,
* SQL lekérdezések futtatása,
* adatok visszaadása a controllernek.

A model **nem tud semmit a HTTP-ről**, nem foglalkozik `req`-gel, `res`-szel, gombbal, űrlappal.

**Ebben a projektben:**

* `models/userModel.js`
  → lekérdezi a felhasználót a `Users` és `Roles` táblákból (JOIN).

---

## Controller

**Feladata:** a **kérés–válasz logika**.

* kiolvassa az adatokat a kérésből (`req.body`),
* eldönti, mit kell csinálni (pl. bejelentkezés),
* meghívja a megfelelő model-függvényt,
* eldönti, milyen HTTP választ küld vissza (200 / 401 / 500),
* összeállítja a JSON választ.

A controller **nem tartalmaz SQL-t**, és nem ő dönti el, melyik URL hova tartozik.

**Ebben a projektben:**

* `controllers/authController.js`
  → login kérés feldolgozása, válasz összeállítása.

---

## Route (Controllerhez kapcsolódó réteg)

Gyakorlatban az MVC-ben külön szokás kezelni, de a controllerhez áll közel.

**Feladata:**
összeköti az URL-t a controller függvénnyel.

* nem tartalmaz üzleti logikát,
* nem tartalmaz adatbázis-kódot,
* csak azt mondja meg:
  „ha ez az útvonal jön, akkor ez a controller fusson”.

**Ebben a projektben:**

* `routes/authRoutes.js`
  → `POST /api/auth/login` → `authController.login`

---

## View

**Feladata:** a **megjelenítés**.

* űrlapok,
* gombok,
* visszajelzések,
* adatok megjelenítése a felhasználónak.

A view **nem beszél közvetlenül az adatbázissal**, csak a backend API-val kommunikál.

**Ebben a projektben:**

* Next.js frontend (`app/page.tsx`, CSS fájlok)
* ez tölti ki a login űrlapot,
* ez küld `fetch` kérést a backendnek,
* ez dönti el, mit lát a felhasználó a válasz alapján.

---

## Összefoglalás 

* **Model:** adatbázis és SQL
* **Controller:** HTTP kérés feldolgozása és válasz
* **Route:** URL → controller összekötés
* **View:** felhasználói felület (Next.js)



