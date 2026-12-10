# VOLLEYBALL CENTER MOBILE - Projeto Integrador
## Aplicativo de vôlei construído por um grupo do 3º Ano do Ensino Médio - Sesc/Senac 2025

### 🌐 Teste no navegador: **[volleyballcenter-57da3.web.app](https://volleyballcenter-57da3.web.app)**
Dá para criar uma conta, entrar com o Google ou simplesmente tocar em **"Entrar como visitante"** na tela de login.

<div style="display: flex">
<img src="./print_1.jpg" width="200px">
<img src="./print_2.jpg" width="200px">
<img src="./print_3.jpg" width="200px">
<img src="./print_4.jpg" width="200px">
</div>
<div style="height:15px"></div>
<div style="display: flex">
<img src="./print_5.jpg" width="200px">
<img src="./print_6.jpg" width="200px">
<img src="./print_7.jpg" width="200px">
<img src="./print_8.jpg" width="200px">
</div>

<br/>
<h2>Objetivo</h2>
<p>Um aplicativo de vôlei feito para a região do Paraná, com dicas para iniciantes, e notícias para os interessados, oferecendo uma melhor experiência para quem deseja aprender mais sobre o esporte e sentir-se mais informado, aprofundando-se no mundo do volêi de uma forma mais dinâmica.</p>
<h2>Funcionalidades</h2>
<ul>
  <li>Notícias sobre o vôlei, com destaques na tela inicial</li>
  <li>Regras, fundamentos, rodízios e a história do vôlei</li>
  <li>Loja com produtos em destaque</li>
  <li>Conta de usuário: cadastro com e-mail/senha, login com Google ou <b>modo visitante</b></li>
  <li>Perfil editável e painel de administração (notícias, produtos e usuários)</li>
</ul>

<h2>Versão web</h2>
<p>Além do Android/iOS, o app também roda no navegador e está publicado no <b>Firebase Hosting</b>. No computador ele aparece dentro de uma moldura de celular, para manter a experiência de app; no celular, ocupa a tela inteira. A versão mobile continua igual.</p>

<h2>Feito com: </h2>
<ul>
  <li>FLUTTER</li>
  <li>DART</li>
  <li>FIREBASE (Authentication, Firestore, Storage e Hosting)</li>
</ul>

<h2>Participantes: </h2>
<ul>
  <li><a href="https://github.com/JayOta">JayOta</a></li>
  <li><a href="https://github.com/anarara">anarara</a></li>
  <li><a href="https://github.com/SaraBeraldo">Sara Beraldo</a></li>
  <li><a href="https://github.com/JMaxGuezzo">Jean Max Guezzo</a></li>
  <li><a href="https://github.com/cpelegrin">Carlos Eduardo Simões Pelegrin</a></li>
  <li><a href="https://github.com/euricoinf">Eurico Junior Tozzo</a></li>
</ul>
<br/>
<h4>Visite também nosso site:</h4> <a target="_blank" href="http://volleyballcenter.infinityfreeapp.com/Routes/index.php">http://volleyballcenter.infinityfreeapp.com</a>

<br/>

## Rodando localmente
```bash
flutter pub get
flutter run -d chrome          # web
flutter run                    # celular/emulador Android ou iOS
```

## Publicando a versão web
```bash
flutter build web --release
firebase deploy --only hosting
```
