<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" session="false" %>
<%@ page import="forestrisk.Article,java.time.format.DateTimeFormatter" %>
<%!
    private String escape(String text) {
        return text.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;");
    }
%>
<%
String error = (String) request.getAttribute("error");
DateTimeFormatter format = DateTimeFormatter.ofPattern("dd.MM.yyyy");
Article a = (Article) request.getAttribute("article");
%>
<!DOCTYPE html>
<html lang="el">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title><%= a == null ? "Άρθρο" : escape(a.getTitle()) %> | Πρόβλεψη δασικών πυρκαγιών</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>
  <header>
    <a class="brand" href="index.html">Πρόβλεψη δασικών πυρκαγιών</a>
    <nav aria-label="Κύρια πλοήγηση">
      <a href="index.html">Αναζήτηση δάσους</a>
      <a href="blog" class="current">Blog</a>
      <a href="write-article.html">Νέο άρθρο</a>
      <a href="advanced-data.html">Προηγμένα δεδομένα</a>
    </nav>
  </header>
  <main>
<% if (error != null) { %>
    <h1 role="alert"><%= escape(error) %></h1>
<% if (request.getAttribute("retry") != null) { %>
    <p><a href="article?id=<%= request.getAttribute("articleId") %>">Νέα προσπάθεια</a></p>
<% } %>
<% } else { %>
    <article>
      <h1><%= escape(a.getTitle()) %></h1>
      <p class="note"><%= escape(a.getAuthorUsername()) %>, <%= a.getDateOfPublication().format(format) %></p>
<% for (String paragraph : a.getContent().split("\\R{2,}")) { %>
      <p class="text"><%= escape(paragraph) %></p>
<% } %>
    </article>
<% } %>
    <div class="actions"><a href="blog">Επιστροφή στο blog</a></div>
  </main>
  <footer class="note">
    <p>Ομαδική εργασία στο μάθημα Ανάπτυξη και Αρχιτεκτονικές Πληροφοριακών Συστημάτων</p>
  </footer>
</body>
</html>
