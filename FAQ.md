# ❓ Perguntas Frequentes (FAQ)

## Geral

### O que é este sistema?
É uma plataforma completa para envio em massa de mensagens pelo WhatsApp usando a Evolution API. Permite gerenciar múltiplos usuários, organizar contatos em categorias e fazer disparos personalizados.

### É gratuito?
Sim, o código é open source sob licença MIT. Você pode usar, modificar e até vender.

### Preciso pagar pela Evolution API?
A Evolution API tem versões gratuitas e pagas. Consulte a documentação oficial da Evolution API.

### Posso usar para fins comerciais?
Sim! O sistema foi projetado para ser um SaaS multi-usuário.

## Instalação

### Quais são os requisitos mínimos?
- Node.js 16+
- MySQL 5.7+
- 2GB RAM
- Evolution API configurada

### Funciona no Windows?
Sim! Funciona em Windows, Linux e Mac.

### Posso usar outro banco de dados?
O sistema foi desenvolvido para MySQL, mas pode ser adaptado para PostgreSQL ou MariaDB com pequenas modificações.

### Como atualizar o sistema?
```bash
git pull origin main
npm install
cd client && npm install
```

## Configuração

### Como alterar a senha do admin?
Opção 1 - Pelo sistema:
1. Faça login como admin
2. Vá em Usuários
3. Edite o usuário admin

Opção 2 - Por script:
```bash
npm run create-admin
```

### Como gerar hash de senha?
```bash
npm run generate-password minhasenha
```

### Onde configuro a Evolution API?
No arquivo `.env`:
```env
EVOLUTION_API_URL=https://sua-api.com
EVOLUTION_API_KEY=sua-chave
```

### Como criar múltiplas instâncias?
Cada usuário pode usar uma instância diferente. O nome da instância é solicitado na hora do disparo.

## Uso

### Como importar contatos?
1. Baixe o template CSV
2. Preencha com nome e telefone
3. Importe pela interface

### O CSV precisa ter cabeçalho?
Sim! Use `nome,telefone` na primeira linha.

### Posso importar sem nome?
Sim! O nome é opcional, apenas o telefone é obrigatório.

### Como funciona o macro {nome}?
Durante o disparo, `{nome}` é substituído pelo nome do contato. Se o contato não tiver nome, o macro é removido.

### Qual o formato do telefone?
Apenas números, com DDD e DDI:
- Brasil: 5511999999999
- Outros países: código do país + DDD + número

### Posso enviar imagens?
Na versão atual, apenas texto. Imagens estão no roadmap.

### Qual o intervalo entre mensagens?
Aleatório entre 2 e 10 segundos para parecer mais natural.

### Posso pausar um disparo?
Não na versão atual. Uma vez iniciado, o disparo continua até o fim.

### Como saber se a mensagem foi entregue?
O sistema mostra se foi enviada com sucesso ou falhou. Para confirmação de leitura, verifique na Evolution API.

## Categorias

### Quantas categorias posso criar?
Ilimitadas!

### Um contato pode ter múltiplas categorias?
Sim! Você pode atribuir quantas categorias quiser.

### Posso disparar para múltiplas categorias?
Sim! Selecione uma categoria ou contatos específicos de várias categorias.

## Usuários

### Quantos usuários posso criar?
Ilimitados! Perfeito para SaaS.

### Cada usuário vê os contatos dos outros?
Não! Cada usuário tem seus próprios contatos isolados.

### Qual a diferença entre admin e usuário comum?
- **Admin**: Pode criar/deletar usuários
- **Usuário**: Apenas gerencia seus próprios contatos

### Como promover um usuário a admin?
Diretamente no banco de dados:
```sql
UPDATE users SET is_admin = TRUE WHERE username = 'usuario';
```

## Problemas Comuns

### "Token inválido" ao fazer login
1. Verifique se o JWT_SECRET está configurado no `.env`
2. Limpe o localStorage do navegador (F12 > Application > Local Storage)
3. Tente fazer login novamente

### Mensagens não estão sendo enviadas
1. Verifique se a Evolution API está rodando
2. Confirme a URL e API Key no `.env`
3. Verifique se o WhatsApp está conectado na instância
4. Confira o nome da instância (case-sensitive)

### Erro ao importar CSV
1. Certifique-se que o arquivo está em UTF-8
2. Verifique se tem cabeçalho (nome,telefone)
3. Remova linhas vazias
4. Use vírgula como separador

