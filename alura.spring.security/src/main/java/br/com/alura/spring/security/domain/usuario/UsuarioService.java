package br.com.alura.spring.security.domain.usuario;

import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;

@Service
public class UsuarioService implements UserDetailsService {

	private final UsuarioRepository usuarioRepository;
	
	private final PasswordEncoder encriptador;
	
	
	public UsuarioService(UsuarioRepository usuarioRepository, PasswordEncoder encriptador) {
		
		this.usuarioRepository = usuarioRepository;
		this.encriptador = encriptador;
	}
	
	
	@Override
	public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {

		return usuarioRepository.findByEmailIgnoreCase(username)
				.orElseThrow(() -> new UsernameNotFoundException("O usuário não foi encontrado!"));
	}


	public void salvarUsurio(String nome, String email, String senha) {

		String senhaCriptografada = encriptador.encode(senha);
		usuarioRepository.save(new Usuario(nome, email, senhaCriptografada));
	}

}
