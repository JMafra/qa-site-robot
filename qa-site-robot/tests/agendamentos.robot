language: pt-BR
*** Settings ***
Documentation        Cenários de  agendamento         

Resource         ../src/utils/packpage.robot
Test Teardown    Finalizar sessão

*** Test Cases ***

# PARTICULAR
CN001: Agendamento - Particular Clinico Geral - Presencial - Pagamento Unidade
    [Tags]      agendamento    regressao             
    [Setup]    Deletar agenda para o paciente de teste    particular

    Dado Esteja na area logado do site particular
    Quando Realizar fluxo de consulta clinico geral presencial
    E Realizar pagamento pelo metodo na unidade
    Então Valido mensagem de consulta marcada

CN002: Agendamento - Particular Clinico Geral - Presencial - Pagamento Online
    [Tags]      agendamento    regressao        
    [Setup]    Deletar agenda para o paciente de teste    particular

    Dado Esteja na area logado do site particular
    Quando Realizar fluxo de consulta clinico geral presencial
    E Realizar pagamento pelo metodo cartao valido
    Então Valido mensagem de consulta marcada      

CN003: Agendamento - Particular Clinico Geral - Presencial - Pagamento Inválido
    [Tags]      agendamento    regressao        
    [Setup]    Deletar agenda para o paciente de teste    particular

    Dado Esteja na area logado do site particular
    Quando Realizar fluxo de consulta clinico geral presencial
    E Realizar pagamento pelo metodo cartao invalido
    Então Valido mensagem de cartao invalido

CN004: Agendamento - Particular Clinico Geral - Presencial - Pagamento Pix
    [Tags]      agendamento    regressao    pix        
    [Setup]    Deletar agenda para o paciente de teste    particular

    Dado Esteja na area logado do site particular
    Quando Realizar fluxo de consulta clinico geral presencial
    E Realizar pagamento pelo metodo pix
    Então Valido mensagem de consulta marcada
    E Valido mensagem de QRCode gerado

CN005: Agendamento - Particular Clinico Geral - Telemed 1.0 - Pagamento Online
    [Tags]      agendamento    regressao           
    [Setup]    Deletar agenda para o paciente de teste     particular

    Dado Esteja na area logado do site particular
    Quando Realizar fluxo de consulta clinico geral online
    E Realizar pagamento pelo metodo cartao valido
    Então Valido mensagem de consulta marcada 

CN006: Agendamento - Particular Clinico Geral - Telemed 1.0 - Pagamento Inválido
    [Tags]      agendamento    regressao        
    [Setup]    Deletar agenda para o paciente de teste     particular

    Dado Esteja na area logado do site particular
    Quando Realizar fluxo de consulta clinico geral online
    E Realizar pagamento pelo metodo cartao invalido
    Então Valido mensagem de cartao invalido

CN007: Agendamento - Particular Clinico Geral - Telemed 1.0 - Pagamento Pix
    [Tags]      agendamento    regressao    pix           
    [Setup]    Deletar agenda para o paciente de teste     particular

    Dado Esteja na area logado do site particular
    Quando Realizar fluxo de consulta clinico geral online
    E Realizar pagamento pelo metodo pix
    Então Valido mensagem de consulta marcada
    E Valido mensagem de QRCode gerado


CN008: Agendamento - Particular Consulta Odontologica - Presencial - Pagamento Unidade
    [Tags]      agendamento    regressao        
    [Setup]    Deletar agenda para o paciente de teste     particular

    Dado Esteja na area logado do site particular
    Quando Realizar fluxo de consulta odontologica
    E Realizar pagamento pelo metodo na unidade
    Então Valido mensagem de consulta marcada 

CN009: Agendamento - Particular Consulta Odontologica - Presencial - Pagamento Online
    [Tags]      agendamento    regressao        
    [Setup]    Deletar agenda para o paciente de teste     particular

    Dado Esteja na area logado do site particular
    Quando Realizar fluxo de consulta odontologica
    E Realizar pagamento pelo metodo cartao valido
    Então Valido mensagem de consulta marcada 

CN010: Agendamento - Particular Consulta Odontologica - Presencial - Pagamento Inválido
    [Tags]      agendamento    regressao        
    [Setup]    Deletar agenda para o paciente de teste     particular

    Dado Esteja na area logado do site particular
    Quando Realizar fluxo de consulta odontologica
    E Realizar pagamento pelo metodo cartao invalido
    Então Valido mensagem de cartao invalido

