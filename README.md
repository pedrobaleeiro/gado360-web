# Gado360

Protótipo responsivo para gestão de rebanho, feito com React, TypeScript e Vite. A interface usa identidade visual própria e dados demonstrativos fictícios; as fotografias serviram como referência dos fluxos e dos campos observáveis.

## Executar localmente

Requer Node.js 20 ou superior.

```sh
npm install
npm run dev
```

Para gerar a versão estática:

```sh
npm run build
npm run preview
```

## O que funciona nesta etapa

- Navegação responsiva por visão geral, manejo, reprodução, sanidade, nutrição, estoque, cadastros, financeiro e relatórios.
- Cadastro, edição, busca, seleção e exclusão de animais; os dados ficam em `localStorage` neste navegador.
- Cadastro e pesquisa de lotes.
- Agenda de manejo em lista e calendário mensal.
- Registro de pesagem que atualiza o peso demonstrativo do animal; valida o brinco informado.
- Exportação CSV da lista filtrada de animais.
- Manifesto instalável e cache da interface para reabrir a aplicação quando a rede cair.
- Atalhos, notificações, estados vazios, diálogos e confirmações com feedback.

## Requisitos observados nas fotografias

- Painel de indicadores do rebanho, distribuição por categoria e avisos de manejo.
- Lista pesquisável de animais com identificações, lote, categoria, raça, peso e ações.
- Lotes/compras, identificação individual, localidade e cadastro de categoria/raça.
- Calendário de manejo, operações de curral e protocolo reprodutivo por fases.

O briefing amplia essas observações com multiempresa, autenticação, permissões, reprodução detalhada, sanidade, estoque, nutrição, financeiro, relatórios, importação e operação offline. Esses fluxos estão organizados como módulos de navegação, mas ainda não têm backend ou regras completas nesta primeira versão.

## Supabase

`.env.example` mostra os nomes das variáveis públicas necessárias. Não há projeto Supabase conectado neste ambiente e nenhum segredo foi fornecido. `supabase/schema.sql` é um rascunho inicial de tabelas e políticas RLS para organizações, fazendas, lotes, animais, pesagens e atividades; ainda precisa ser revisado, complementado e aplicado em uma instância Supabase. O projeto não contém autenticação real, sincronização entre usuários, armazenamento de arquivos, cobrança, importação de planilhas nem fila offline.

Os registros do protótipo são locais ao navegador e podem ser removidos limpando os dados do site. O cache PWA guarda apenas a interface; não há ainda fila IndexedDB ou sincronização de lançamentos offline. Não use dados reais de produção nesta etapa.
