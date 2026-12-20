# 🍲 Recipiet

**Suas receitas, sem bagunça — no navegador e no KOReader.**

App de receitas em HTML (um arquivo só, sem servidor) com plugin próprio para o KOReader.

![Logo do Recipiet](assets/logo.svg)

## O app

Abra o `index.html` no navegador (ou publique no GitHub Pages) e pronto:

- Criar, editar, apagar e buscar receitas
- Ingredientes, tempo, rendimento e modo de preparo
- Tudo salvo no próprio navegador (`localStorage`) — nada sai do seu aparelho
- **Exportar p/ KOReader**: baixa um `recipes.json`
- **Importar JSON**: traz receitas de volta

## O plugin do KOReader

1. Copie a pasta `koreader/recipiet.koplugin` para `koreader/plugins/` no seu e-reader.
2. No app, clique em **Exportar p/ KOReader** e coloque o `recipes.json` baixado dentro de `recipiet.koplugin/`, substituindo o de exemplo.
3. Reinicie o KOReader e abra **Ferramentas → Recipiet**. Toque numa receita para ler ingredientes e preparo em tela cheia, do jeitinho e-ink.

## Branding

- Nome: **Recipiet** (recipe + piet, porque receita boa merece nome fofo)
- Logo: tigela laranja fumegante em `assets/logo.svg`
- Cores: tomate `#e4572e`, erva `#3a7d44`, creme `#fff8ec`, tinta `#293241`
- Tom: simples, acolhedor, sem bagunça

## Estrutura

```
index.html                              app web completo
assets/logo.svg                         logo
koreader/recipiet.koplugin/main.lua     plugin do KOReader
koreader/recipiet.koplugin/_meta.lua    metadados do plugin
koreader/recipiet.koplugin/recipes.json  receitas de exemplo / exportadas
```