CN011: Agendamento - Particular Consulta Odontologica - Presencial - Pagamento Pix
    [Tags]      agendamento    regressao    pix        
    [Setup]    Deletar agenda para o paciente de teste     particular

    Dado Esteja na area logado do site particular
    Quando Realizar fluxo de consulta odontologica
    E Realizar pagamento pelo metodo pix
    Então Valido mensagem de consulta marcada
    E Valido mensagem de QRCode gerado

CN012: Agendamento - Particular Exame USG Abdome Total - Presencial - Pagamento Unidade
    [Tags]      agendamento    regressao        
    [Setup]    Deletar agenda para o paciente de teste     particular

    Dado Esteja na area logado do site particular
    Quando Realizar fluxo de exame centro medico
    E Realizar pagamento pelo metodo na unidade
    Então Valido mensagem de exame marcado

CN013: Agendamento - Particular Exame USG Abdome Total - Presencial - Pagamento Online
    [Tags]      agendamento    regressao        
    [Setup]    Deletar agenda para o paciente de teste     particular

    Dado Esteja na area logado do site particular
    Quando Realizar fluxo de exame centro medico
    E Realizar pagamento pelo metodo cartao valido
    Então Valido mensagem de exame marcado

CN014: Agendamento - Particular Exame USG Abdome Total - Presencial - Pagamento Inválido
    [Tags]      agendamento    regressao        
    [Setup]    Deletar agenda para o paciente de teste     particular

    Dado Esteja na area logado do site particular
    Quando Realizar fluxo de exame centro medico
    E Realizar pagamento pelo metodo cartao invalido
    Então Valido mensagem de cartao invalido

CN015: Agendamento - Particular Exame USG Abdome Total - Presencial - Pagamento Pix
    [Tags]      agendamento    regressao    pix        
    [Setup]    Deletar agenda para o paciente de teste     particular

    Dado Esteja na area logado do site particular
    Quando Realizar fluxo de exame centro medico
    E Realizar pagamento pelo metodo pix
    Então Valido mensagem de exame marcado
    E Valido mensagem de QRCode gerado

   
# YALO
CN016: Agendamento - Yalo Clinico Geral - Presencial - Pagamento Unidade
    [Tags]      agendamento    regressao        
    [Setup]    Deletar agenda para o paciente de teste     yalo

    Dado Esteja na area logado do site como yalo
    Quando Realizar fluxo de consulta clinico geral presencial yalo
    E Realizar pagamento pelo metodo na unidade
    Então Valido mensagem de consulta marcada

CN017: Agendamento - Yalo Clinico Geral - Presencial - Pagamento Online
    [Tags]      agendamento    regressao        
    [Setup]    Deletar agenda para o paciente de teste     yalo

    Dado Esteja na area logado do site como yalo
    Quando Realizar fluxo de consulta clinico geral presencial yalo
    E Realizar pagamento pelo metodo cartao valido
    Então Valido mensagem de consulta marcada

CN018: Agendamento - Yalo Clinico Geral - Presencial - Pagamento Inválido
    [Tags]      agendamento    regressao        
    [Setup]    Deletar agenda para o paciente de teste     yalo

    Dado Esteja na area logado do site como yalo
    Quando Realizar fluxo de consulta clinico geral presencial yalo
    E Realizar pagamento pelo metodo cartao invalido
    Então Valido mensagem de cartao invalido

CN019: Agendamento - Yalo Clinico Geral - Presencial - Pagamento Pix
    [Tags]      agendamento    regressao    pix        
    [Setup]    Deletar agenda para o paciente de teste     yalo

    Dado Esteja na area logado do site como yalo
    Quando Realizar fluxo de consulta clinico geral presencial yalo
    E Realizar pagamento pelo metodo pix
    Então Valido mensagem de consulta marcada
    E Valido mensagem de QRCode gerado

CN020: Agendamento - Yalo Clinico Geral - Telemed 1.0 - Pagamento Online
    [Tags]      agendamento    regressao        
    [Setup]    Deletar agenda para o paciente de teste     yalo

    Dado Esteja na area logado do site como yalo
    Quando Realizar fluxo de consulta clinico geral online yalo
    E Realizar pagamento pelo metodo cartao valido
    Então Valido mensagem de consulta marcada

CN021: Agendamento - Yalo Clinico Geral - Telemed 1.0 - Pagamento Inválido
    [Tags]      agendamento    regressao         
    [Setup]    Deletar agenda para o paciente de teste     yalo

    Dado Esteja na area logado do site como yalo
    Quando Realizar fluxo de consulta clinico geral online yalo
    E Realizar pagamento pelo metodo cartao invalido
    Então Valido mensagem de cartao invalido

