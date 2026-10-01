# Guia de Branches --- Projeto de Inovação (P.I.)

## 1. O que é uma branch?

**Branch** significa criar uma nova ramificação do código/projeto.

Uma analogia simples é pensar que criamos **perfis separados para cada
pessoa do grupo**. Cada integrante pode trabalhar na sua própria branch
sem alterar diretamente o trabalho dos outros.

No nosso projeto, vamos utilizar branches para organizar o
desenvolvimento e evitar conflitos entre as alterações feitas pelo
grupo.

------------------------------------------------------------------------

## 2. Estrutura de branches do projeto

Nosso repositório será organizado da seguinte forma:

``` text
main
└── dev
    ├── davi
    ├── gsouza
    ├── gweslley
    ├── dani
    ├── raquel
    └── lucas
```

### `main` --- Produção

É a branch principal do projeto.

``` text
main
```

Representa a versão considerada de **produção/estável**.

**Não devemos desenvolver diretamente na `main`.**

------------------------------------------------------------------------

### `dev` --- Desenvolvimento

É a branch utilizada para concentrar o desenvolvimento do projeto.

``` text
dev
```

Será a branch que **usaremos na maior parte do tempo como referência
para atualizar nossas branches individuais**.

As alterações desenvolvidas nas branches individuais serão
posteriormente integradas à `dev`.

------------------------------------------------------------------------

### Branch individual

Cada integrante possui sua própria branch:

``` text
davi
gsouza
gweslley
dani
raquel
lucas
```

Cada pessoa deve trabalhar **somente na sua própria branch**.

Exemplo:

``` text
davi → branch davi
gsouza → branch gsouza
dani → branch dani
```

------------------------------------------------------------------------

# 3. Regra principal

> **SEMPRE trabalhe na sua própria branch.**

Não faça alterações diretamente na:

``` text
main
```

ou na:

``` text
dev
```

As branches `main` e `dev` servem como branches compartilhadas do
projeto.

------------------------------------------------------------------------

# 4. Antes de começar a trabalhar

### IMPORTANTE

**Todo dia, antes de começar a trabalhar em algo novo, atualize sua
branch com as novidades da `dev`.**

Primeiro, entre na sua branch:

``` bash
git checkout nome-da-sua-branch
```

Depois:

``` bash
git pull origin dev
```

Por exemplo, para o Davi:

``` bash
git checkout davi
git pull origin dev
```

Isso traz para a sua branch as alterações que já foram adicionadas à
`dev`.

### Fluxo diário

``` text
Entrar na sua branch
        ↓
git pull origin dev
        ↓
Começar o desenvolvimento
        ↓
Fazer alterações
        ↓
Commit
```

------------------------------------------------------------------------

# 5. Como verificar em qual branch estou?

Utilize:

``` bash
git branch
```

O Git mostrará as branches disponíveis.

A branch atual será indicada com `*`.

Exemplo:

``` text
* davi
  dev
  main
  gsouza
  dani
  raquel
  lucas
```

Nesse exemplo, a pessoa está trabalhando na branch:

``` text
davi
```

------------------------------------------------------------------------

# 6. Como criar uma branch?

Para criar uma nova branch e entrar nela imediatamente:

``` bash
git checkout -b nome-da-branch
```

Exemplo:

``` bash
git checkout -b davi
```

O comando:

``` bash
git checkout -b
```

faz duas coisas:

1.  cria a branch;
2.  entra nela.

------------------------------------------------------------------------

# 7. Como trocar de branch?

Para entrar em uma branch que já existe:

``` bash
git checkout nome-da-branch
```

Exemplo:

``` bash
git checkout davi
```

ou:

``` bash
git checkout dev
```

**Atenção:** antes de trocar de branch, certifique-se de que suas
alterações atuais estão salvas em um commit ou devidamente organizadas.

------------------------------------------------------------------------

# 8. Como enviar minha branch para o GitHub?

Depois de desenvolver e fazer o commit:

``` bash
git add .
```

``` bash
git commit -m "tipo(escopo): descrição"
```

Depois, envie sua branch para o repositório remoto:

``` bash
git push origin nome-da-sua-branch
```

Exemplo:

``` bash
git push origin davi
```

------------------------------------------------------------------------

# 9. Fluxo completo de trabalho

O fluxo que seguiremos será:

``` text
                main
                  ↑
                  │
                 dev
              ↙  ↓  ↘
          davi  dani  lucas
           ↑
      desenvolvimento
```

Na prática:

### 1. Atualizar a branch

``` bash
git checkout davi
git pull origin dev
```

### 2. Desenvolver

Faça as alterações necessárias no projeto.

### 3. Verificar alterações

``` bash
git status
```

### 4. Adicionar alterações

``` bash
git add .
```

### 5. Criar o commit

``` bash
git commit -m "feat(login): adiciona validação de e-mail"
```

### 6. Enviar para o GitHub

``` bash
git push origin davi
```

### 7. Integrar na `dev`

Depois que o trabalho estiver pronto, a alteração deverá ser integrada à
branch `dev` seguindo o processo definido pelo grupo.

------------------------------------------------------------------------

# 10. Exemplo prático

Imagine que Davi precisa desenvolver a tela de login.

Primeiro:

``` bash
git checkout davi
```

Atualiza com a `dev`:

``` bash
git pull origin dev
```

Desenvolve a tela.

Depois verifica:

``` bash
git status
```

Adiciona:

``` bash
git add .
```

Faz o commit:

``` bash
git commit -m "feat(login): adiciona tela de login"
```

Envia:

``` bash
git push origin davi
```

A alteração fica na branch `davi` até ser integrada à `dev`.

------------------------------------------------------------------------

# 11. O que NÃO fazer

### Não trabalhar diretamente na `main`

``` text
main ❌
```

### Não trabalhar diretamente na `dev`

``` text
dev ❌
```

### Não trabalhar na branch de outro integrante

``` text
gsouza ❌
```

se você é o Davi.

### O correto

``` text
davi → trabalha na branch davi
gsouza → trabalha na branch gsouza
dani → trabalha na branch dani
raquel → trabalha na branch raquel
lucas → trabalha na branch lucas
gweslley → trabalha na branch gweslley
```

------------------------------------------------------------------------

# 12. Regra rápida para o dia a dia

Antes de começar:

``` bash
git checkout sua-branch
git pull origin dev
```

Depois de terminar:

``` bash
git status
git add .
git commit -m "tipo(escopo): descrição"
git push origin sua-branch
```

### Resumo

> **Cada integrante trabalha na sua própria branch.**
>
> **A `dev` é a referência para atualizar o trabalho.**
>
> **A `main` representa a versão de produção/estável.**
>
> **Antes de começar algo novo, sempre faça `git pull origin main`.**
