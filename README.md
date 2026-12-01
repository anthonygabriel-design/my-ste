# Léo Móveis — sistema web de venda de móveis planejados

Aplicação completa em Java 17 + Spring Boot 3, com páginas HTML/Thymeleaf, CSS, JavaScript, autenticação por perfil e persistência em banco de dados. O HTML não é um arquivo isolado: ele é servido pelo Spring Boot para que catálogo, login, carrinho, compras e painel administrativo conversem com o backend.

## Executar localmente (Windows / Linux)

Pré-requisitos: JDK 17 ou superior e Maven 3.8 ou superior.

```bash
mvn spring-boot:run
```

Abra http://localhost:8080. Na primeira execução, são criados dados demonstrativos.

| Perfil | Login | Senha local inicial |
|---|---|---|
| Administrador | `admin` | `admin123` |
| Funcionário | `vendedor` | `vendedor123` |
| Cliente | `cliente@teste.com` | `cliente123` |

Troque as senhas de demonstração antes de usar dados reais.

## Publicar na internet (Render + PostgreSQL)

O projeto inclui `Dockerfile` e `render.yaml` para criar o serviço web, banco PostgreSQL e disco persistente.

1. Crie uma conta no GitHub e envie **a pasta inteira `leo-moveis`** para um repositório. Não envie `data/`, `uploads/`, `backups/` nem senhas reais.
2. No Render, escolha **New → Blueprint** e conecte o repositório.
3. O Render lerá `render.yaml` e apresentará os recursos do serviço e banco. Confira os custos/plano antes de confirmar: o arquivo usa instância web Starter, banco PostgreSQL Basic e disco persistente.
4. Confirme a implantação e aguarde o primeiro deploy. O endereço público será exibido no painel do Render.
5. Na primeira inicialização, o sistema cria os dados de demonstração. As senhas iniciais de `admin` e `vendedor` são geradas como variáveis secretas pelo Render; veja os valores no painel de Environment do serviço. O cliente de demonstração permanece `cliente@teste.com` / `cliente123`; redefina/remova essa conta antes de abrir a loja ao público.
6. Entre como administrador, altere as senhas, revise os produtos, preços, estoque e informações de contato.

**Importante sobre publicação real:** não cadastre dados pessoais reais antes de configurar política de privacidade, HTTPS/domínio, backups testados e credenciais definitivas. O sistema registra pedidos e forma de pagamento escolhida, mas não processa pagamentos online por cartão/Pix; a integração com gateway ainda precisa ser contratada/configurada.

### Variáveis de ambiente

Em produção, `application-prod.properties` usa `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER` e `DB_PASSWORD` para PostgreSQL. Fotos e backups são gravados em `/var/data`, que deve ser um disco persistente. As senhas iniciais são `ADMIN_INITIAL_PASSWORD` e `SELLER_INITIAL_PASSWORD`.

## Funcionalidades incluídas

### Loja
- Página inicial e catálogo com busca, filtros, ordenação e categorias.
- Página de detalhes de cada móvel.
- Carrinho de compras e checkout.
- Cadastro e login de clientes.
- Minha conta e histórico de pedidos.

### Painel administrativo
- Dashboard com resumo de vendas e estoque.
- Cadastro e edição de móveis e categorias.
- Cadastro e consulta de clientes.
- Usuários e perfis de acesso.
- Registro de vendas com vários itens e desconto.
- Controle de entrada, saída e ajuste de estoque.
- Relatórios e exportações PDF, Excel e CSV.
- Backup do banco.

## Regras de negócio principais

- CPF de cliente e código de móvel devem ser únicos.
- Uma venda contém cliente, vendedor/canal e um ou mais itens.
- O estoque é validado antes de confirmar a venda e baixado automaticamente.
- O total considera os itens e o desconto aplicado.
- O cancelamento administrativo devolve os itens ao estoque.
- Áreas administrativas são protegidas por perfil.

## Estrutura importante

- `src/main/resources/templates/`: páginas HTML Thymeleaf.
- `src/main/resources/static/css/style.css`: estilos.
- `src/main/resources/static/js/app.js`: interações do navegador.
- `src/main/java/`: regras, entidades, serviços, repositórios e controladores Java.
- `application.properties`: configuração local com H2.
- `application-prod.properties`: configuração de produção com PostgreSQL.

## Verificação

Para gerar o JAR localmente: `mvn clean package`. Para executar: `java -jar target/leo-moveis-1.0.0.jar`. A compilação precisa ser feita em um ambiente com Maven e acesso às dependências.