### Contatos duplicados
O sistema ignora automaticamente contatos com o mesmo telefone do mesmo usuário.

### Página em branco após login
1. Abra o console (F12)
2. Verifique se há erros
3. Limpe o cache do navegador
4. Verifique se o backend está rodando

### "Cannot connect to MySQL"
1. Verifique se o MySQL está rodando
2. Confirme usuário e senha no `.env`
3. Teste a conexão:
```bash
mysql -u root -p
```

## Performance

### Quantos contatos posso ter?
Milhares! O sistema foi otimizado para grandes volumes.

### Quantas mensagens posso enviar por vez?
Não há limite técnico, mas recomendamos lotes de até 1000 para evitar bloqueios do WhatsApp.

### O sistema é lento com muitos contatos
1. Adicione índices no banco de dados
2. Aumente o pool de conexões MySQL
3. Use paginação na listagem

### Como fazer backup?
```bash
mysqldump -u root -p whatsapp_bulk_sender > backup.sql
```

Para restaurar:
```bash
mysql -u root -p whatsapp_bulk_sender < backup.sql
```

## Segurança

### As senhas são seguras?
Sim! Usamos bcrypt com salt de 10 rounds.

### Como proteger a API?
1. Use HTTPS em produção
2. Configure CORS adequadamente
3. Use senhas fortes
4. Mantenha o JWT_SECRET secreto

### Posso usar em produção?
Sim, mas recomendamos:
1. Usar HTTPS (SSL/TLS)
2. Firewall configurado
3. Backups regulares
4. Monitoramento de logs

### Como limitar taxa de requisições?
Adicione rate limiting com express-rate-limit:
```bash
npm install express-rate-limit
```

## Desenvolvimento

### Como contribuir?
1. Fork o projeto
2. Crie uma branch
3. Faça suas alterações
4. Envie um Pull Request

### Onde reportar bugs?
Abra uma issue no GitHub com:
- Descrição do problema
- Passos para reproduzir
- Logs de erro
- Versão do Node.js e MySQL

### Como adicionar novos recursos?
Consulte o código existente e siga os padrões:
- Backend: Express + MySQL
- Frontend: React + TailwindCSS
- Commits em português

### Posso vender este sistema?
Sim! A licença MIT permite uso comercial.

## Evolution API

### Onde consigo a Evolution API?
- Site oficial: https://evolution-api.com
- GitHub: https://github.com/EvolutionAPI/evolution-api
- Documentação: https://doc.evolution-api.com

### Como instalar a Evolution API?
Consulte a documentação oficial. Geralmente:
```bash
git clone https://github.com/EvolutionAPI/evolution-api
cd evolution-api
npm install
npm start
```

### Preciso de uma instância por usuário?
Não necessariamente. Você pode usar uma instância compartilhada ou permitir que cada usuário configure a sua.

### Como conectar o WhatsApp?
1. Crie uma instância na Evolution API
2. Escaneie o QR Code com seu WhatsApp
3. Use o nome da instância no sistema

## Monetização

### Como cobrar dos usuários?
Integre um gateway de pagamento:
- Stripe
- PayPal
- Mercado Pago
- PagSeguro

### Posso criar planos diferentes?
Sim! Adicione campos na tabela users:
- plan_type (free, basic, premium)
- max_contacts
- max_messages_per_day

### Como limitar recursos por plano?
Implemente verificações no backend antes de permitir ações.

## Suporte

### Onde obter ajuda?
1. Leia este FAQ
2. Consulte o README.md
3. Verifique as issues no GitHub
4. Entre em contato com a comunidade

### O sistema tem suporte oficial?
Este é um projeto open source. Suporte é fornecido pela comunidade.

### Posso contratar desenvolvimento customizado?
Sim! Entre em contato para orçamento.

## Dicas

### Melhores práticas para disparos
1. Não envie spam
2. Use intervalos aleatórios
3. Personalize as mensagens
4. Respeite horários comerciais
5. Tenha opt-in dos contatos

### Como evitar bloqueio do WhatsApp
1. Não envie para números não salvos
2. Evite mensagens idênticas
3. Use intervalos maiores
4. Limite quantidade diária
5. Varie o conteúdo

### Otimizando a experiência
1. Organize bem suas categorias
2. Use nomes descritivos
3. Faça backups regulares
4. Teste com poucos contatos primeiro
5. Monitore as estatísticas

---

**Não encontrou sua resposta?** Abra uma issue no GitHub!
