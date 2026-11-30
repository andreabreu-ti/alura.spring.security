package br.com.alura.spring.security.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class LoginController {

	@GetMapping
	public String carregaPaginaListagem() {
		return "autenticacao/login";
	}
}
