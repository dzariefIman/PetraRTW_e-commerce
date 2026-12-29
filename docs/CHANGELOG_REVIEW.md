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

---

## CR-03 – "Change Payment Method" returns to the bank page

| Item | Details |
|---|---|
| **Change ID** | CR-03 |
| **Date** | 29 Dec 2026 |
| **Use case** | Make Payment (alternative flow: change payment method), started from View Purchase History |
| **Reviewer comment** | "Change Payment Method" returns to the bank page. It should go to the choose payment method page. |
| **Cause of the problem** | When the customer clicked **Change Payment** on an unpaid order, the system cancelled the old payment and created a new one with the **same** payment method, then sent the customer straight to the payment gateway. So the customer saw the same bank page again and had no way to choose another method. There was no "choose payment method" page for an existing order; the only one was the checkout page, which works from the cart (and the cart is already empty after checkout). |
| **What was changed** | **Before:** Change Payment → same bank page. **After:** Change Payment → new **Choose Payment Method** page with the same options as checkout (FPX Online Banking with bank list, Debit Card, Credit Card). The current method is pre-selected, and the page shows the order number and total. When the customer clicks **Continue to Payment**, the system cancels (voids) the old payment, saves the new method on the order, creates a new payment, and opens the correct page (bank login page for FPX, card page for Debit/Credit). If no method is chosen, or FPX is chosen without a bank, an error message is shown. **Back to Order** returns to the order detail page. Only orders with status "Awaiting Payment" can be changed. The confirmation message on the order page was updated to match. |
| **Files changed** | `src/java/petra/controller/PurchaseServlet.java`, `src/java/petra/dao/OrderDAO.java` (new method `updatePaymentMethod`), `web/WEB-INF/jsp/customer/changePayment.jsp` (new page), `web/WEB-INF/jsp/customer/purchaseDetail.jsp` (confirmation text) |
| **How it was tested** | Reproduced first: placed an FPX (Maybank2u) order, left the bank page, clicked Change Payment → it opened the Maybank2u page again (problem confirmed). After the fix, on order #0017: 1. Change Payment opens "Choose Payment Method" with FPX pre-selected. 2. FPX without a bank → error "Please select your bank for FPX Online Banking." 3. No method → error "Please select a payment method." 4. Credit Card → Credit Card payment page. 5. Changed again to FPX + CIMB Clicks → CIMB bank page. 6. A paid order (#0015) cannot be changed (returns to its detail page). 7. Database check: all old payments for #0017 are VOIDED, only the latest one is active, and the order's payment method was updated. |
| **Result** | **Pass** (all 7 checks). |
| **Screenshots** | CR-03-before.png (bank page shown after clicking Change Payment), CR-03-after.png (new Choose Payment Method page) |
| **SRS/SDD impact** | **Yes.** SRS: update the "change payment method" alternative flow of Make Payment / View Purchase History. New steps: system shows the Choose Payment Method page → customer selects a method (and bank for FPX) → system voids the old payment, updates the order's payment method and creates a new payment → system shows the payment page for the chosen method. SDD: add the new screen "Choose Payment Method"; update the sequence diagram for changing payment method (PurchaseServlet now calls `OrderDAO.updatePaymentMethod`); add `updatePaymentMethod()` to OrderDAO in the class diagram. |

---

## CR-04 – Card payment form does not show which field is wrong

