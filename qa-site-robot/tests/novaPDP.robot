language: pt-BR
*** Settings ***
Documentation        Cenários da nova Página de Produtos - PDP

Resource         ../src/utils/packpage.robot
Test Teardown    Finalizar sessão

*** Test Cases ***
CN001 - Paciente Deslogado - PDP Play/Show - Consulta Presencial - Validar seções da página
    [Tags]    nova-pdp      regressao    smoke_site
    Dado acesse a home do site deslogado
    E a home deslogada é carregada
    Quando acessa a PDP de Consulta Presencial
    Então deve ser exibida a seção header fixo deslogado
    E deve ser exibida a seção dados do produto
    E deve ser exibida a seção funil de agendamento
    E deve ser exibida a seção âncora
    E deve ser exibida a seção descrição e preparo
    E deve ser exibida a seção outras consultas
    E deve ser exibida a seção pagamento
    E deve ser exibida a seção link texto breadcrumb
    E deve ser exibida a seção seo
    E deve ser exibida a seção footer informações gerais
    E deve ser exibida a seção footer informações jurídicas

CN002 - Paciente Deslogado - PDP Play/Show - Consulta Online - Validar seções da página
    [Tags]    nova-pdp      regressao    smoke_site
    Dado acesse a home do site deslogado
    E a home deslogada é carregada
    Quando acessa a PDP de Consulta Online
    Então deve ser exibida a seção header fixo deslogado
    E deve ser exibida a seção dados do produto
    E deve ser exibida a seção funil de agendamento
    E deve ser exibida a seção âncora
    E deve ser exibida a seção descrição e preparo
    E deve ser exibida a seção outras consultas
    E deve ser exibida a seção pagamento
    E deve ser exibida a seção link texto breadcrumb
    E deve ser exibida a seção seo
    E deve ser exibida a seção footer informações gerais
    E deve ser exibida a seção footer informações jurídicas

CN003 - Paciente Deslogado - PDP Play/Show - Exame Agendável - Validar seções da página
    [Tags]    nova-pdp      regressao
    Dado acesse a home do site deslogado
    E a home deslogada é carregada
    Quando acessa a PDP de Exame Agendável
    Então deve ser exibida a seção header fixo deslogado
    E deve ser exibida a seção dados do produto
    E deve ser exibida a seção funil de agendamento
    E deve ser exibida a seção âncora
    E deve ser exibida a seção descrição e preparo
    E deve ser exibida a seção outros exames
    E deve ser exibida a seção pagamento
    E deve ser exibida a seção link texto breadcrumb
    E deve ser exibida a seção seo
    E deve ser exibida a seção footer informações gerais
    E deve ser exibida a seção footer informações jurídicas

CN004 - Paciente Deslogado - PDP Play/Show - Exame Não Agendável - Validar seções da página
    [Tags]    nova-pdp      regressao    
    Dado acesse a home do site deslogado
    E a home deslogada é carregada
    Quando acessa a PDP de Exame não Agendável
    Então deve ser exibida a seção header fixo deslogado
    E deve ser exibida a seção dados do produto
    E deve ser exibida a seção funil de agendamento
    E deve ser exibida a seção âncora
    E deve ser exibida a seção descrição e preparo
    E deve ser exibida a seção outros exames
    E deve ser exibida a seção pagamento
    E deve ser exibida a seção link texto breadcrumb
    E deve ser exibida a seção seo
    E deve ser exibida a seção footer informações gerais
    E deve ser exibida a seção footer informações jurídicas
CN005 - Paciente Deslogado - PDP Play/Show - Check-up - Validar seções da página
    [Tags]    nova-pdp      regressao
    Dado acesse a home do site deslogado
    E a home deslogada é carregada
    Quando acessa a PDP de Check-up
    Então deve ser exibida a seção header fixo deslogado
    E deve ser exibida a seção dados do produto
    E deve ser exibida a seção funil de agendamento
    E deve ser exibida a seção âncora
    E deve ser exibida a seção descrição e preparo
    E deve ser exibida a seção outros check-ups
    E deve ser exibida a seção pagamento
    E deve ser exibida a seção link texto breadcrumb
    E deve ser exibida a seção seo
    E deve ser exibida a seção footer informações gerais
    E deve ser exibida a seção footer informações jurídicas

