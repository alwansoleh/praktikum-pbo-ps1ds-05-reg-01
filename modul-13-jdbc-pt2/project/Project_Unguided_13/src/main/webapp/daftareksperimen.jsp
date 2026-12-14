<%@page import="classes.JDBC, java.sql.ResultSet, java.util.Locale"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Daftar Eksperimen</title>
    </head>
    <body>
        <h2>Daftar Eksperimen Model</h2>
        <%
            JDBC db = new JDBC();
            int total = 0;
            double rata = 0;
            double tertinggi = 0;

            // Ringkasan statistik dihitung oleh SQL, bukan oleh Java
            if (db.isConnected) {
                ResultSet rsStat = db.getData("select count(*) as total, avg(akurasi) as rata, max(akurasi) as tertinggi from eksperimen");
                if (rsStat != null && rsStat.next()) {
                    total = rsStat.getInt("total");
                    rata = rsStat.getDouble("rata");
                    tertinggi = rsStat.getDouble("tertinggi");
                }
            }
        %>
        <p>
            Jumlah total eksperimen: <b><%= total %></b><br />
            Rata-rata akurasi: <b><%= String.format(Locale.US, "%.2f", rata) %>%</b><br />
            Akurasi tertinggi: <b><%= String.format(Locale.US, "%.2f", tertinggi) %>%</b>
        </p>

        <p><a href="tambaheksperimen.jsp">+ Tambah Eksperimen</a></p>

        <table border="1" cellpadding="6" cellspacing="0">
            <tr>
                <th>ID</th>
                <th>Nama Model</th>
                <th>Algoritma</th>
                <th>Akurasi (%)</th>
                <th>Status</th>
                <th>Aksi</th>
            </tr>
            <%
                if (db.isConnected) {
                    ResultSet rs = db.getData("select * from eksperimen order by id");
                    while (rs != null && rs.next()) {
                        int id = rs.getInt("id");
                        double akurasi = rs.getDouble("akurasi");
                        String status = akurasi >= 80 ? "Baik" : "Perlu Ditingkatkan";
                        out.print("<tr>");
                        out.print("<td>" + id + "</td>");
                        out.print("<td>" + rs.getString("nama_model") + "</td>");
                        out.print("<td>" + rs.getString("algoritma") + "</td>");
                        out.print("<td>" + akurasi + "</td>");
                        out.print("<td>" + status + "</td>");
                        out.print("<td><a href='editeksperimen.jsp?id=" + id + "'>Update</a></td>");
                        out.print("</tr>");
                    }
                    db.disconnect();
                } else {
                    out.print("<tr><td colspan='6'>" + db.message + "</td></tr>");
                }
            %>
        </table>
    </body>
</html>