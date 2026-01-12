language: pt-BR
*** Settings ***
Documentation        Cenários da nova Home

Resource         ../src/utils/packpage.robot
Test Teardown    Finalizar sessão

*** Test Cases ***
CN001 - Paciente Deslogado - Header fixo
    [Tags]     regressao    novahome    smoke_site    
    Dado acesse a home do site deslogado
    Quando a home deslogada é carregada
    Então deve ser exibida a seção header fixo deslogado
    E deve ser possível acessar um link do menu
    E deve ser possível acessar um link do nosso propósito
    E deve ser possível acessar a página de login clicando na área do paciente
    E deve ser possível acessar a página de login clicando no botão entrar

CN002 - Paciente Deslogado - Header móvel
    [Tags]     regressao    novahome    smoke_site
    Dado acesse a home do site deslogado
    Quando a home deslogada é carregada
    Então deve ser exibida a seção header móvel deslogado
    E deve ser possível acessar um link do header móvel

CN003 - Paciente Deslogado - Hero
    [Tags]     regressao    novahome    smoke_site   
    Dado acesse a home do site deslogado
    Quando a home deslogada é carregada
    Então deve ser exibida a seção hero

# CN004 - Paciente Deslogado - Seção de Pesquisa
#     [Tags]     regressao    novahome     
#     Dado acesse a home do site deslogado
#     Quando a home deslogada é carregada
#     Então deve ser exibida a seção pesquisa
#     E deve ser exibida a seção quickfilters
#     E deve ser exibida a seção mais procurados
#     E deve ser possível clicar nos mais procurados
#     E deve ser possível realizar uma pesquisa

CN005 - Paciente Deslogado - Seção Cards de Agendamento
    [Tags]     regressao    novahome
    Dado acesse a home do site deslogado
    Quando a home deslogada é carregada
    Então deve ser exibida a seção cards de agendamento
    E deve ser redirecionado ao funil de agendamento

CN006 - Paciente Deslogado - Seção Banner Carrossel
    [Tags]     regressao    novahome    
    Dado acesse a home do site deslogado
    Quando a home deslogada é carregada
    Então deve ser exibida a seção banner carrossel

CN007 - Paciente Deslogado - Seção Banner Cartão Dr.consulta
    [Tags]     regressao    novahome
    Dado acesse a home do site deslogado
    Quando a home deslogada é carregada
    Então deve ser exibida a seção banner cartão dr.consulta
    E deve ser redirecionado ao funil de agendamento

CN008 - Paciente Deslogado - Seção Blog
    [Tags]     regressao    novahome    smoke_site   
    Dado acesse a home do site deslogado
    Quando a home deslogada é carregada
    Então deve ser exibida a seção blog

CN009 - Paciente Deslogado - Seção Institucional
    [Tags]     regressao    novahome    smoke_site
    Dado acesse a home do site deslogado
    Quando a home deslogada é carregada
    Então deve ser exibida a seção institucional

CN010 - Paciente Deslogado - Seção História dos Pacientes
    [Tags]     regressao    novahome    
    Dado acesse a home do site deslogado
    Quando a home deslogada é carregada
    Então deve ser exibida a seção histórias dos pacientes

CN011 - Paciente Deslogado - Seção SEO
    [Tags]     regressao    novahome
    Dado acesse a home do site deslogado
    Quando a home deslogada é carregada
    Então deve ser exibida a seção seo

CN012 - Paciente Deslogado - Seção Baixe o App
    [Tags]     regressao    novahome
    Dado acesse a home do site deslogado
    Quando a home deslogada é carregada
    Então deve ser exibida a seção baixe o app

CN013 - Paciente Deslogado - Footer Informações Gerais
    [Tags]     regressao    novahome
    Dado acesse a home do site deslogado
    Quando a home deslogada é carregada
    Então deve ser exibida a seção footer informações gerais
    E deve ser redirecionado ao clicar numa opcao