CN006 - Paciente Deslogado - PDP Play/Show - Cirurgia - Validar seções da página
    [Tags]    nova-pdp      regressao
    Dado acesse a home do site deslogado
    E a home deslogada é carregada
    Quando acessa a PDP de Cirurgia
    Então deve ser exibida a seção header fixo deslogado
    E deve ser exibida a seção dados do produto
    E deve ser exibida a seção funil de agendamento
    E deve ser exibida a seção âncora
    E deve ser exibida a seção descrição e preparo
    E deve ser exibida a seção outras cirurgias
    E deve ser exibida a seção pagamento
    E deve ser exibida a seção link texto breadcrumb
    E deve ser exibida a seção seo
    E deve ser exibida a seção footer informações gerais
    E deve ser exibida a seção footer informações jurídicas

CN007 - Paciente Deslogado - PDP Play/Show - Odontologia - Validar seções da página
    [Tags]    nova-pdp      regressao
    Dado acesse a home do site deslogado
    E a home deslogada é carregada
    Quando acessa a PDP de Odontologia
    Então deve ser exibida a seção header fixo deslogado
    E deve ser exibida a seção dados do produto
    E deve ser exibida a seção funil de agendamento
    E deve ser exibida a seção âncora
    E deve ser exibida a seção descrição e preparo
    E deve ser exibida a seção outros procedimentos
    E deve ser exibida a seção pagamento
    E deve ser exibida a seção link texto breadcrumb
    E deve ser exibida a seção seo
    E deve ser exibida a seção footer informações gerais
    E deve ser exibida a seção footer informações jurídicas

CN008 - Paciente Deslogado - PDP Win - Validar seções da página
    [Tags]    nova-pdp      regressao
    Dado acesse a home do site deslogado
    E a home deslogada é carregada
    Quando acessa a PDP de Produto Win
    Então deve ser exibida a seção header fixo deslogado
    E deve ser exibida a seção dados do produto
    E deve ser exibida a seção funil de agendamento
    E deve ser exibida a seção âncora
    E deve ser exibida a seção descrição e preparo
    E deve ser exibida a seção outras consultas
    E deve ser exibida a seção bloco de mídia
    E deve ser exibida a seção pagamento
    E deve ser exibida a seção blog
    E deve ser exibida a seção link texto breadcrumb
    E deve ser exibida a seção footer informações gerais
    E deve ser exibida a seção footer informações jurídicas

CN009 - Paciente Particular - PDP Play/Show - Consulta Presencial - Validar seções da página
    [Tags]    nova-pdp      regressao
    Dado acesse a home do site particular
    Quando acessa a PDP de Consulta Presencial
    Então deve ser exibida a seção header fixo deslogado
    E deve ser exibida a seção dados do produto
    E deve ser exibida a seção funil de agendamento
    E deve ser exibida a seção âncora
    E deve ser exibida a seção descrição e preparo
    E deve ser exibida a seção outras consultas
    E deve ser exibida a seção pagamento
    E deve ser exibida a seção link texto breadcrumb
    E deve ser exibida a seção seo
    E deve ser exibida a seção footer informações gerais
    E deve ser exibida a seção footer informações jurídicas

CN010 - Paciente Particular - PDP Play/Show - Consulta Online - Validar seções da página
    [Tags]    nova-pdp      regressao
    Dado acesse a home do site particular
    Quando acessa a PDP de Consulta Online
    Então deve ser exibida a seção header fixo deslogado
    E deve ser exibida a seção dados do produto
    E deve ser exibida a seção funil de agendamento
    E deve ser exibida a seção âncora
    E deve ser exibida a seção descrição e preparo
    E deve ser exibida a seção outras consultas
    E deve ser exibida a seção pagamento
    E deve ser exibida a seção link texto breadcrumb
    E deve ser exibida a seção seo
    E deve ser exibida a seção footer informações gerais
    E deve ser exibida a seção footer informações jurídicas

