<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" session="false" %>
<%@ page import="forestrisk.Article,java.util.List,java.time.format.DateTimeFormatter" %>
<%!
    private String escape(String text) {
        return text.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;");
    }
%>
<%
String error = (String) request.getAttribute("error");
DateTimeFormatter format = DateTimeFormatter.ofPattern("dd.MM.yyyy");
List<Article> articles = (List<Article>) request.getAttribute("articles");
%>
<!DOCTYPE html>
<html lang="el">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Blog | Πρόβλεψη δασικών πυρκαγιών</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>
  <header>
    <a class="brand" href="index.html">Πρόβλεψη δασικών πυρκαγιών</a>
    <nav aria-label="Κύρια πλοήγηση">
      <a href="index.html">Αναζήτηση δάσους</a>
      <a href="blog" class="current" aria-current="page">Blog</a>
      <a href="write-article.html">Νέο άρθρο</a>
      <a href="advanced-data.html">Προηγμένα δεδομένα</a>
    </nav>
  </header>
  <main>
    <h1>Ενημέρωση για το δάσος</h1>
<% if (error != null) { %>
    <p role="alert"><%= escape(error) %></p>
    <p><a href="blog">Νέα προσπάθεια</a></p>
<% } else { %>
    <p>Άρθρα για την πρόληψη πυρκαγιών και την οικολογία. Η ανάγνωση είναι διαθέσιμη χωρίς σύνδεση.</p>
<% if (articles.isEmpty()) { %>
    <p>Δεν υπάρχουν δημοσιευμένα άρθρα.</p>
<% } %>
<% for (Article a : articles) { %>
    <article>
      <h2><a href="article?id=<%= a.getId() %>"><%= escape(a.getTitle()) %></a></h2>
      <p class="note"><%= escape(a.getAuthorUsername()) %>, <%= a.getDateOfPublication().format(format) %></p>
    </article>
<% } %>
<% } %>
  </main>
  <footer class="note">
    <p>Ομαδική εργασία στο μάθημα Ανάπτυξη και Αρχιτεκτονικές Πληροφοριακών Συστημάτων</p>
  </footer>
</body>
</html>