CN014 - Paciente Deslogado - Footer Informações Jurídicas
    [Tags]     regressao    novahome    
    Dado acesse a home do site deslogado
    Quando a home deslogada é carregada
    Então deve ser exibida a seção footer informações jurídicas

CN015 - Paciente Particular - Header fixo
    [Tags]     regressao    novahome     
    Dado acesse a home do site particular
    Quando a home logada é carregada
    Então deve ser exibida a seção header fixo logado
    E deve ser possível acessar um link do menu
    E deve ser possível acessar um link do nosso propósito
    E deve ser possível acessar a área do paciente
    E deve ser possível acessar o perfil

CN016 - Paciente Particular - Header móvel
    [Tags]     regressao    novahome 
    Dado acesse a home do site particular
    Quando a home logada é carregada
    Então deve ser exibida a seção header móvel logado
    E deve ser possível acessar um link do header móvel

CN017 - Paciente Particular - Hero
    [Tags]     regressao    novahome 
    Dado acesse a home do site particular
    Quando a home logada é carregada
    Então deve ser exibida a seção hero

# CN018 - Paciente Particular - Seção de Pesquisa
#     [Tags]     regressao    novahome
#     Dado acesse a home do site particular
#     Quando a home logada é carregada
#     Então deve ser exibida a seção pesquisa
#     E deve ser exibida a seção quickfilters
#     E deve ser exibida a seção mais procurados
#     E deve ser possível clicar nos mais procurados
#     E deve ser possível realizar uma pesquisa
#     E deve ser possível ver o registro de busca recente

CN019 - Paciente Particular - Seção Cards de Agendamento
    [Tags]     regressao    novahome    smoke_site
    Dado acesse a home do site particular
    Quando a home logada é carregada
    Então deve ser exibida a seção cards de agendamento
    E deve ser redirecionado ao funil de agendamento

CN020 - Paciente Particular - Seção Banner Carrossel
    [Tags]     regressao    novahome    smoke_site
    Dado acesse a home do site particular
    Quando a home logada é carregada
    Então deve ser exibida a seção banner carrossel

CN021 - Paciente Particular - Seção Banner Cartão Dr.consulta
    [Tags]     regressao    novahome    smoke_site
    Dado acesse a home do site particular
    Quando a home logada é carregada
    Então deve ser exibida a seção banner cartão dr.consulta
    E deve ser redirecionado a landing page do cartão
    
CN022 - Paciente Particular - Seção Blog
    [Tags]     regressao    novahome 
    Dado acesse a home do site particular
    Quando a home logada é carregada
    Então deve ser exibida a seção blog

CN023 - Paciente Particular - Seção Institucional
    [Tags]     regressao    novahome 
    Dado acesse a home do site particular
    Quando a home logada é carregada
    Então deve ser exibida a seção institucional

CN024 - Paciente Particular - Seção História dos Pacientes
    [Tags]     regressao    novahome    smoke_site
    Dado acesse a home do site particular
    Quando a home logada é carregada
    Então deve ser exibida a seção histórias dos pacientes

CN025 - Paciente Particular - Seção SEO
    [Tags]     regressao    novahome 
    Dado acesse a home do site particular
    Quando a home logada é carregada
    Então deve ser exibida a seção seo

CN026 - Paciente Particular - Seção Baixe o App
    [Tags]     regressao    novahome 
    Dado acesse a home do site particular
    Quando a home logada é carregada
    Então deve ser exibida a seção baixe o app

CN027 - Paciente Particular - Footer Informações Gerais
    [Tags]     regressao    novahome 
    Dado acesse a home do site particular
    Quando a home logada é carregada
    Então deve ser exibida a seção footer informações gerais
    E deve ser redirecionado ao clicar numa opcao

CN028 - Paciente Particular - Footer Informações Jurídicas
    [Tags]     regressao    novahome     
    Dado acesse a home do site particular
    Quando a home logada é carregada
    Então deve ser exibida a seção footer informações jurídicas