CN011 - Paciente Particular - PDP Play/Show - Exame Agendável - Validar seções da página
    [Tags]    nova-pdp      regressao    smoke_site
    Dado acesse a home do site particular
    Quando acessa a PDP de Exame Agendável
    Então deve ser exibida a seção header fixo deslogado
    E deve ser exibida a seção dados do produto
    E deve ser exibida a seção funil de agendamento
    E deve ser exibida a seção âncora
    E deve ser exibida a seção descrição e preparo
    E deve ser exibida a seção outros exames
    E deve ser exibida a seção pagamento
    E deve ser exibida a seção link texto breadcrumb
    E deve ser exibida a seção seo
    E deve ser exibida a seção footer informações gerais
    E deve ser exibida a seção footer informações jurídicas

CN012 - Paciente Particular - PDP Play/Show - Exame Não Agendável - Validar seções da página
    [Tags]    nova-pdp      regressao    smoke_site 
    Dado acesse a home do site particular
    Quando acessa a PDP de Exame não Agendável
    Então deve ser exibida a seção header fixo deslogado
    E deve ser exibida a seção dados do produto
    E deve ser exibida a seção funil de agendamento
    E deve ser exibida a seção âncora
    E deve ser exibida a seção descrição e preparo
    E deve ser exibida a seção outros exames
    E deve ser exibida a seção pagamento
    E deve ser exibida a seção link texto breadcrumb
    E deve ser exibida a seção seo
    E deve ser exibida a seção footer informações gerais
    E deve ser exibida a seção footer informações jurídicas

CN013 - Paciente Particular - PDP Play/Show - Check-up - Validar seções da página
    [Tags]    nova-pdp      regressao
    Dado acesse a home do site particular
    Quando acessa a PDP de Check-up
    Então deve ser exibida a seção header fixo deslogado
    E deve ser exibida a seção dados do produto
    E deve ser exibida a seção funil de agendamento
    E deve ser exibida a seção âncora
    E deve ser exibida a seção descrição e preparo
    E deve ser exibida a seção outros check-ups
    E deve ser exibida a seção pagamento
    E deve ser exibida a seção link texto breadcrumb
    E deve ser exibida a seção seo
    E deve ser exibida a seção footer informações gerais
    E deve ser exibida a seção footer informações jurídicas

CN014 - Paciente Particular - PDP Play/Show - Cirurgia - Validar seções da página
    [Tags]    nova-pdp      regressao
    Dado acesse a home do site particular
    Quando acessa a PDP de Cirurgia
    Então deve ser exibida a seção header fixo deslogado
    E deve ser exibida a seção dados do produto
    E deve ser exibida a seção funil de agendamento
    E deve ser exibida a seção âncora
    E deve ser exibida a seção descrição e preparo
    E deve ser exibida a seção outras cirurgias
    E deve ser exibida a seção pagamento
    E deve ser exibida a seção link texto breadcrumb
    E deve ser exibida a seção seo
    E deve ser exibida a seção footer informações gerais
    E deve ser exibida a seção footer informações jurídicas

CN015 - Paciente Particular - PDP Play/Show - Odontologia - Validar seções da página
    [Tags]    nova-pdp      regressao
    Dado acesse a home do site particular
    Quando acessa a PDP de Odontologia
    Então deve ser exibida a seção header fixo deslogado
    E deve ser exibida a seção dados do produto
    E deve ser exibida a seção funil de agendamento
    E deve ser exibida a seção âncora
    E deve ser exibida a seção descrição e preparo
    E deve ser exibida a seção outros procedimentos
    E deve ser exibida a seção pagamento
    E deve ser exibida a seção link texto breadcrumb
    E deve ser exibida a seção seo
    E deve ser exibida a seção footer informações gerais
    E deve ser exibida a seção footer informações jurídicas

