# Bellacosa Mainframe Mobile Portfolio

Projeto DIO — Criando seu App de Portfólio. Autor: Vagner Renato Bellacosa.

Aplicativo independente em React Native/Expo, com perfil, foto, contatos, árvore de habilidades, projetos, reconhecimentos, trajetória, tema claro/escuro, compartilhamento nativo e terminal 3270 fictício.

## Instalação

Requisitos: Node.js LTS, npm, internet, Expo Go compatível ou emulador. Extraia o pacote. No Windows execute `powershell -ExecutionPolicy Bypass -File .\setup.ps1`; no Linux/macOS execute `bash setup.sh`. Os scripts criam uma pasta irmã `bellacosa-portfolio-app`, instalam dependências e copiam os fontes. Depois, nessa pasta, execute `npx expo start`. Se o ambiente Expo exigir configuração adicional de Reanimated/Worklets, siga a documentação da versão instalada.

## Personalização

Em Configurações escolha sua fotografia da galeria, altere o tema e preencha os contatos HTTPS ou mailto. Os links não confirmados ficam vazios; o blog é uma URL sugerida a verificar. Edite `src/profile.cjs` para ajustar competências, projetos, links, indicadores e reconhecimentos. Níveis são autoavaliações ilustrativas; métricas são históricas, não consultas em tempo real. Não há fotografia real incluída, apenas avatar VB até selecionar uma. Dados ficam no dispositivo sem criptografia; não inclua informações sensíveis.

## Arquitetura

Drawer externo -> Native Stack -> Bottom Tabs (Perfil, Skills, Projetos). Detalhes do projeto são empilhados no Stack. Certificações, Trajetória, Configurações e Terminal são rotas do Drawer. Context compartilha preferências; AsyncStorage persiste foto (URI), tema e contatos. A imagem é copiada para o diretório privado do app. Não existe backend.

## Testes

`node --test tests/domain.test.cjs` valida filtros, níveis e links. Consulte `docs/homologacao.md` para testes nativos. A execução em celular não foi verificada neste ambiente.

## Publicação

Crie um repositório público vazio no GitHub, na pasta Expo gerada execute `git init`, `git add .`, `git commit -m "feat: portfolio mobile"`, `git branch -M main`, `git remote add origin https://github.com/SEU-USUARIO/bellacosa-mainframe-mobile-portfolio.git`, `git push -u origin main`. Não publique dados privados nem fotos sem autorização. Envie a URL do repositório na DIO.

## Referências

- https://docs.expo.dev/
- https://reactnavigation.org/docs/getting-started/
- https://reactnative.dev/
- https://react-native-async-storage.github.io/async-storage/

Projeto educacional independente, sem vínculo oficial com IBM ou DIO além da participação no desafio. Marcas pertencem aos respectivos titulares.
