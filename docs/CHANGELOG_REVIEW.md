# Petra RTW – Changes from Peer Review

Review by: QuintTech group, 25 Nov 2026
Changes made: 29 Dec 2026

**How testing was done:** The system was built and run on a separate test server (GlassFish 4.1.1) with a test copy of the database, created from `schema.sql` and `seedData.sql`. Each fix was checked by sending requests to the running system and checking the returned pages, redirects and database records. Changes to layout and appearance cannot be checked this way. These are marked "Pass (functional) – visual check by screenshot", and the BEFORE/AFTER screenshots are the evidence.

---

## CR-01 – Images do not load

| Item | Details |
|---|---|
| **Change ID** | CR-01 |
| **Date** | 29 Dec 2026 |
| **Use case** | Browse Product, Manage Cart, View Purchase History, Manage Advertisement |
| **Reviewer comment** | Images do not load in Browse Product, Cart, Purchase History product detail and Manage Advertisement. |
| **Cause of the problem** | One shared cause. The sample data (`seedData.sql`) stored image paths that did not point to a real file. Most products stored only a file name (for example `AmayaKurungKebaya.jpg`), so the page looked for the image in the wrong folder. The image files were also never uploaded to GitHub, because the `web/uploads/` folder is excluded from Git. Cart, Purchase History and Advertisement all show the product's stored image path, so all four pages were broken on any computer that downloaded the project. |
| **What was changed** | **Before:** image paths in the sample data pointed to missing files, and the product images were not in the project. **After:** the 11 product images were added to the project in `web/assets/products/`, and every image path in the sample data (products, orders, advertisement) now points to that folder. |
| **Files changed** | `seedData.sql`, `web/assets/products/` (11 new image files) |
| **How it was tested** | 1. Built a fresh database from `schema.sql` and `seedData.sql`. 2. Logged in as a customer and as staff. 3. Opened Browse Product (home page and collection page), Cart, Purchase History detail (order #0015) and Manage Advertisement, and requested every image on each page. 4. Uploaded a new advertisement image as staff and checked that it also loads. |
| **Result** | **Pass.** All images on the four pages loaded (HTTP 200), including the newly uploaded advertisement image. |
| **Screenshots** | CR-01-before.png (from a copy downloaded before 29 Dec 2026, or "not available"), CR-01-after.png |
| **SRS/SDD impact** | None. Only sample data and image files changed. |

> Note: This fix was made earlier on 29 Dec 2026 as part of fixing database setup problems. Anyone with an older copy must download the project again and rerun `resetDB.sql`, `schema.sql` and `seedData.sql`.

---

## CR-02 – Product images do not fit their container

| Item | Details |
|---|---|
| **Change ID** | CR-02 |
| **Date** | 29 Dec 2026 |
| **Use case** | Browse Product |
| **Reviewer comment** | Browse Product: images do not fit inside their container. |
| **Cause of the problem** | On the collection page (opened with "Browse All Collections"), each image box had a fixed height (13.75rem) and was usually wider than it was tall. All product photos are portrait (4:5), so they were shrunk to fit inside the box (`object-fit: contain`), which left empty grey space on both sides. The home page did not have this problem because its boxes already use a portrait shape and fill the box. |
| **What was changed** | **Before:** fixed-height box, image shrunk inside it with empty space around it. **After:** the box uses the same 4:5 portrait shape as the photos (`aspect-ratio: 4/5`), and the image fills the whole box (`width: 100%; height: 100%; object-fit: cover`). This was applied to both in-stock and out-of-stock product cards. |
| **Files changed** | `web/WEB-INF/jsp/customer/homeSales.jsp` |
| **How it was tested** | Opened the "Petra Lebaran 26" collection page as a customer. Checked that all 7 product boxes use the new shape and fill style, that no old style remains, and that all 7 images load. |
| **Result** | **Pass (functional)** – all 7 boxes changed and all images load (HTTP 200). Appearance to be confirmed with screenshots. |
| **Screenshots** | CR-02-before.png, CR-02-after.png (collection page after clicking "Browse All Collections") |
| **SRS/SDD impact** | None. Layout only; the Browse Product screen design may be updated with the new screenshot. |