CN022: Agendamento - Yalo Clinico Geral - Telemed 1.0 - Pagamento Pix
    [Tags]      agendamento    regressao    pix        
    [Setup]    Deletar agenda para o paciente de teste     yalo

    Dado Esteja na area logado do site como yalo
    Quando Realizar fluxo de consulta clinico geral online yalo
    E Realizar pagamento pelo metodo pix
    Então Valido mensagem de consulta marcada
    E Valido mensagem de QRCode gerado

CN023: Agendamento - Yalo Consulta Odontologica - Presencial - Pagamento Unidade
    [Tags]      agendamento    regressao        
    [Setup]    Deletar agenda para o paciente de teste     yalo

    Dado Esteja na area logado do site como yalo
    Quando Realizar fluxo de consulta odontologica yalo
    E Realizar pagamento pelo metodo na unidade
    Então Valido mensagem de consulta marcada 

CN024: Agendamento - Yalo Consulta Odontologica - Presencial - Pagamento Online
    [Tags]      agendamento    regressao        
    [Setup]    Deletar agenda para o paciente de teste     yalo

    Dado Esteja na area logado do site como yalo
    Quando Realizar fluxo de consulta odontologica yalo
    E Realizar pagamento pelo metodo cartao valido
    Então Valido mensagem de consulta marcada 

CN025: Agendamento - Yalo Consulta Odontologica - Presencial - Pagamento Inválido
    [Tags]      agendamento    regressao        
    [Setup]    Deletar agenda para o paciente de teste     yalo

    Dado Esteja na area logado do site como yalo
    Quando Realizar fluxo de consulta odontologica yalo
    E Realizar pagamento pelo metodo cartao invalido
    Então Valido mensagem de cartao invalido

CN026: Agendamento - Yalo Consulta Odontologica - Presencial - Pagamento Pix
    [Tags]      agendamento    regressao    pix        
    [Setup]    Deletar agenda para o paciente de teste     yalo

    Dado Esteja na area logado do site como yalo
    Quando Realizar fluxo de consulta odontologica yalo
    E Realizar pagamento pelo metodo pix
    Então Valido mensagem de consulta marcada
    E Valido mensagem de QRCode gerado

CN027: Agendamento - Yalo Consulta Odontologica - Presencial - Pagamento Convênio
    [Tags]      agendamento    regressao        
    [Setup]    Deletar agenda para o paciente de teste     yalo_odonto

    Dado Esteja na area logado do site como yalo odonto
    Quando Realizar fluxo de consulta odontologica yalo odonto
    E Realizar pagamento pelo metodo convenio
    Então Valido mensagem de consulta marcada 

CN028: Agendamento - Yalo Exame USG Abdome Total - Presencial - Pagamento Unidade
    [Tags]      agendamento    regressao        
    [Setup]    Deletar agenda para o paciente de teste     yalo

    Dado Esteja na area logado do site como yalo
    Quando Realizar fluxo de exame centro medico yalo
    E Realizar pagamento pelo metodo na unidade
    Então Valido mensagem de exame marcado

CN029: Agendamento - Yalo Exame USG Abdome Total - Presencial - Pagamento Online
    [Tags]      agendamento    regressao        
    [Setup]    Deletar agenda para o paciente de teste     yalo

    Dado Esteja na area logado do site como yalo
    Quando Realizar fluxo de exame centro medico yalo
    E Realizar pagamento pelo metodo cartao valido
    Então Valido mensagem de exame marcado

CN030: Agendamento - Yalo Exame USG Abdome Total - Presencial - Pagamento Inválido
    [Tags]      agendamento    regressao        
    [Setup]    Deletar agenda para o paciente de teste     yalo

    Dado Esteja na area logado do site como yalo
    Quando Realizar fluxo de exame centro medico yalo
    E Realizar pagamento pelo metodo cartao invalido
    Então Valido mensagem de cartao invalido

CN031: Agendamento - Yalo Exame USG Abdome Total - Presencial - Pagamento Pix
    [Tags]      agendamento    regressao    pix        
    [Setup]    Deletar agenda para o paciente de teste     yalo

    Dado Esteja na area logado do site como yalo
    Quando Realizar fluxo de exame centro medico yalo
    E Realizar pagamento pelo metodo pix
    Então Valido mensagem de exame marcado
    E Valido mensagem de QRCode gerado