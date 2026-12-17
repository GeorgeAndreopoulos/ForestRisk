<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" session="false" %>
<%@ page import="forestrisk.Article,java.util.List,java.time.format.DateTimeFormatter" %>
<%!
    private String escape(String text) {
        return text.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;");
    }
%>
<%
String base = request.getContextPath();
String error = (String) request.getAttribute("error");
DateTimeFormatter format = DateTimeFormatter.ofPattern("dd.MM.yyyy");
%>
<!doctype html>
<html lang="el"><head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>ForestRisk · Άρθρα</title>
<link rel="stylesheet" href="<%= base %>/forest.css">
</head><body>
<header><a href="<%= base %>/blog" class="brand"><svg width="34" height="36" viewBox="0 0 34 36" aria-hidden="true"><path fill="#165846" d="M0 29 10 11 14 18 21 3 34 29Z"/><path stroke="#f8f6ee" fill="none" stroke-width="1.5" d="M15 30 22 17M21 29 26 21"/></svg>ForestRisk</a><span>Το ιστολόγιο</span></header>
<main>
<% if (error != null) { %>
    <h1 class="msg" role="alert"><%= escape(error) %></h1>
    <% if (response.getStatus() == 503) { %>
        <a class="back" href="<%= base %>/article?id=<%= (Integer) request.getAttribute("articleId") %>">Νέα προσπάθεια</a>
    <% } %>
    <p><a class="back" href="<%= base %>/blog">← Επιστροφή στα άρθρα</a></p>
<% } else { %>
<% Article a = (Article) request.getAttribute("article"); %>
<article>
    <a class="back" href="<%= base %>/blog">← Επιστροφή στα άρθρα</a>
    <h1><%= escape(a.getTitle()) %></h1>
    <div class="meta">Κείμενο · <b><%= escape(a.getAuthorUsername()) %></b>
    &nbsp; / &nbsp; <time><%= a.getDateOfPublication().format(format) %></time></div>
    <div class="landscape" aria-hidden="true"></div>
    <% for (String paragraph : a.getContent().split("\\R{2,}")) { %>
        <p><%= escape(paragraph) %></p>
    <% } %>
</article>
<% } %>
</main><footer>ForestRisk <span>Ομάδα 61</span></footer></body></html>