CN016 - Paciente Particular - PDP Win - Validar seções da página
    [Tags]    nova-pdp      regressao 
    Dado acesse a home do site particular
    Quando acessa a PDP de Produto Win
    Então deve ser exibida a seção header fixo deslogado
    E deve ser exibida a seção dados do produto
    E deve ser exibida a seção funil de agendamento
    E deve ser exibida a seção âncora
    E deve ser exibida a seção descrição e preparo
    E deve ser exibida a seção outras consultas
    E deve ser exibida a seção bloco de mídia
    E deve ser exibida a seção pagamento
    E deve ser exibida a seção blog
    E deve ser exibida a seção link texto breadcrumb
    E deve ser exibida a seção footer informações gerais
    E deve ser exibida a seção footer informações jurídicas

CN017 - Paciente Particular - PDP Play/Show - Consulta Presencial - Funil Agendamento
    [Tags]    nova-pdp      regressao    
    Dado acesse a home do site particular
    Quando acessa a PDP de Consulta Presencial
    E clica no botão de agendamento
    Então deve ser redirecionado ao funil de consulta

CN018 - Paciente Particular - PDP Play/Show - Consulta Online - Funil Agendamento
    [Tags]    nova-pdp      regressao   
    Dado acesse a home do site particular
    Quando acessa a PDP de Consulta Online
    E clica no botão de agendamento
    Então deve ser redirecionado ao funil de consulta online

CN019 - Paciente Particular - PDP Play/Show - Exame Agendável - Funil Agendamento
    [Tags]    nova-pdp      regressao    
    Dado acesse a home do site particular
    Quando acessa a PDP de Exame Agendável
    E clica no botão de agendamento
    Então deve ser redirecionado ao funil de exame agendável

CN020 - Paciente Particular - PDP Play/Show - Exame Não Agendável - Funil Agendamento
    [Tags]    nova-pdp      regressao    smoke_site
    Dado acesse a home do site particular
    Quando acessa a PDP de Exame não Agendável
    E clica no botão de agendamento
    Então deve ser redirecionado à pagina de unidades

CN021 - Paciente Particular - PDP Play/Show - Check-up - Funil Agendamento
    [Tags]    nova-pdp      regressao    smoke_site
    Dado acesse a home do site particular
    Quando acessa a PDP de Check-up
    E clica no botão de agendamento
    Então deve ser redirecionado ao funil de check-up

CN022 - Paciente Particular - PDP Play/Show - Odontologia - Funil Agendamento
    [Tags]    nova-pdp      regressao    smoke_site
    Dado acesse a home do site particular
    Quando acessa a PDP de Odontologia
    E clica no botão de agendamento
    Então deve ser redirecionado ao funil de odontologia

CN023 - Paciente Particular - PDP Win - Funil Agendamento
    [Tags]    nova-pdp      regressao
    Dado acesse a home do site particular
    Quando acessa a PDP de Produto Win
    E clica no botão de agendamento
    Então deve ser redirecionado ao funil de consulta win

CN024 - Paciente Yalo - PDP Play/Show - Consulta Presencial - Validar seções da página
    [Tags]    nova-pdp      regressao
    Dado acesse a home do site yalo
    Quando acessa a PDP de Consulta Presencial
    Então deve ser exibida a seção header fixo deslogado
    E deve ser exibida a seção dados do produto
    E deve ser exibida a seção funil de agendamento
    E deve ser exibida a seção âncora
    E deve ser exibida a seção descrição e preparo
    E deve ser exibida a seção outras consultas
    E deve ser exibida a seção pagamento
    E deve ser exibida a seção link texto breadcrumb
    E deve ser exibida a seção seo
    E deve ser exibida a seção footer informações gerais
    E deve ser exibida a seção footer informações jurídicas

