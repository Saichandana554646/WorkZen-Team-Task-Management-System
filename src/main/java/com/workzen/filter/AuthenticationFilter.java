package com.workzen.filter;
import java.io.*;import javax.servlet.*;import javax.servlet.annotation.WebFilter;import javax.servlet.http.*;
@WebFilter(urlPatterns={"/workzen/*"})
public class AuthenticationFilter implements Filter{
 public void doFilter(ServletRequest req,ServletResponse res,FilterChain chain)throws IOException,ServletException{HttpServletRequest r=(HttpServletRequest)req;HttpServletResponse p=(HttpServletResponse)res;if(r.getSession(false)==null||r.getSession(false).getAttribute("user")==null){p.sendRedirect(r.getContextPath()+"/login.jsp");return;}chain.doFilter(req,res);}
}