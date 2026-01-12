language: pt-BR
*** Settings ***
Documentation        Cenários de reagendamento

Resource         ../src/utils/packpage.robot
Test Teardown    Finalizar sessão

*** Test Cases ***
# PARTICULAR
CN001: Reagendamento - Particular Clinico Geral - Presencial
    [Tags]     smoke_site    reagendamento    regressao
    [Setup]    Deletar agenda para o paciente de teste     particular

    Dado Esteja na area logado do site particular
    E Realizar fluxo de consulta clinico geral presencial
    E Realizar pagamento pelo metodo na unidade
    E Valido mensagem de consulta marcada    
    Quando Realizar fluxo de reagendamento clinico geral presencial     
    Então Valido mensagem de consulta remarcada

CN002: Reagendamento - Particular Clinico Geral - Telemed 1.0
    [Tags]     smoke_site    reagendamento    regressao
    [Setup]    Deletar agenda para o paciente de teste     particular

    Dado Esteja na area logado do site particular
    E Realizar fluxo de consulta clinico geral online
    E Realizar pagamento pelo metodo cartao valido
    E Valido mensagem de consulta marcada      
    Quando Realizar fluxo de reagendamento clinico geral online
    Então Valido mensagem de consulta remarcada

CN003: Reagendamento - Particular Consulta Odontologica - Presencial
    [Tags]     smoke_site    reagendamento    regressao
    [Setup]    Deletar agenda para o paciente de teste     particular

    Dado Esteja na area logado do site particular
    E Realizar fluxo de consulta odontologica
    E Realizar pagamento pelo metodo na unidade
    E Valido mensagem de consulta marcada   
    Quando Realizar fluxo de reagendamento odontologica
    Então Valido mensagem de consulta remarcada
    
CN004: Reagendamento - Particular Exame USG Abdome Total - Presencial
    [Tags]     smoke_site    reagendamento    regressao
    [Setup]    Deletar agenda para o paciente de teste     particular

    Dado Esteja na area logado do site particular
    E Realizar fluxo de exame centro medico
    E Realizar pagamento pelo metodo na unidade
    E Valido mensagem de exame marcado
    Quando Realizar fluxo de reagendamento exame centro medico   
    Então Valido mensagem de exame remarcado

# YALO
    
CN005: Reagendamento - Yalo Clinico Geral - Presencial
    [Tags]     smoke_site    reagendamento    regressao
    [Setup]    Deletar agenda para o paciente de teste     yalo

    Dado Esteja na area logado do site como yalo
    E Realizar fluxo de consulta clinico geral presencial yalo
    E Realizar pagamento pelo metodo na unidade
    E Valido mensagem de consulta marcada
    Quando Realizar fluxo de reagendamento clinico geral presencial yalo
    Então Valido mensagem de consulta remarcada

CN006: Reagendamento - Yalo Clinico Geral - Telemed 1.0
    [Tags]     smoke_site    reagendamento    regressao
    [Setup]    Deletar agenda para o paciente de teste     yalo

    Dado Esteja na area logado do site como yalo
    E Realizar fluxo de consulta clinico geral online yalo
    E Realizar pagamento pelo metodo cartao valido
    E Valido mensagem de consulta marcada      
    Quando Realizar fluxo de reagendamento clinico geral online yalo
    Então Valido mensagem de consulta remarcada

CN007: Reagendamento - Yalo Consulta Odontologica - Presencial
    [Tags]     smoke_site    reagendamento    regressao
    [Setup]    Deletar agenda para o paciente de teste     yalo

    Dado Esteja na area logado do site como yalo
    E Realizar fluxo de consulta odontologica yalo
    E Realizar pagamento pelo metodo na unidade
    E Valido mensagem de consulta marcada   
    Quando Realizar fluxo de reagendamento odontologica
    Então Valido mensagem de consulta remarcada
CN08: Reagendamento - Yalo Exame USG Abdome Total - Presencial
    [Tags]     smoke_site    reagendamento    regressao
    [Setup]    Deletar agenda para o paciente de teste     yalo

    Dado Esteja na area logado do site como yalo
    E Realizar fluxo de exame centro medico yalo
    E Realizar pagamento pelo metodo na unidade
    E Valido mensagem de exame marcado
    Quando Realizar fluxo de reagendamento exame centro medico   
    Então Valido mensagem de exame remarcado