CN025 - Paciente Yalo - PDP Play/Show - Consulta Online - Validar seções da página
    [Tags]    nova-pdp      regressao
    Dado acesse a home do site yalo
    Quando acessa a PDP de Consulta Online
    Então deve ser exibida a seção header fixo deslogado
    E deve ser exibida a seção dados do produto
    E deve ser exibida a seção funil de agendamento
    E deve ser exibida a seção âncora
    E deve ser exibida a seção descrição e preparo
    E deve ser exibida a seção outras consultas
    E deve ser exibida a seção pagamento
    E deve ser exibida a seção link texto breadcrumb
    E deve ser exibida a seção seo
    E deve ser exibida a seção footer informações gerais
    E deve ser exibida a seção footer informações jurídicas

CN026 - Paciente Yalo - PDP Play/Show - Exame Agendável - Validar seções da página
    [Tags]    nova-pdp      regressao
    Dado acesse a home do site yalo
    Quando acessa a PDP de Exame Agendável
    Então deve ser exibida a seção header fixo deslogado
    E deve ser exibida a seção dados do produto
    E deve ser exibida a seção funil de agendamento
    E deve ser exibida a seção âncora
    E deve ser exibida a seção descrição e preparo
    E deve ser exibida a seção outros exames
    E deve ser exibida a seção pagamento
    E deve ser exibida a seção link texto breadcrumb
    E deve ser exibida a seção seo
    E deve ser exibida a seção footer informações gerais
    E deve ser exibida a seção footer informações jurídicas

CN027 - Paciente Yalo - PDP Play/Show - Exame Não Agendável - Validar seções da página
    [Tags]    nova-pdp      regressao    
    Dado acesse a home do site yalo
    Quando acessa a PDP de Exame não Agendável
    Então deve ser exibida a seção header fixo deslogado
    E deve ser exibida a seção dados do produto
    E deve ser exibida a seção funil de agendamento
    E deve ser exibida a seção âncora
    E deve ser exibida a seção descrição e preparo
    E deve ser exibida a seção outros exames
    E deve ser exibida a seção pagamento
    E deve ser exibida a seção link texto breadcrumb
    E deve ser exibida a seção seo
    E deve ser exibida a seção footer informações gerais
    E deve ser exibida a seção footer informações jurídicas

CN028 - Paciente Yalo - PDP Play/Show - Check-up - Validar seções da página
    [Tags]    nova-pdp      regressao    smoke_site
    Dado acesse a home do site yalo
    Quando acessa a PDP de Check-up
    Então deve ser exibida a seção header fixo deslogado
    E deve ser exibida a seção dados do produto
    E deve ser exibida a seção funil de agendamento
    E deve ser exibida a seção âncora
    E deve ser exibida a seção descrição e preparo
    E deve ser exibida a seção outros check-ups
    E deve ser exibida a seção pagamento
    E deve ser exibida a seção link texto breadcrumb
    E deve ser exibida a seção seo
    E deve ser exibida a seção footer informações gerais
    E deve ser exibida a seção footer informações jurídicas

CN029 - Paciente Yalo - PDP Play/Show - Cirurgia - Validar seções da página
    [Tags]    nova-pdp      regressao    smoke_site
    Dado acesse a home do site yalo
    Quando acessa a PDP de Cirurgia
    Então deve ser exibida a seção header fixo deslogado
    E deve ser exibida a seção dados do produto
    E deve ser exibida a seção funil de agendamento
    E deve ser exibida a seção âncora
    E deve ser exibida a seção descrição e preparo
    E deve ser exibida a seção outras cirurgias
    E deve ser exibida a seção pagamento
    E deve ser exibida a seção link texto breadcrumb
    E deve ser exibida a seção seo
    E deve ser exibida a seção footer informações gerais
    E deve ser exibida a seção footer informações jurídicas

