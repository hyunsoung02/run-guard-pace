package pace;

import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.Locale;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet({"", "/pace"})
public class PaceServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/pace.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String distance = request.getParameter("distance");
        String minutes = request.getParameter("minutes");
        String seconds = request.getParameter("seconds");

        // 오류가 나도 입력값을 그대로 보여 주도록 HTML 특수 문자를 변환해 둔다.
        request.setAttribute("distance", escapeHtml(distance));
        request.setAttribute("minutes", escapeHtml(minutes));
        request.setAttribute("seconds", escapeHtml(seconds));

        String error = null;
        if (distance == null || !distance.matches("[0-9]{1,6}(\\.[0-9]{1,3})?")) {
            error = "거리는 정수 6자리, 소수 3자리 이내의 숫자로 입력해 주세요.";
        } else if (minutes == null || !minutes.matches("[0-9]{1,6}")) {
            error = "분은 0부터 999999까지 정수로 입력해 주세요.";
        } else if (seconds == null || !seconds.matches("[0-5]?[0-9]")) {
            error = "초는 0부터 59까지 정수로 입력해 주세요.";
        } else {
            BigDecimal km = new BigDecimal(distance);
            int runMinutes = Integer.parseInt(minutes);
            int runSeconds = Integer.parseInt(seconds);
            int totalSeconds = runMinutes * 60 + runSeconds;

            if (km.signum() == 0) {
                error = "거리는 0보다 크게 입력해 주세요.";
            } else if (totalSeconds == 0) {
                error = "기록 시간은 1초 이상이어야 해요.";
            } else {
                // 1km당 걸린 초를 반올림한 뒤 분과 초로 나눈다.
                BigDecimal pace = BigDecimal.valueOf(totalSeconds).divide(km, 0, RoundingMode.HALF_UP);
                long paceSeconds = pace.longValueExact();
                long paceMinutes = paceSeconds / 60;
                long remainingSeconds = paceSeconds % 60;
                String result = String.format(Locale.ROOT, "%d:%02d", paceMinutes, remainingSeconds);
                request.setAttribute("result", result);
            }
        }

        request.setAttribute("error", error);
        // 같은 요청을 JSP에 넘기면 입력값과 결과 또는 오류를 함께 읽을 수 있다.
        request.getRequestDispatcher("/WEB-INF/pace.jsp").forward(request, response);
    }

    private static String escapeHtml(String value) {
        if (value == null) {
            return "";
        }
        return value.replace("&", "&amp;").replace("\"", "&quot;")
                .replace("<", "&lt;").replace(">", "&gt;");
    }
}
