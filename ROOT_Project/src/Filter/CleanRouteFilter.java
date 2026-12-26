package Filter;

import java.io.IOException;
import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class CleanRouteFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void destroy() {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        String ctx = req.getContextPath();
        String uri = req.getRequestURI();
        String path = uri.substring(ctx.length());
        if (path.isEmpty()) path = "/";
        boolean isGet = "GET".equalsIgnoreCase(req.getMethod());

        if (path.startsWith("/assets/")
                || "/tuan.jpg".equals(path)
                || "/favicon.ico".equals(path)
                || path.endsWith(".css")
                || path.endsWith(".js")
                || path.endsWith(".woff2")
                || path.endsWith(".webp")
                || path.endsWith(".png")
                || path.endsWith(".jpg")
                || path.endsWith(".svg")
                || path.endsWith(".ico")) {
            chain.doFilter(request, response);
            return;
        }

        if (isGet && ("/admin.jsp".equals(path) || "/admin.html".equals(path))) {
            res.sendRedirect(ctx + "/quan-tri");
            return;
        }

        if ("/quan-tri".equals(path)) {
            req.getRequestDispatcher("/admin.jsp").forward(req, res);
            return;
        }

        chain.doFilter(request, response);
    }
}
