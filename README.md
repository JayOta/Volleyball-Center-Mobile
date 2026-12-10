# VOLLEYBALL CENTER MOBILE - Capstone Project
## Volleyball App built by a group of 12th-grade students - Sesc/Senac 2025

### 🌐 Try it in your browser: **[volleyballcenter-57da3.web.app](https://volleyballcenter-57da3.web.app)**
You can create an account, sign in with Google, or just tap **"Entrar como visitante"** (enter as guest) on the login screen.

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
<h2>Objective</h2>
<p>A volleyball app created for the Paraná region (Brazil), featuring tips for beginners and news for enthusiasts. It offers an enhanced experience for those wanting to learn more about the sport and stay informed, diving into the world of volleyball in a more dynamic way.</p>
<h2>Features</h2>
<ul>
  <li>Volleyball news, with highlights on the home screen</li>
  <li>Rules, fundamentals, rotations and the history of volleyball</li>
  <li>Store with featured products</li>
  <li>User accounts: email/password sign-up, Google sign-in or <b>guest mode</b></li>
  <li>Editable profile and an admin panel (news, products and users)</li>
</ul>

<h2>Web version</h2>
<p>Besides Android/iOS, the app also runs in the browser and is published on <b>Firebase Hosting</b>. On a computer it is shown inside a phone frame, to keep the app experience; on a phone it fills the whole screen. The mobile version is unchanged.</p>

<h2>Built with: </h2>
<ul>
  <li>FLUTTER</li>
  <li>DART</li>
  <li>FIREBASE (Authentication, Firestore, Storage and Hosting)</li>
</ul>

<h2>Contributors: </h2>
<ul>
  <li><a href="https://github.com/JayOta">JayOta</a></li>
  <li><a href="https://github.com/anarara">anarara</a></li>
  <li><a href="https://github.com/SaraBeraldo">Sara Beraldo</a></li>
  <li><a href="https://github.com/JMaxGuezzo">Jean Max Guezzo</a></li>
  <li><a href="https://github.com/cpelegrin">Carlos Eduardo Simões Pelegrin</a></li>
  <li><a href="https://github.com/euricoinf">Eurico Junior Tozzo</a></li>
</ul>
<br/>
<h4>Also visit our website:</h4> <a target="_blank" href="http://volleyballcenter.infinityfreeapp.com/Routes/index.php">http://volleyballcenter.infinityfreeapp.com</a>

<br/>

## Running locally
```bash
flutter pub get
flutter run -d chrome          # web
flutter run                    # Android/iOS device or emulator
```

## Deploying the web version
```bash
flutter build web --release
firebase deploy --only hosting
```
