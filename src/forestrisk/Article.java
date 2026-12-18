package forestrisk;

import java.io.IOException;
import java.io.InputStream;
import java.sql.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Properties;

public final class Article {
    private final int article_id;
    private final String title, content, author_username;
    private final LocalDateTime date_of_publication;

    private Article(ResultSet row) throws SQLException {
        article_id = row.getInt("ARTICLE_ID");
        title = row.getString("TITLE");
        content = row.getString("CONTENT");
        author_username = row.getString("USERNAME");
        date_of_publication = row.getTimestamp("DATE_OF_PUBLICATION").toLocalDateTime();
    }

    public int getId() { return article_id; }
    public String getTitle() { return title; }
    public String getContent() { return content; }
    public String getAuthorUsername() { return author_username; }
    public LocalDateTime getDateOfPublication() { return date_of_publication; }

    private static Connection connect() throws SQLException {
        Properties db = new Properties();
        try (InputStream file = Article.class.getResourceAsStream("/db.properties")) {
            if (file == null) throw new SQLException("WEB-INF/classes/db.properties is missing.");
            db.load(file);
        } catch (IOException ex) {
            throw new SQLException("Could not read db.properties.", ex);
        }
        try {
            Class.forName("com.mysql.jdbc.Driver");
        } catch (ClassNotFoundException ex) {
            throw new SQLException("MySQL Connector/J is missing.", ex);
        }
        return DriverManager.getConnection(
            db.getProperty("DB_URL"), db.getProperty("DB_USER"), db.getProperty("DB_PASSWORD"));
    }

    private static final String FROM =
        " FROM articles a JOIN authors au ON a.AUTHOR_ID = au.USER_ID "
      + "JOIN users u ON au.USER_ID = u.USER_ID "
      + "WHERE a.DATE_OF_PUBLICATION <= CURRENT_TIMESTAMP ";

    public static List<Article> published() throws SQLException {
        List<Article> list = new ArrayList<>();
        String sql = "SELECT a.ARTICLE_ID, a.TITLE, NULL AS CONTENT, a.DATE_OF_PUBLICATION, u.USERNAME"
                   + FROM + "ORDER BY a.DATE_OF_PUBLICATION DESC, a.ARTICLE_ID DESC";
        try (Connection db = connect();
             PreparedStatement stmt = db.prepareStatement(sql);
             ResultSet rows = stmt.executeQuery()) {
            while (rows.next()) list.add(new Article(rows));
        }
        return list;
    }

    public static Article open_article(int articleId, Integer userId) throws SQLException {
        String sql = "SELECT a.ARTICLE_ID, a.TITLE, a.CONTENT, a.DATE_OF_PUBLICATION, u.USERNAME"
                   + FROM + "AND a.ARTICLE_ID = ?";
        try (Connection db = connect()) {
            Article article;
            try (PreparedStatement stmt = db.prepareStatement(sql)) {
                stmt.setInt(1, articleId);
                try (ResultSet rows = stmt.executeQuery()) {
                    if (!rows.next()) return null;
                    article = new Article(rows);
                }
            }
            if (userId != null) {
                String save = "INSERT INTO article_reads (USER_ID, ARTICLE_ID, READ_AT) "
                            + "SELECT USER_ID, ?, CURRENT_TIMESTAMP FROM users WHERE USER_ID = ? "
                            + "ON DUPLICATE KEY UPDATE READ_AT = CURRENT_TIMESTAMP";
                try (PreparedStatement stmt = db.prepareStatement(save)) {
                    stmt.setInt(1, articleId);
                    stmt.setInt(2, userId);
                    stmt.executeUpdate();
                }
            }
            return article;
        }
    }
}
