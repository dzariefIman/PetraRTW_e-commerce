# PetraRTW E-Commerce

A Java servlet/JSP web shop using Apache Derby, built as a NetBeans web project.

This guide gets it running on Windows. Steps are similar on macOS/Linux.

---

## 1. What you need

| Item | Version | Notes |
|---|---|---|
| JDK | **8** (1.8) | The project compiles for Java 8 |
| IDE | **NetBeans 8.2, "Java EE" or "All" bundle** | This bundle includes GlassFish and Java DB (Derby) |
| Server | **GlassFish 4.1.1** (bundled) | GlassFish 4.1/5, Payara 5 or Tomcat 8/9 also work. **Tomcat 10+ does not** (it uses `jakarta.*`, this project uses `javax.*`) |
| Database | **Apache Derby (Java DB)** on `localhost:1527` | Database `petra`, user `petra`, password `petra` |

The Derby driver (`derbyclient.jar`) is already in `web/WEB-INF/lib`, so you don't need to add it.

---

## 2. Get the project

**Git:**
```
git clone https://github.com/dzariefIman/PetraRTW_e-commerce.git
```

**ZIP:** on GitHub click **Code → Download ZIP** and extract it to a short path with no spaces, e.g. `C:\projects\PetraRTW`.

**Getting updates:** if you cloned with Git, run `git pull` in the project folder. If you used the ZIP, download it again.

> **Downloaded before 29 Dec 2026?** Get the latest version and redo step 4 (the database). The old `seedData.sql` caused "duplicate key" errors when registering or paying.

---

## 3. Open it in NetBeans

1. **File → Open Project…**, select the project folder (the one with `build.xml`) and click **Open Project**.
2. If NetBeans shows **Resolve Problems**, right-click the project → **Properties → Run** and pick your GlassFish server. This is normal on a new machine.
3. Check **Properties → Sources → Source/Binary Format** is **JDK 8**.

---

## 4. Set up the database

### 4.1 Start Derby and create the database

1. Open **Window → Services**, expand **Databases**.
2. Right-click **Java DB → Start Server**.
3. Right-click **Java DB → Create Database…** and enter exactly:
   - Database Name: `petra`
   - User Name: `petra`
   - Password: `petra`
4. A connection `jdbc:derby://localhost:1527/petra [petra on PETRA]` appears. Right-click it → **Connect**.

> Always use the `petra` user. Derby keeps tables in a schema named after the user, and the app connects as `petra`.

### 4.2 Run the SQL scripts

The scripts are in the project root. For each one: open it (**File → Open File…**), choose the `petra` connection in the editor toolbar, and click **Run SQL** (Ctrl+Shift+E).

> **Check the Connection dropdown before every Run.** It must say `jdbc:derby://localhost:1527/petra [petra on PETRA]`. NetBeans often picks `jdbc:derby://localhost:1527/sample [app on APP]` by default. If you run the scripts there, the tables go into the wrong database and login shows `Table/View 'CUSTOMERS' does not exist`.

| Order | File | When |
|---|---|---|
| 1 | `resetDB.sql` | **Only if the tables already exist** (e.g. you set this up before). It drops all tables. On a brand-new database, skip it. |
| 2 | `schema.sql` | Always. Creates the 10 tables. |
| 3 | `seedData.sql` | Always. Adds the demo data and resets the ID counters. |

After this you have 1 staff account, 6 customers, 11 products, 1 advertisement, 2 orders and 3 payments.

**Check it worked:** in **Services**, right-click the `petra` connection → **Refresh**, then expand it → **PETRA → Tables**. You should see 10 tables (ADVERTISEMENTS, CART, CUSTOMERS, ...). If **PETRA** is missing or has no tables, see the Troubleshooting row for `Table/View 'CUSTOMERS' does not exist`.

<details>
<summary>Command-line alternative (Derby <code>ij</code>)</summary>

With the Derby server running, from the project folder:
```
java -cp "C:\Program Files\glassfish-4.1.1\javadb\lib\derbytools.jar;C:\Program Files\glassfish-4.1.1\javadb\lib\derbyclient.jar" org.apache.derby.tools.ij
```
Then at the `ij>` prompt:
```sql
connect 'jdbc:derby://localhost:1527/petra;create=true;user=petra;password=petra';
run 'schema.sql';
run 'seedData.sql';
exit;
```
</details>

---

## 5. Build and run

