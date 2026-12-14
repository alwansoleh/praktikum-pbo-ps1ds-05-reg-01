<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Eksperimen</title>
    </head>
    <body>
        <h2>Form Edit Eksperimen</h2>
        <%
            String id = request.getParameter("id");
            String namaModel = "";
            String algoritma = "";
            String akurasi = "";
            boolean ada = false;

            JDBC db = new JDBC();
            if (db.isConnected) {
                try {
                    int idInt = Integer.parseInt(id);
                    ResultSet rs = db.getData("select * from eksperimen where id = " + idInt);
                    if (rs != null && rs.next()) {
                        ada = true;
                        namaModel = rs.getString("nama_model").replace("\"", "&quot;");
                        algoritma = rs.getString("algoritma").replace("\"", "&quot;");
                        akurasi = String.valueOf(rs.getDouble("akurasi"));
                    }
                } catch (Exception e) {
                    ada = false;
                }
                db.disconnect();
            } else {
                out.print("<p>" + db.message + "</p>");
            }

            if (request.getParameter("err") != null) {
                out.print("<p style='color:red'>Data tidak valid. Semua kolom wajib diisi dan akurasi harus angka 0 sampai 100.</p>");
            }

            if (ada) {
        %>
        <form method="post" action="EksperimenServlet?m=upd&id=<%= id %>">
            Nama Model: <input type="text" name="nama_model" value="<%= namaModel %>" maxlength="50" required /><br /><br />
            Algoritma: <input type="text" name="algoritma" value="<%= algoritma %>" maxlength="30" required /><br /><br />
            Akurasi (%): <input type="text" name="akurasi" value="<%= akurasi %>" required /><br /><br />
            <input type="submit" value="Simpan" />
        </form>
        <%
            } else if (db.isConnected) {
                out.print("<p>Data tidak ditemukan.</p>");
            }
        %>
        <br />
        <a href="daftareksperimen.jsp">&larr; Kembali ke Daftar Eksperimen</a>
    </body>
</html>