ForestRisk — Ομάδα 61
Παραδοτέο 2 — Read article

Το use case είναι ενσωματωμένο στην εφαρμογή. Οι μονάδες είναι αυτές του docs/components.pdf: BlogServlet, ArticleServlet, Article, blog.jsp, article.jsp. Οι διαδρομές παρακάτω ξεκινούν από τον αρχικό φάκελο του έργου.

Κώδικας
1. Το WEB-INF/web.xml αντιστοιχίζει το /blog στο BlogServlet και το /article στο ArticleServlet. Αρχική σελίδα είναι το index.html.
2. Το src/forestrisk/BlogServlet.java ζητά τη λίστα από την Article.published() και τη διαβιβάζει ως articles στο WEB-INF/blog.jsp.
3. Κάθε σύνδεσμος στη λίστα στέλνει ένα GET στο /article?id=… με το αναγνωριστικό του άρθρου.
4. Το src/forestrisk/ArticleServlet.java ελέγχει το id και διαβάζει μόνο από την υπάρχουσα συνεδρία το user_id. Αν λείπει, η ανάγνωση επιτρέπεται ως επισκέπτη.
5. Η open_article() στο src/forestrisk/Article.java χρησιμοποιεί SQL με παραμέτρους. Για διαθέσιμο άρθρο και συνδεδεμένο χρήστη καταχωρίζει ή ενημερώνει το READ_AT του ζεύγους (USER_ID, ARTICLE_ID).
6. Το WEB-INF/article.jsp εμφανίζει το κείμενο, τον συγγραφέα και την ημερομηνία. Σε αποτυχία φόρτωσης από τη βάση δίνει σύνδεσμο για νέα προσπάθεια.

Εκτέλεση
1. Σε κενή δοκιμαστική βάση MySQL εκτελέστε πρώτα το sql/schema.sql και μετά το sql/demo.sql. Δεν εκτελούνται στην κοινή βάση.
2. Μεταγλωττίστε με servlet-api.jar που περιέχει javax.servlet (όχι αυτό του Tomcat 10 ή 11):
   javac -encoding UTF-8 --release 8 -cp servlet-api.jar -d WEB-INF/classes src/forestrisk/*.java
3. Βάλτε το MySQL Connector/J στο WEB-INF/lib.
4. Αντιγράψτε τα αρχεία .html, το style.css και τον φάκελο WEB-INF σε έναν φάκελο forestrisk μέσα στο webapps του Tomcat 9. Σε Tomcat 10 ή 11 χρησιμοποιήστε αντί για αυτό τον φάκελο webapps-javaee (δημιουργήστε τον δίπλα στο webapps).
5. Ορίστε στον server τις μεταβλητές περιβάλλοντος FR_DB_URL (π.χ. jdbc:mysql://localhost:3306/forestrisk), FR_DB_USER και FR_DB_PASSWORD. Δεν περιλαμβάνονται κωδικοί.
6. Ανοίξτε το http://localhost:8080/forestrisk/ και επιλέξτε «Blog».

Σύνδεση με το login
Το login πρέπει να παρέχει Integer με όνομα user_id στο session. Αν χρησιμοποιείται άλλο όνομα ή τύπος, προσαρμόστε την ανάκτηση στο ArticleServlet.

Τεκμηρίωση
Ο φάκελος read-article/docs περιέχει το Word του use case και το διάγραμμα μονάδων σε PDF και σε επεξεργάσιμη μορφή draw.io. Ο φάκελος read-article/preview δείχνει την αρχική, αυτόνομη εμφάνιση των σελίδων πριν από την ενσωμάτωση.
