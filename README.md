# Sabor Encantado — Loja de Salgados, Doces & Kits Festa

Site de pedidos da **Sabor Encantado** (fábrica de salgados, doces e kits
festa, Recife/PE). O cliente monta o pedido no site — cardápio, carrinho,
taxa de entrega e forma de pagamento — e no final o pedido é enviado para
o WhatsApp da loja como uma mensagem pronta.

> ⚠️ **O pedido não é salvo no banco de dados.** O carrinho existe só no
> navegador do cliente; se a página for recarregada, ele esvazia. O pedido
> só passa a existir quando chega no WhatsApp da loja.

## Como rodar no seu computador (XAMPP)

1. Copie esta pasta para dentro do `htdocs` do XAMPP
   (ex.: `C:\xampp\htdocs\sabor_encantado`).
2. Ligue o **Apache** e o **MySQL** no painel do XAMPP.
3. Abra o phpMyAdmin (http://localhost/phpmyadmin), vá na aba
   **Importar**, escolha o arquivo `banco.sql` desta pasta e clique em
   **Executar**. Isso cria o banco `sabor_encantado_db` e a tabela
   `produtos` com 3 produtos de exemplo.
4. Abra http://localhost/sabor_encantado no navegador.

## Estrutura de pastas

| Pasta / arquivo | Para que serve |
|---|---|
| `index.php` | A página da loja. Junta tudo e mostra o HTML. |
| `config/config.php` | **Dados da loja e do banco** (nome, WhatsApp, endereço). É aqui que você muda essas informações. |
| `src/conexao.php` | Ligação com o MySQL (PDO) e a busca dos produtos. |
| `src/funcoes.php` | Funções auxiliares: `esc()`, `jsTexto()` e `brl()`. |
| `assets/css/style.css` | Toda a aparência da página. |
| `assets/js/script.js` | Carrinho, total, comprovante e envio para o WhatsApp. |
| `assets/img/` | Imagens: `capa.jpg` (fundo do banner) e `logo.jpg`. |
| `banco.sql` | Criação do banco e da tabela `produtos` (+ exemplos). |
| `.gitignore` | Lista do que o Git não deve enviar ao GitHub. |

## Como mudar os dados da loja

Edite só o arquivo `config/config.php`:

- **WhatsApp:** troque o número em `whatsapp` (só números, com 55 + DDD)
  e a versão bonita em `whatsapp_formatado`.
- **Endereço e horário:** troque `endereco` e `horario`.
- **Instagram / Facebook:** troque os nomes e os links.

## Como cadastrar produtos

No phpMyAdmin, abra o banco `sabor_encantado_db`, a tabela `produtos`
e use a aba **Inserir**:

- `nome` — ex.: "Coxinha de frango (cento)"
- `categoria` — ex.: "Salgados", "Doces", "Kits Festa"
- `preco` — ex.: 45.00
- `descricao` — texto curto que aparece no cartão do produto
- `tem_opcao` — `1` se o produto tem escolha (frito ou congelado),
  `0` se não tem

## O que foi melhorado nesta versão

- **Organização:** antes tudo estava num arquivo só (`index.php` com
  CSS e JavaScript misturados). Agora cada parte tem seu lugar
  (veja a tabela acima) — fica muito mais fácil achar e mudar as coisas.
- **Segurança:** a ligação com o banco agora usa **PDO com consultas
  preparadas** (proteção contra SQL injection); todo texto que vem do
  banco passa por `esc()` antes de aparecer na tela (proteção contra
  XSS); o nome do produto vai para o JavaScript com `jsTexto()`
  (antes usava `addslashes()`, que não protegia direito); e se o banco
  falhar, o visitante vê uma mensagem amigável — o erro técnico vai
  só para o registro do servidor, sem expor detalhes.
- **Senha fora do código:** a senha do banco não está mais escrita no
  código. Ela é lida de uma variável de ambiente (`DB_PASS`) e só usa
  o padrão do XAMPP local (root sem senha) quando não há variável.
- **Banco documentado:** o arquivo `banco.sql` cria a tabela
  `produtos` com as colunas exatas que o site usa.
- **Imagens com o nome certo:** os arquivos se chamavam `.png`, mas o
  conteúdo é JPEG de verdade. Agora se chamam `.jpg`.
- **Link do Instagram limpo:** o link tinha códigos de rastreamento
  no final; o destino é o mesmo, só mais limpo.

## O que ainda falta fazer

- [ ] Trocar o endereço de exemplo (`Rua Exemplo, 123`) pelo endereço
      real da loja em `config/config.php`.
- [ ] Conferir se o Instagram `@saborencantado.oficial` e o Facebook
      `deliciasefestasx` são os perfis certos da loja.
- [ ] A imagem `logo.jpg` existe na pasta, mas ainda não aparece na
      página (só a `capa.jpg` é usada, como fundo do banner). Se quiser,
      dá para colocar a logo no banner, como no projeto SoBellas.
- [ ] O site precisa de internet para carregar o Bootstrap (visual) —
      sem internet a página perde a formatação. Para o plano futuro de
      um sistema sem internet, será preciso baixar esses arquivos e
      guardar dentro do projeto.
- [ ] O número do pedido (`#1024` etc.) é sorteado na hora e pode se
      repetir. Quando os pedidos passarem a ser salvos no banco, o
      número deve vir do banco (um por pedido, sem repetir).