1. Make sure Java DB is still running (**Services → Databases → Java DB**).
2. Right-click the project → **Clean and Build**, and wait for `BUILD SUCCESSFUL`.
3. Right-click the project → **Run** (F6).
4. The browser opens **http://localhost:8080/PetraRTW/**. Click **LOGIN**.

---

## 6. Demo logins

| Role (on login page) | Username | Password |
|---|---|---|
| Staff | `dzariefAdmin` | `123` |
| Customer | `dzariefIman` | `password123` |
| Customer | `ahmad_razak`, `siti_nur`, `irfan_m`, `aisyah_nurul`, `raj_kumar` | `password123` |

You can also register a new customer from the login page.

---

## 7. Testing payments

Payments are simulated; no real money or bank is used.

| Method | What to enter | Result |
|---|---|---|
| Debit / Credit Card | Card `4242 4242 4242 4242`, any name, any expiry in `MM/YY` format (e.g. `12/27`), any 3-digit CVV | Always paid |
| Debit / Credit Card | Card `4000 0000 0000 0002` (other fields as above) | Always declined |
| Debit / Credit Card | Any other 16-digit number | Paid (about 1 in 20 is randomly declined) |
| FPX Online Banking | Choose a bank, then any username and password | Paid (about 1 in 20 is randomly declined) |

If you leave the bank or card page without paying, the order stays **Awaiting Payment**. Open it from **Purchase History** to pay with another method (**Change Payment**) or cancel it.

---

## Project structure

```
src/java/petra/
  controller/   Servlets: handle each page and form
  dao/          Database access (one class per table)
  model/        Data classes (Customer, Product, Order, ...)
  util/         Database connection, password hashing, login filter
web/
  WEB-INF/jsp/  Pages: customer/, salesAdmin/ and login.jsp
  WEB-INF/web.xml  URL mappings
  customer/, salesAdmin/  Stylesheets
  assets/       Images (login background, demo product photos)
schema.sql, seedData.sql, resetDB.sql   Database scripts
docs/           Diagrams and the peer review change log
```

---

## Troubleshooting

| Problem | Fix |
|---|---|
| `The statement was aborted because it would have caused a duplicate key value` when registering, paying or adding a product | Your database was loaded with an old `seedData.sql`. Get the latest project, then run `resetDB.sql`, `schema.sql`, `seedData.sql` again. |
| `Cannot connect to Derby at jdbc:derby://localhost:1527/petra` | Start the server (**Java DB → Start Server**). Check the database is named `petra` with user `petra` / password `petra`, and that nothing else uses port 1527. |
| `Table/View 'CUSTOMERS' does not exist` (on the login page) | The app reached the `petra` database, but the tables are not in schema `PETRA`. Usually the scripts were run on the `sample [app on APP]` connection, or on a `petra` connection whose schema is `APP`. Easiest fix: run the scripts with the `ij` command-line steps in 4.2. They always connect as `petra`, so the tables land in schema `PETRA`. Or in NetBeans, open `schema.sql` and `seedData.sql` again and run them with `jdbc:derby://localhost:1527/petra [petra on PETRA]` selected in the Connection dropdown. |
| `Table/View 'X' already exists` when running `schema.sql` | Run `resetDB.sql` first. |
| `'DROP TABLE' cannot be performed on 'X' because it does not exist` | You ran `resetDB.sql` on a new database. Ignore it and continue with `schema.sql`. |
| `Derby driver not found` | `web/WEB-INF/lib/derbyclient.jar` is missing. Copy it from `C:\Program Files\glassfish-4.1.1\javadb\lib\`, then **Clean and Build**. |
| Red errors on `javax.servlet` imports | No server selected. **Properties → Run → Server**, then **Clean and Build**. |
| `HTTP Status 404` | Use the context path `/PetraRTW` and check the Output window for deployment errors. |
| Port 8080 already in use | Stop the other program, or change GlassFish's HTTP port under **Services → Servers**. |
| Product images don't show | Demo product images are in `web/assets/products/`. Do a **Clean and Build** so they are deployed. |

---

## Notes

- The database itself lives in NetBeans' Derby folder (e.g. `%APPDATA%\NetBeans\Derby\petra`), not in this repo. Only the scripts are in the repo.
- Images uploaded while using the app go to `web/uploads/`, which is not committed to git.
- If you add rows to `seedData.sql` with fixed IDs, update the `RESTART WITH` lines at the end of that file to (highest ID + 1).
- Changes made after the peer review (25 Nov 2026) are listed in [`docs/CHANGELOG_REVIEW.md`](docs/CHANGELOG_REVIEW.md).
