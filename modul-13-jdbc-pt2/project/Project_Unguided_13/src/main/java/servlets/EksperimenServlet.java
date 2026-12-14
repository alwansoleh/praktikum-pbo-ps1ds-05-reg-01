package servlets;

import classes.JDBC;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "EksperimenServlet", urlPatterns = {"/EksperimenServlet"})
public class EksperimenServlet extends HttpServlet {

    // Mengamankan tanda petik dan backslash agar tidak merusak query SQL
    private String esc(String s) {
        return s.trim().replace("\\", "\\\\").replace("'", "''");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String menu = request.getParameter("m");
        String id = request.getParameter("id");
        String namaModel = request.getParameter("nama_model");
        String algoritma = request.getParameter("algoritma");
        String akurasiStr = request.getParameter("akurasi");
        boolean update = "upd".equals(menu);

        // Untuk mode ubah, ID harus berupa angka
        int idInt = 0;
        if (update) {
            try {
                idInt = Integer.parseInt(id);
            } catch (Exception e) {
                response.sendRedirect("daftareksperimen.jsp");
                return;
            }
        }

        // Validasi: semua kolom terisi dan akurasi berupa angka 0 sampai 100
        boolean valid = true;
        double akurasi = 0;
        try {
            akurasi = Double.parseDouble(akurasiStr.trim().replace(',', '.'));
            if (Double.isNaN(akurasi) || akurasi < 0 || akurasi > 100) {
                valid = false;
            }
        } catch (Exception e) {
            valid = false;
        }
        if (namaModel == null || namaModel.trim().isEmpty()
                || algoritma == null || algoritma.trim().isEmpty()) {
            valid = false;
        }

        // Jika tidak valid: jangan simpan, kembalikan ke form
        if (!valid) {
            if (update) {
                response.sendRedirect("editeksperimen.jsp?id=" + idInt + "&err=1");
            } else {
                response.sendRedirect("tambaheksperimen.jsp?err=1");
            }
            return;
        }

        JDBC db = new JDBC();
        if (db.isConnected) {
            if (update) {
                db.runQuery("update eksperimen set nama_model = '" + esc(namaModel)
                        + "', algoritma = '" + esc(algoritma)
                        + "', akurasi = " + akurasi
                        + " where id = " + idInt);
            } else {
                db.runQuery("insert into eksperimen (nama_model, algoritma, akurasi) values ('"
                        + esc(namaModel) + "', '" + esc(algoritma) + "', " + akurasi + ")");
            }
            db.disconnect();
        }

        response.sendRedirect("daftareksperimen.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("daftareksperimen.jsp");
    }
}