CN030 - Paciente Yalo - PDP Play/Show - Odontologia - Validar seções da página
    [Tags]    nova-pdp      regressao    smoke_site
    Dado acesse a home do site yalo
    Quando acessa a PDP de Odontologia
    Então deve ser exibida a seção header fixo deslogado
    E deve ser exibida a seção dados do produto
    E deve ser exibida a seção funil de agendamento
    E deve ser exibida a seção âncora
    E deve ser exibida a seção descrição e preparo
    E deve ser exibida a seção outros procedimentos
    E deve ser exibida a seção pagamento
    E deve ser exibida a seção link texto breadcrumb
    E deve ser exibida a seção seo
    E deve ser exibida a seção footer informações gerais
    E deve ser exibida a seção footer informações jurídicas

CN031 - Paciente Yalo - PDP Win
    [Tags]    nova-pdp      regressao
    Dado acesse a home do site yalo
    Quando acessa a PDP de Produto Win
    Então deve ser exibida a seção header fixo deslogado
    E deve ser exibida a seção dados do produto
    E deve ser exibida a seção funil de agendamento
    E deve ser exibida a seção âncora
    E deve ser exibida a seção descrição e preparo
    E deve ser exibida a seção outras consultas
    E deve ser exibida a seção bloco de mídia
    E deve ser exibida a seção pagamento
    E deve ser exibida a seção blog
    E deve ser exibida a seção link texto breadcrumb
    E deve ser exibida a seção footer informações gerais
    E deve ser exibida a seção footer informações jurídicas

CN032 - Paciente Yalo - PDP Play/Show - Consulta Presencial - Funil Agendamento
    [Tags]    nova-pdp      regressao    smoke_site
    Dado acesse a home do site yalo
    Quando acessa a PDP de Consulta Presencial
    E clica no botão de agendamento
    Então deve ser redirecionado ao funil de consulta

CN033 - Paciente Yalo - PDP Play/Show - Consulta Online - Funil Agendamento
    [Tags]    nova-pdp      regressao    smoke_site
    Dado acesse a home do site yalo
    Quando acessa a PDP de Consulta Online
    E clica no botão de agendamento
    Então deve ser redirecionado ao funil de consulta online

CN034 - Paciente Yalo - PDP Play/Show - Exame Agendável - Funil Agendamento
    [Tags]    nova-pdp      regressao    smoke_site
    Dado acesse a home do site yalo
    Quando acessa a PDP de Exame Agendável
    E clica no botão de agendamento
    Então deve ser redirecionado ao funil de exame agendável

CN035 - Paciente Yalo - PDP Play/Show - Exame Não Agendável - Funil Agendamento
    [Tags]    nova-pdp      regressao    
    Dado acesse a home do site yalo
    Quando acessa a PDP de Exame não Agendável
    E clica no botão de agendamento
    Então deve ser redirecionado à pagina de unidades

CN036 - Paciente Yalo - PDP Play/Show - Check-up - Funil Agendamento
    [Tags]    nova-pdp      regressao
    Dado acesse a home do site yalo
    Quando acessa a PDP de Check-up
    E clica no botão de agendamento
    Então deve ser redirecionado ao funil de check-up

CN037 - Paciente Yalo - PDP Play/Show - Odontologia - Funil Agendamento
    [Tags]    nova-pdp      regressao
    Dado acesse a home do site yalo
    Quando acessa a PDP de Odontologia
    E clica no botão de agendamento
    Então deve ser redirecionado ao funil de odontologia

CN038 - Paciente Yalo - PDP Win - Funil Agendamento
    [Tags]    nova-pdp      regressao
    Dado acesse a home do site yalo
    Quando acessa a PDP de Produto Win
    E clica no botão de agendamento
    Então deve ser redirecionado ao funil de consulta win

CN039 - Paciente Sulamérica - PDP Play/Show - Validar texto convênio
    [Tags]    nova-pdp      regressao
    Dado acesse a home do site sulamerica
    Quando acessa a PDP de Consulta Presencial
    Então deve ser exibida a seção funil de agendamento sulamerica