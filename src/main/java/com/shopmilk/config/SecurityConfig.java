package com.shopmilk.config;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.config.annotation.authentication.builders.AuthenticationManagerBuilder;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configuration.WebSecurityConfigurerAdapter;
import org.springframework.security.crypto.password.PasswordEncoder;

import com.shopmilk.service.UserService;

@Configuration
@EnableWebSecurity
public class SecurityConfig extends WebSecurityConfigurerAdapter {

    @Autowired
    private UserService userService;

    @Autowired
    private PasswordEncoder passwordEncoder; // inject bean từ PasswordConfig

    @Autowired
    public void configureGlobal(AuthenticationManagerBuilder auth) throws Exception {
        // Set dịch vụ tìm User và PasswordEncoder
        auth.userDetailsService(userService).passwordEncoder(passwordEncoder);
    }

    @Override
    protected void configure(HttpSecurity http) throws Exception {

        http.csrf().disable()
            .authorizeRequests()
            
            // các resource không cần xác thực
            .antMatchers("/css/**", "/js/**", "/img/**", "/vendor/**", "/static/**", "/storage/**",
                         "/fonts/**", "/summernote-0.8.18-dist/**").permitAll()

            .antMatchers("/login", "/register", "/save-ac", "/password", "/password/**").permitAll()

			.antMatchers("/my-orders", "/profile").authenticated()

            // Chỉ tài khoản có role ADMIN mới được vào bất kỳ trang quản trị nào.
            .antMatchers("/admin", "/admin/**").hasRole("ADMIN")

            .and()
            .exceptionHandling()
            .authenticationEntryPoint((request, response, exception) -> {
				if (request.getRequestURI().equals(request.getContextPath() + "/my-orders")) {
					response.sendRedirect(request.getContextPath() + "/login");
				} else {
					response.sendRedirect(request.getContextPath() + "/");
				}
			})
            .accessDeniedHandler((request, response, exception) ->
                    response.sendRedirect(request.getContextPath() + "/"))

            .and()
            .logout()
            .logoutUrl("/perform_logout")
            .logoutSuccessUrl("/home")
            .invalidateHttpSession(true)
            .deleteCookies("JSESSIONID")
            .permitAll()

            .and()
            .formLogin()
            .loginPage("/login")
            .loginProcessingUrl("/perform_login")
            .defaultSuccessUrl("/home", true)
            .failureUrl("/login?login_error=true")
            .permitAll();
    }

    @Bean
    @Override
    public AuthenticationManager authenticationManagerBean() throws Exception {
        return super.authenticationManagerBean();
    }

    // đổi pass thật sang hash code tại đây
    public static void main(String[] args) {
        System.out.println("encrypt password: ");
        System.out.println(new org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder(8).encode("123456"));
    }
}
