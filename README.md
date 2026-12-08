# StudyFlow (site estático, sem custos)
Organize seus estudos. Evolua no seu ritmo.

Sem etapa de build: `index.html` é o app inteiro. Não usa IA nem nenhum serviço pago.

## Testar no seu computador
`python3 -m http.server 8000` na pasta e abra http://localhost:8000. Sem configurar nada, os dados ficam só no navegador (modo local).

## Publicar de graça (Vercel)
1. Envie esta pasta para um repositório no GitHub.
2. Em vercel.com, importe o repositório (framework "Other", sem comando de build). O `vercel.json` já define cabeçalhos de segurança.

## Login real e sincronização entre aparelhos (opcional, Supabase gratuito)
1. Crie um projeto em supabase.com e rode `supabase.sql` no SQL Editor (cria a tabela `user_docs` com RLS: cada usuário só acessa os próprios dados).
2. Em Authentication > URL Configuration, coloque a URL do seu app em Site URL e em Redirect URLs.
3. Preencha `config.js` com a Project URL e a chave **anon** (Project Settings > API). Nunca use a `service_role`.
4. Publique de novo. Cadastro, login, recuperação de senha e sincronização passam a usar o Supabase. Quem já usava o modo local tem os dados enviados à nuvem no primeiro login.
Observação: projetos gratuitos do Supabase podem ser pausados por inatividade; confira as regras atuais do plano.

## Instalar como app (PWA)
No celular ou no Chrome/Edge do computador: menu do navegador > "Instalar app" / "Adicionar à tela inicial".

## Segurança
RLS por usuário; chave anon pública por design; senha com no mínimo 8 caracteres; cache local do usuário apagado ao sair; CSP e cabeçalhos no `vercel.json`. Limites conhecidos: a CSP precisa de `unsafe-inline` por causa dos botões do app; no modo local, quem tem acesso ao navegador vê os dados salvos nele.

## Estado dos testes
Testado por script (lógica, telas sem erro, fluxos de flashcards, Pomodoro, conquistas, contagem regressiva e sincronização com Supabase simulado). Não testado: contra um projeto Supabase real, em celulares reais e a instalação do PWA.
