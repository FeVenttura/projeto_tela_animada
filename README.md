# Rick and Morty - Dossiê de Personagens (Galeria de Animações)

Este projeto é um aplicativo Flutter desenvolvido para a **Atividade Prática da Aula 9** da disciplina de Desenvolvimento para Dispositivos Móveis. 

## 🔄 Evolução do Projeto: Do Web para o Mobile
Este aplicativo é a evolução de um **projeto web anterior criado por mim**, que utilizava a API do Rick and Morty em uma interface HTML/JS tradicional. O objetivo desta nova versão em Flutter foi reimaginar essa experiência para dispositivos móveis, focando em:
* **Interatividade Tátil:** Substituição de cliques estáticos por feedbacks visuais e animações de escala.
* **Continuidade Visual:** Uso de transições fluidas entre telas, eliminando a quebra de contexto dos modais da versão web.
* **UI Moderna:** Implementação do Material Design 3 com um tema focado na identidade visual da série.

---

## 📸 Demonstração

![APP Funcionando](screenshots/app.gif)

---

## 🚀 Requisitos Técnicos Implementados

O aplicativo cumpre integralmente todos os requisitos da Aula 9:

### 1. Animação Implícita (`AnimatedContainer`)
Implementada no widget `CharacterCard`. Ao interagir com o card (pressionar), ele executa uma animação de escala (`scale`), reduzindo o tamanho em 5% e ativando uma borda neon com brilho (`boxShadow`), retornando ao estado original ao soltar.

### 2. Animação Explícita (`AnimationController` + `AnimatedBuilder`)
Localizada na `DetailsScreen`. Um controlador gerencia uma rotação infinita de 360 graus de um portal posicionado atrás da imagem do personagem. O uso de `AnimatedBuilder` garante performance ao reconstruir apenas o widget rotacionado.

### 3. Hero Animation
Utilizada para a transição entre a lista e os detalhes. A imagem do personagem "voa" da `HomeScreen` para a `DetailsScreen`, mudando de tamanho e forma de maneira contínua através de tags únicas baseadas no ID da API.

### 4. CustomPainter (Requisito Bônus)
O portal verde foi desenhado programaticamente via código através da classe `PortalPainter`. Utilizei métodos do `Canvas` para criar formas geométricas e pontos de assimetria que permitem visualizar a rotação da animação explícita.

### 5. Material Design 3 e Custom Widgets
* **M3:** Habilitado via `useMaterial3: true` com um esquema de cores (`ColorScheme`) gerado a partir de `Colors.greenAccent`.
* **Assets:** Logo original do projeto integrada via `Image.asset`.
* **Componentização:** Criação de widgets reutilizáveis com passagem de parâmetros, como o `CharacterCard`.

---

## 📂 Organização das Pastas

O projeto segue uma arquitetura de separação de responsabilidades:

* `lib/models/`: Estrutura de dados do Personagem.
* `lib/services/`: Lógica de consumo da API (Service Pattern).
* `lib/widgets/`: Componentes visuais e desenhos customizados.
* `lib/screens/`: Telas principais do aplicativo.
* `assets/images/`: Recursos visuais locais.

---

## 🛠️ Como Executar

1.  Clone este repositório.
2.  Execute `flutter pub get` no terminal para instalar as dependências (pacote `http`).
3.  Certifique-se de que a logo está no caminho `assets/images/png-logo.png`.
4.  Rode o projeto em um emulador ou dispositivo físico com `flutter run`.
5.  Pode ser que o CORS bloqueie a busca pela API e não carregue. Nesse caso inicei o código com `flutter run -d chrome --web-browser-flag "--disable-web-security`

---

**Desenvolvido por: [Fernando Ventura]** **Faculdade Senac Joinville | 5ª Fase ADS**