CN029 - Paciente Yalo - Header fixo
    [Tags]     regressao    novahome     
    Dado acesse a home do site yalo
    Quando a home logada é carregada
    Então deve ser exibida a seção header fixo logado
    E deve ser possível acessar um link do menu
    E deve ser possível acessar um link do nosso propósito
    E deve ser possível acessar a área do paciente
    E deve ser possível acessar o perfil

CN030 - Paciente Yalo - Header móvel
    [Tags]     regressao    novahome 
    Dado acesse a home do site yalo
    Quando a home logada é carregada
    Então deve ser exibida a seção header móvel logado
    E deve ser possível acessar um link do header móvel

CN031 - Paciente Yalo - Hero
    [Tags]     regressao    novahome 
    Dado acesse a home do site yalo
    Quando a home logada é carregada
    Então deve ser exibida a seção hero

# CN032 - Paciente Yalo - Seção de Pesquisa
#     [Tags]     regressao    novahome
#     Dado acesse a home do site yalo
#     Quando a home logada é carregada
#     Então deve ser exibida a seção pesquisa
#     E deve ser exibida a seção quickfilters
#     E deve ser exibida a seção mais procurados
#     E deve ser possível clicar nos mais procurados
#     E deve ser possível realizar uma pesquisa
#     E deve ser possível ver o registro de busca recente

CN033 - Paciente Yalo - Seção Cards de Agendamento
    [Tags]     regressao    novahome 
    Dado acesse a home do site yalo
    Quando a home logada é carregada
    Então deve ser exibida a seção cards de agendamento
    E deve ser exibido um aviso ao selecionar card telemed 2.0
    E deve ser redirecionado ao funil de agendamento

CN034 - Paciente Yalo - Seção Banner Carrossel
    [Tags]     regressao    novahome 
    Dado acesse a home do site yalo
    Quando a home logada é carregada
    Então deve ser exibida a seção banner carrossel

CN035 - Paciente Yalo - Seção Banner Cartão Dr.consulta
    [Tags]     regressao    novahome    smoke_site
    Dado acesse a home do site yalo
    Quando a home logada é carregada
    Então deve ser exibida a seção banner cartão dr.consulta yalo
    E deve ser exibido um aviso ao selecionar adicionar dependente
    E deve ser exibido um aviso ao selecionar gerenciar assinatura

CN036 - Paciente Yalo - Seção Blog
    [Tags]     regressao    novahome 
    Dado acesse a home do site yalo
    Quando a home logada é carregada
    Então deve ser exibida a seção blog

CN037 - Paciente Yalo - Seção Institucional
    [Tags]     regressao    novahome 
    Dado acesse a home do site yalo
    Quando a home logada é carregada
    Então deve ser exibida a seção institucional

CN038 - Paciente Yalo - Seção História dos Pacientes
    [Tags]     regressao    novahome 
    Dado acesse a home do site yalo
    Quando a home logada é carregada
    Então deve ser exibida a seção histórias dos pacientes

CN039 - Paciente Yalo - Seção SEO
    [Tags]     regressao    novahome    smoke_site
    Dado acesse a home do site yalo
    Quando a home logada é carregada
    Então deve ser exibida a seção seo

CN040 - Paciente Yalo - Seção Baixe o App
    [Tags]     regressao    novahome    smoke_site
    Dado acesse a home do site yalo
    Quando a home logada é carregada
    Então deve ser exibida a seção baixe o app

CN041 - Paciente Yalo - Footer Informações Gerais
    [Tags]     regressao    novahome    smoke_site
    Dado acesse a home do site yalo
    Quando a home logada é carregada
    Então deve ser exibida a seção footer informações gerais
    E deve ser redirecionado ao clicar numa opcao

CN042 - Paciente Yalo - Footer Informações Jurídicas
    [Tags]     regressao    novahome    smoke_site
    Dado acesse a home do site yalo
    Quando a home logada é carregada
    Então deve ser exibida a seção footer informações jurídicas