| Item | Details |
|---|---|
| **Change ID** | CR-04 |
| **Date** | 29 Dec 2026 |
| **Use case** | Make Payment (Debit/Credit Card) |
| **Reviewer comment** | The card payment form does not show which field is wrong. Add an error message beside each field. |
| **Cause of the problem** | The server checked all four card fields (card number, cardholder name, expiry, CVV) in one combined condition. If any of them was wrong, it showed only one general message at the top: "Please fill in all required fields correctly." The page also cleared everything the customer had typed. In addition, the order number disappeared after an error, because the order details were not sent back to the page. |
| **What was changed** | **Before:** one general message, no field highlighted, all fields cleared, order number blank. **After:** each field is checked separately, and a red message appears under the wrong field, with a red border on that field. Messages: "Please enter your card number." / "Card number must be 16 digits.", "Please enter the cardholder name as shown on the card.", "Please enter the expiry date." / "Use the format MM/YY, for example 08/27.", "Please enter the CVV." / "CVV must be 3 digits." The card number, name and expiry stay filled in after an error (CVV is cleared for security). The order number now shows after an error and after a declined payment. The validation rules themselves did not change. |
| **Files changed** | `src/java/petra/controller/PaymentGatewayServlet.java`, `web/WEB-INF/jsp/customer/cardPayment.jsp` |
| **How it was tested** | Reproduced first: card number "1234" and CVV "1" gave only the general message, and the order number was blank. After the fix (order #0018, Debit Card): 1. All four fields wrong → four separate messages, four red borders, order number #0018 shown, card number and expiry kept, CVV not kept. 2. All fields empty → four "Please enter…" messages. 3. Only the CVV wrong → only the CVV message; a name containing HTML characters was shown safely (escaped). 4. Valid card 4242 4242 4242 4242 → payment complete. |
| **Result** | **Pass** (checks 1–3). Check 4 passed on the second try; the first try was randomly declined because of a separate bug found during testing (see EX-01). |
| **Screenshots** | CR-04-before.png (card page with only the general message), CR-04-after.png (card page with messages under each field) |
| **SRS/SDD impact** | SRS: the Make Payment exception flow "invalid card details" can now say "the system shows an error message beside each invalid field". SDD: update the card payment screen design. |

---

## EX-01 – Test card numbers typed with spaces were not recognised (found during testing, not from the review)

| Item | Details |
|---|---|
| **Change ID** | EX-01 |
| **Date** | 29 Dec 2026 |
| **Use case** | Make Payment (Debit/Credit Card) |
| **Reviewer comment** | None. Found while testing CR-04. |
| **Cause of the problem** | The card page hint tells the customer to type the test cards with spaces ("4242 4242 4242 4242" = success, "4000 0000 0000 0002" = decline). The validation removed the spaces, but the payment simulation compared the number **with** the spaces. So neither test card was recognised, and the payment result was random (95% success). The "decline" card was usually accepted, and the order was marked as paid. |
| **What was changed** | **Before:** card number compared with spaces, so the test cards did not work as described. **After:** spaces are removed before the card number is checked, so both test cards always behave as the hint says. |
| **Files changed** | `src/java/petra/controller/PaymentGatewayServlet.java` (one line) |
| **How it was tested** | Reproduced first: "4000 0000 0000 0002" was accepted and the order was marked PAID. After the fix: the decline card (with spaces) was declined 10 out of 10 times; the success card (with spaces) was paid on 8 out of 8 orders. (Two more test orders could not be placed because the test product ran out of stock; this was a test setup issue, not a failure of the fix.) |
| **Result** | **Pass** |
| **Screenshots** | Optional: EX-01-after.png (payment declined message after using 4000 0000 0000 0002) |
| **SRS/SDD impact** | None. |

---

## CR-05 – Payment option can only be clicked on the text

| Item | Details |
|---|---|
| **Change ID** | CR-05 |
| **Date** | 29 Dec 2026 |
| **Use case** | Make Payment (choose payment method at Checkout, and on the new Choose Payment Method page from CR-03) |
| **Reviewer comment** | The payment option can only be clicked on the text. Make the whole box clickable. |
| **Cause of the problem** | Each payment option box was a `<div>` holding a radio button and a text label. In HTML, only the radio button and its own label respond to a click, so clicking the empty part of the box did nothing. The box already showed a "hand" cursor, which made it look clickable. |
| **What was changed** | **Before:** `<div class="payment-option">` with radio button + `<label>` text inside. **After:** the whole box is now the `<label class="payment-option">`, with the radio button and the text (`<span>`) inside it. Clicking anywhere in the box selects that option. The look of the box did not change. The CSS rule for the option text was updated to apply to the new `<span>`. |
| **Files changed** | `web/WEB-INF/jsp/customer/checkout.jsp`, `web/WEB-INF/jsp/customer/changePayment.jsp`, `web/customer/style.css` |
| **How it was tested** | Opened the Checkout page and the Choose Payment Method page. Checked that all 3 options on each page (FPX, Debit Card, Credit Card) now have the radio button inside the clickable box, and that the text style still applies. Placed an order with Debit Card to confirm the form still submits. |
| **Result** | **Pass (functional)** – 3 of 3 options changed on both pages, and checkout works. Clicking the empty part of a box must be confirmed in the browser by the student (cannot be checked without a browser). |
| **Screenshots** | CR-05-before.png, CR-05-after.png (Checkout page; for "after", click the empty right side of the "Credit Card" box and show it selected) |
| **SRS/SDD impact** | None. |

---

## CR-06 – Secure card payment page is too small

| Item | Details |
|---|---|
| **Change ID** | CR-06 |
| **Date** | 29 Dec 2026 |
| **Use case** | Make Payment (Debit/Credit Card and FPX Online Banking) |
| **Reviewer comment** | The secure card payment page is too small. |
| **Cause of the problem** | The card payment page has its own styles with small fixed sizes: the form area was limited to 460px wide, labels were 13px, inputs and text 14px, and hints 11px. On a laptop screen the form looked small and narrow. The FPX bank login page had the same problem (420px wide, 13px labels), so it was enlarged too, at the student's request, to keep both payment pages consistent. |
| **What was changed** | **Before:** card page 460px wide, FPX page 420px wide, labels 13px, inputs 14–15px, buttons 15px. **After (both pages):** 640px wide, labels 15px, inputs 17px with more padding, buttons 17px, larger page headers (card 26px, FPX 28px), larger order summary text (16px), hints and footer 13px, and more padding inside the white box. Colours, layout and order of fields did not change. |
| **Files changed** | `web/WEB-INF/jsp/customer/cardPayment.jsp`, `web/WEB-INF/jsp/customer/fpxPayment.jsp` (style section only) |
| **How it was tested** | Opened the Credit Card payment page and the FPX (RHB Now) bank page for order #0028. Checked that both pages load and use the new sizes (640px width, 17px inputs and buttons). Completed an FPX payment to confirm the form still works. |
| **Result** | **Pass (functional)** – both pages load with the new sizes and payment still works. Visual size to be confirmed with screenshots. |
| **Screenshots** | CR-06-before-card.png, CR-06-after-card.png, CR-06-before-fpx.png, CR-06-after-fpx.png (take all at 100% browser zoom) |
| **SRS/SDD impact** | SDD: update the card payment and FPX payment screen designs with the new screenshots. SRS: none. |

---

## CR-07 – Removing a product from the cart has no confirmation

| Item | Details |
|---|---|
| **Change ID** | CR-07 |
| **Date** | 29 Dec 2026 |
| **Use case** | Manage Cart (remove item) |
| **Reviewer comment** | Removing a product has no confirmation. Add one. |
| **Cause of the problem** | The **Remove** button in the cart was a plain link to the remove action. One click deleted the item at once, with no chance to cancel. |
| **What was changed** | **Before:** one click on Remove deleted the item. **After:** clicking Remove shows a confirmation box, for example "Remove Wayuni Kurung Pahang (size XL) from your cart?". The item is removed only if the customer clicks **OK**; **Cancel** keeps it. This uses the same browser confirmation box already used for "Cancel Order". It applies to both in-stock and out-of-stock items. |
| **Files changed** | `web/WEB-INF/jsp/customer/cart.jsp` |
| **How it was tested** | Added two items to the cart. Checked that both Remove links show the confirmation with the correct product name and size. Confirmed that removing an item (after OK) still works: 2 items → 1 item. |
| **Result** | **Pass (functional)**. The OK/Cancel box itself appears in the browser and should be shown in the AFTER screenshot. |
| **Screenshots** | CR-07-before.png (cart before clicking Remove), CR-07-after.png (confirmation box shown after clicking Remove) |
| **SRS/SDD impact** | SRS: add a step to the Manage Cart "remove item" flow: "System asks the customer to confirm the removal. If the customer cancels, the item stays in the cart." SDD: none. |

---

## CR-08 – Only quantity can be edited in the cart, not size

| Item | Details |
|---|---|
| **Change ID** | CR-08 |
| **Date** | 29 Dec 2026 |
| **Use case** | Manage Cart (edit item) |
| **Reviewer comment** | Only quantity can be edited, not size. Allow size editing, and check stock if it is tracked by size. |
| **Cause of the problem** | The cart page showed the size as plain text ("Size: M"), and the system only had an "update quantity" action for cart items. To change size, the customer had to remove the item and add it again from the product page. Stock **is** tracked by size in the database (columns `size_s`, `size_m`, `size_l`, `size_xl` in PRODUCTS), so a size change must check the stock of the new size. |
| **What was changed** | **Before:** size shown as text; only quantity could be changed. **After:** each cart item has a **Size** dropdown (S, M, L, XL). Each option shows how many are left, for example "L (10 left)"; sizes with no stock show "(out of stock)" and cannot be selected. Choosing a size saves it at once. The system checks the stock of the new size again: if it is out of stock, the size is not changed and an error is shown. If the quantity is more than the stock of the new size, the quantity is reduced to the available stock and the customer is told. If the same product in the new size is already in the cart, the two lines are combined into one. A green or red message at the top of the cart explains what happened. A customer can only change items in their own cart. No database change was needed (the CART table already has a `size` column). |
| **Files changed** | `src/java/petra/controller/CartServlet.java` (new `change_size` action), `src/java/petra/dao/CartDAO.java` (new `findById`, `updateSizeAndQuantity`; stock of all sizes is now read), `src/java/petra/model/Cart.java` (stock of each size), `web/WEB-INF/jsp/customer/cart.jsp` (dropdown and messages), `web/customer/style.css` (dropdown style) |
| **How it was tested** | Test product "Dark Olive" (stock S=1, M=8, L=10, XL=5) and "Ophelia" (L=0). 1. Dropdown shows all sizes with the correct stock. 2. M → L: size changed, quantity kept, success message. 3. Quantity 3 in M → S (only 1 in stock): quantity reduced to 1, message "Quantity set to 1 because only 1 is in stock." 4. S → L when L is already in the cart: combined into one line with quantity 2, message shown. 5. Ophelia: L shows "(out of stock)" and is disabled; a forced change to L was rejected with "Size L of Ophelia Kurung Pahang is out of stock. Please choose another size." and nothing changed. 6. Another customer tried to change this cart line: nothing changed. 7. Checkout page still loads. |
| **Result** | **Pass** (all 7 checks). |
| **Screenshots** | CR-08-before.png (cart with "Size: M" as text), CR-08-after.png (cart with the size dropdown open, and a message after changing size) |
| **SRS/SDD impact** | **Yes.** SRS: add "change size" to the Manage Cart use case, with the stock check rules above (out of stock → error; quantity reduced to stock; same size already in cart → combined). SDD: add `findById()` and `updateSizeAndQuantity()` to CartDAO and `getStockForSize()` to Cart in the class diagram; add a sequence diagram or update the Manage Cart one for "change size"; update the cart screen design. |

---

## CR-09 – Create Account form is too small, and "Create account" text is almost transparent

| Item | Details |
|---|---|
| **Change ID** | CR-09 |
| **Date** | 29 Dec 2026 |
| **Use case** | Create Account (Register) |
| **Reviewer comment** | The Create Account form is too small, and the "Create account" text is almost transparent. |
| **Cause of the problem** | The Create Account pop-up was limited to 320px wide with 14px text and inputs. The "Create account." link under the login form used a light grey colour (#999) at 14px, so it looked faded and did not look like a link. |
| **What was changed** | **Before:** pop-up 320px wide, 14px inputs and buttons, title in the default small size; "Create account." in light grey. **After:** pop-up 460px wide with more padding, a 24px title, 16px inputs with more padding, and 16px buttons. On short screens the pop-up scrolls instead of being cut off. The "Create account." link is now in the system's brown colour (#5a3913), bold, underlined and 16px, so it is clearly visible and looks clickable. |
| **Files changed** | `web/WEB-INF/jsp/login.jsp` (style section only) |
| **How it was tested** | Opened the login page and checked that the new styles are applied. Registered a new customer account ("friend2") through the form and logged in with it, to confirm registration still works. |
| **Result** | **Pass (functional)** – styles applied and registration works. Visual size and colour to be confirmed with screenshots. |
| **Screenshots** | CR-09-before.png, CR-09-after.png (login page with the "Create account" link, and the Create Account pop-up open) |
| **SRS/SDD impact** | SDD: update the Create Account screen design. SRS: none. |

---

## CR-10 – Login area and font are too small

| Item | Details |
|---|---|
| **Change ID** | CR-10 |
| **Date** | 29 Dec 2026 |
| **Use case** | Login |
| **Reviewer comment** | The login area and font are too small. |
| **Cause of the problem** | The login box had its own small fixed sizes: it was limited to 360px wide, the "Login" title was 20px, and the role buttons, inputs, links and the Sign in button were all 14px. On a laptop screen the box looked small compared with the background. |
| **What was changed** | **Before:** box 360px wide, title 20px, all text and inputs 14px. **After:** box 440px wide with more padding, title 28px, CUSTOMER/STAFF buttons 15px and larger, inputs 16px with more padding, Back link and Sign in button 16px, and error/success messages 15px. Colours and layout did not change. |
| **Files changed** | `web/WEB-INF/jsp/login.jsp` (style section only) |
| **How it was tested** | Opened the login page and checked that the new styles are applied. Logged in as a customer (dzariefIman) and as staff (dzariefAdmin), and tried a wrong password to check that the "Invalid credentials" message still appears. |
| **Result** | **Pass (functional)** – both logins work and the error message still shows. Visual size to be confirmed with screenshots. |
| **Screenshots** | CR-10-before.png, CR-10-after.png (login page at 100% browser zoom) |
| **SRS/SDD impact** | SDD: update the Login screen design. SRS: none. |

---

## CR-11 – "Browse All Collections" looks like a search button

| Item | Details |
|---|---|
| **Change ID** | CR-11 |
| **Date** | 29 Dec 2026 |
| **Use case** | Browse Product |
| **Reviewer comment** | "Browse All Collections" looks like a search button. Make it look like a navigation button. |
| **Cause of the problem** | The link had a thin grey border, a transparent background and small grey capital letters (0.78vw, about 10px on a laptop). It sits in a column layout, which stretched it across the whole width of the side panel. Together this made it look like a search box or search button, not a link to another page. |
| **What was changed** | **Before:** full-width box with a thin grey border, transparent background, small grey text. **After:** a compact solid brown button (#5a3913, the system's main colour) with white bold text and an arrow ("BROWSE ALL COLLECTIONS →"). It matches the existing "← BACK" button on the collection page. The text size is now 13–16px depending on screen width, instead of about 10px. It still opens the same collection page. |
| **Files changed** | `web/WEB-INF/jsp/customer/home.jsp` |
| **How it was tested** | Opened the home page as a customer. Checked that both collection rows (Petra Essential, Petra Lebaran 26) use the new button style and that no old style remains. Opened both links and checked that the collection pages load. |
| **Result** | **Pass (functional)** – 2 of 2 buttons changed and both links work. Appearance to be confirmed with screenshots. |
| **Screenshots** | CR-11-before.png, CR-11-after.png (home page, left side of a collection row) |
| **SRS/SDD impact** | SDD: update the Browse Product (home page) screen design. SRS: none. |

---

## CR-12 – Add Product button is not in a clearly visible position

| Item | Details |
|---|---|
| **Change ID** | CR-12 |
| **Date** | 29 Dec 2026 |
| **Use case** | Manage Product (add product) |
| **Reviewer comment** | Manage Product: move the Add Product button to a clearly visible position. |
| **Cause of the problem** | The "+ Add Product" button sat at the far right end of the title row (the row is spread from left to right). On a wide screen it was far from the title and the search form, where staff look first. The text was also small (0.95vw, about 13px on a laptop). |
| **What was changed** | **Before:** small button at the far right of the "Product Management" title row. **After:** the button is directly under the "Product Management" title, on the left, above the search form, so it is the first action staff see. It is larger (14–17px text depending on screen width, more padding) and keeps the same brown colour. It still opens the same Add Product form. Position chosen by the student: under the title, on the left. |
| **Files changed** | `web/WEB-INF/jsp/salesAdmin/products.jsp`, `web/salesAdmin/style.css` (new `stacked` and `btn-add-lg` styles, used only on this page) |
| **How it was tested** | Logged in as staff and opened Manage Product. Checked that the page shows the title first and the Add Product button directly under it, that the new styles are loaded, and that the button still calls the Add Product form. Added a test product "CR12 Test Shawl" and found it in the product list by search. |
| **Result** | **Pass (functional)**. Position and size to be confirmed with screenshots. |
| **Screenshots** | CR-12-before.png, CR-12-after.png (Manage Product page, top part) |
| **SRS/SDD impact** | SDD: update the Manage Product screen design. SRS: none. |

---

## CR-13 – Delete button on Manage Advertisement is small, with inconsistent size and placement

| Item | Details |
|---|---|
| **Change ID** | CR-13 |
| **Date** | 29 Dec 2026 |
| **Use case** | Manage Advertisement (delete advertisement) |
| **Reviewer comment** | Manage Advertisement: the delete button is small, with inconsistent size and placement. |
| **Cause of the problem** | The advertisement buttons use the class names `btn-edit` and `btn-delete`. The same class names are also used for the small buttons in staff tables, and those small styles (with `!important`) come later in the CSS file, so they overrode the advertisement button size. As a result, Edit and Delete were smaller than Publish. Edit was not wrapped in a form like the other two, so its width was different. On published advertisements, Delete was the only button, so it stretched across the whole card, while on drafts it was one third wide. |
| **What was changed** | **Before:** Edit and Delete smaller than Publish; different widths; Delete full-width on published cards but one third on drafts. **After:** new styles that apply only to advertisement cards. All buttons (Edit, Publish, Delete) now have the same size (13–16px text depending on screen width, same padding) and each takes one third of the card width. Delete is always the last button, on the right, on both draft and published cards. Colours and icons did not change. The delete confirmation box was not changed. |
| **Files changed** | `web/salesAdmin/style.css` (3 new rules, used only by advertisement cards) |
| **How it was tested** | Logged in as staff and opened Manage Advertisement with one draft and one published advertisement. Checked that the new styles are loaded, that the draft card shows Edit, Publish, Delete in that order, and that the published card shows Delete. Deleted an advertisement to confirm delete still works (2 → 1 advertisements). |
| **Result** | **Pass (functional)**. Equal size and right-side placement to be confirmed with screenshots. |
| **Screenshots** | CR-13-before.png, CR-13-after.png (Manage Advertisement page with a draft and a published advertisement) |
| **SRS/SDD impact** | SDD: update the Manage Advertisement screen design. SRS: none. |

---

## CR-14 – Manage Feedback wording (not changed)

| Item | Details |
|---|---|
| **Change ID** | CR-14 |
| **Date** | 29 Dec 2026 |
| **Use case** | Manage Feedback |
| **Reviewer comment** | The feature wording is wrong; the reviewer noted "submit feedback". |
| **Cause of the problem** | Not a defect. The current wording was checked against the SRS use case name "Manage Feedback". Current wording on screen: **Customer:** "Give Feedback" (button on the purchase detail page and page title), form field "Feedback" with a "Submit" button, "My Reviews" page with "Write New Review", and "Customer Feedback" on the Promotions page. **Staff:** "View Feedback" in the sidebar and "Customer Feedback" as the page title. |
| **What was changed** | Nothing. The student (system owner) decided the wording does not need to change. |
| **Files changed** | None |
| **How it was tested** | Not applicable. |
| **Result** | **Not changed** – decision by the system owner. |
| **Screenshots** | Not required. |
| **SRS/SDD impact** | None. |

---

## Summary of all changes

| Change ID | Use case | Reviewer comment (short) | Files changed | Result |
|---|---|---|---|---|
| CR-01 | Browse Product, Manage Cart, View Purchase History, Manage Advertisement | Images do not load | `seedData.sql`, `web/assets/products/` | Pass |
| CR-02 | Browse Product | Images do not fit their container | `homeSales.jsp` | Pass (functional) |
| CR-03 | Make Payment | Change Payment Method returns to the bank page | `PurchaseServlet.java`, `OrderDAO.java`, `changePayment.jsp` (new), `purchaseDetail.jsp` | Pass |
| CR-04 | Make Payment | Card form does not show which field is wrong | `PaymentGatewayServlet.java`, `cardPayment.jsp` | Pass |
| EX-01 | Make Payment | (Found in testing) test cards with spaces not recognised | `PaymentGatewayServlet.java` | Pass |
| CR-05 | Make Payment | Payment option clickable on text only | `checkout.jsp`, `changePayment.jsp`, `customer/style.css` | Pass (functional) |
| CR-06 | Make Payment | Secure card payment page too small (FPX page also enlarged) | `cardPayment.jsp`, `fpxPayment.jsp` | Pass (functional) |
| CR-07 | Manage Cart | No confirmation when removing a product | `cart.jsp` | Pass (functional) |
| CR-08 | Manage Cart | Size cannot be edited in the cart | `CartServlet.java`, `CartDAO.java`, `Cart.java`, `cart.jsp`, `customer/style.css` | Pass |
| CR-09 | Create Account | Form too small, "Create account" text almost transparent | `login.jsp` | Pass (functional) |
| CR-10 | Login | Login area and font too small | `login.jsp` | Pass (functional) |
| CR-11 | Browse Product | "Browse All Collections" looks like a search button | `home.jsp` | Pass (functional) |
| CR-12 | Manage Product | Add Product button not clearly visible | `products.jsp`, `salesAdmin/style.css` | Pass (functional) |
| CR-13 | Manage Advertisement | Delete button small, inconsistent size and placement | `salesAdmin/style.css` | Pass (functional) |
| CR-14 | Manage Feedback | Wording | None | Not changed (owner decision) |

**"Pass (functional)"** means the change was checked on the running system (pages load, new styles and elements are present, and features still work), but the visual result (size, colour, position) can only be confirmed with the BEFORE/AFTER screenshots.

No database schema changes were made. No new frameworks or libraries were added.

---

## Not fixed, with reason

| Item | Reason |
|---|---|
| CR-14 Manage Feedback wording | The system owner decided the current wording matches the SRS use case "Manage Feedback", so it was not changed. |
| Small text on other pages when using a small laptop screen | Many customer and staff pages size their text by screen width (vw units), so text is smaller on small laptop screens. Only the pages named by the reviewer were changed, to keep each fix small. Changing every page would be a larger redesign. |
| Product images are WebP files with a `.jpg` name | Found during CR-01. Modern browsers (Chrome, Edge, Firefox, Safari 14+) show them correctly, so they were not converted. Very old browsers may not show them. |
| Error page when the payment page link is edited by hand | Found during EX-01 testing. If `payment_id` in the address is not a number, the server shows an error page (HTTP 500) instead of going back. A normal user cannot reach this by using the system's buttons, so it was not in the scope of this review. |
| Cart quantity and remove actions do not check stock or owner on the server | Found during CR-08. The existing "update quantity" action relies on the browser's maximum value for stock, and "update quantity" and "remove" do not check that the cart item belongs to the logged-in customer. The new "change size" action does both checks. The existing actions were not changed because they were not part of the review comments. |
| Card expiry date in the past is accepted | Found during CR-04. The validation only checks the MM/YY format, not whether the card has expired. The validation rules were kept the same, as the reviewer asked only for clearer messages. |
