language: pt-BR
*** Settings ***
Documentation        Cenários de cancelamento de agendamento

Resource         ../src/utils/packpage.robot
Test Teardown    Finalizar sessão

*** Test Cases ***
# PARTICULAR
CN001: Cancelamento - Particular Clinico Geral - Presencial
    [Tags]     smoke_site    cancelamento    regressao
    [Setup]    Deletar agenda para o paciente de teste     particular

    Dado Esteja na area logado do site particular
    E Realizar fluxo de consulta clinico geral presencial
    E Realizar pagamento pelo metodo cartao valido
    E Valido mensagem de consulta marcada    
    Quando Realizar fluxo de cancelamento  
    Então Valido mensagem de consulta cancelada

CN002: Cancelamento - Particular Clinico Geral - Telemed 1.0
    [Tags]     smoke_site    cancelamento    regressao 
    [Setup]    Deletar agenda para o paciente de teste     particular

    Dado Esteja na area logado do site particular
    E Realizar fluxo de consulta clinico geral online
    E Realizar pagamento pelo metodo cartao valido
    E Valido mensagem de consulta marcada    
    Quando Realizar fluxo de cancelamento  
    Então Valido mensagem de consulta cancelada

CN003: Cancelamento - Particular Consulta Odontologica - Presencial
    [Tags]     smoke_site    cancelamento    regressao
    [Setup]    Deletar agenda para o paciente de teste     particular

    Dado Esteja na area logado do site particular
    E Realizar fluxo de consulta odontologica
    E Realizar pagamento pelo metodo cartao valido
    E Valido mensagem de consulta marcada    
    Quando Realizar fluxo de cancelamento  
    Então Valido mensagem de consulta cancelada 

CN004: Cancelamento - Particular Exame USG Abdome Total - Presencial
    [Tags]     smoke_site    cancelamento    regressao
    [Setup]    Deletar agenda para o paciente de teste     particular

    Dado Esteja na area logado do site particular
    E Realizar fluxo de exame centro medico
    E Realizar pagamento pelo metodo cartao valido
    E Valido mensagem de exame marcado
    Quando Realizar fluxo de cancelamento 
    Então Valido mensagem de consulta cancelada 


# YALO
CN005: Cancelamento - Yalo Clinico Geral - Presencial
    [Tags]     smoke_site    cancelamento    regressao
    [Setup]    Deletar agenda para o paciente de teste     yalo

    Dado Esteja na area logado do site como yalo
    E Realizar fluxo de consulta clinico geral presencial yalo
    E Realizar pagamento pelo metodo cartao valido
    E Valido mensagem de consulta marcada      
    Quando Realizar fluxo de cancelamento  
    Então Valido mensagem de consulta cancelada

CN006: Cancelamento - Yalo Clinico Geral - Telemed 1.0
    [Tags]     smoke_site    cancelamento    regressao
    [Setup]    Deletar agenda para o paciente de teste     yalo

    Dado Esteja na area logado do site como yalo
    E Realizar fluxo de consulta clinico geral online yalo
    E Realizar pagamento pelo metodo cartao valido
    E Valido mensagem de consulta marcada    
    Quando Realizar fluxo de cancelamento  
    Então Valido mensagem de consulta cancelada

CN007: Cancelamento - Yalo Consulta Odontologica - Presencial
    [Tags]     smoke_site    cancelamento    regressao
    [Setup]    Deletar agenda para o paciente de teste     yalo

    Dado Esteja na area logado do site como yalo
    E Realizar fluxo de consulta odontologica yalo
    E Realizar pagamento pelo metodo cartao valido
    E Valido mensagem de consulta marcada    
    Quando Realizar fluxo de cancelamento  
    Então Valido mensagem de consulta cancelada 
CN008: Cancelamento - Yalo Exame USG Abdome Total - Presencial
    [Tags]     smoke_site    cancelamento    regressao
    [Setup]    Deletar agenda para o paciente de teste     yalo

    Dado Esteja na area logado do site como yalo
    E Realizar fluxo de exame centro medico yalo
    E Realizar pagamento pelo metodo cartao valido
    E Valido mensagem de exame marcado
    Quando Realizar fluxo de cancelamento 
    Então Valido mensagem de consulta cancelada 