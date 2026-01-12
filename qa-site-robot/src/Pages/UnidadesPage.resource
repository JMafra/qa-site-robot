*** Settings ***
Documentation   Keywords referentes aos cenários de unidades /centrosmedicos
Resource        ../utils/packpage.robot

*** Settings ***
Library     FakerLibrary    locale=pt_BR
Library     DateTime

*** Variables ***
${NOME_UNIDADE}                      santa
${NOME_FILTRO}                       OSASCO
${NOME_ESPECIALIDADE}                CLINICA GERAL
${ENDEREÇO_FILTRO}                   xpath=//p[contains(.,'Rua Dona Primitiva Vianco, 145')]
${FILTRO_CIDADE}                     id=cities-autocomplete
${FILTRO_ESPECIALIDADE}              id=specialty-autocomplete
${BUSCA_NOME_UNIDADE}                xpath=//input[contains(@placeholder,'Busca por nome ou bairro')]
${DETALHES_UNIDADE}                  xpath=(//span[contains(.,'Ver detalhes')])[2]
${BOTAO_AGENDAR}                     xpath=//button[contains(.,'Agendar consulta')]
${HEADER_DRC}                        xpath=//img[contains(@alt,'Logotipo do Dr. Consulta, com texto em branco e fundo azul claro')]
${HEADER_AGENDAMENTO}                xpath=//h1[contains(.,'Agende sua consulta')]

*** Keywords ***

acesso a página de unidades
    Acessar o site                   centrosmedicos        

realizar a pesquisa por filtro
    Type Text                         ${FILTRO_CIDADE}             ${NOME_FILTRO}
    Keyboard Key                      press    ArrowDown
    Keyboard Key                      press    Enter

realizar a pesquisa da unidade
    Type Text                         ${BUSCA_NOME_UNIDADE}                ${NOME_UNIDADE}

consigo filtrar informação corretamente
    Browser.Get Element               ${ENDEREÇO_FILTRO}

consigo visualizar suas informações de acordo
    Clique Genérico                   ${DETALHES_UNIDADE}
    Browser.Get Element               ${BOTAO_AGENDAR}

posso iniciar o fluxo de agendamento
    Clique Genérico                   ${BOTAO_AGENDAR}
    Validar texto na tela             Favor selecionar uma especialidade
    Type Text                         ${FILTRO_ESPECIALIDADE}       ${NOME_ESPECIALIDADE}
    Keyboard Key                      press    ArrowDown
    Keyboard Key                      press    Enter
    Clique Genérico                   ${BOTAO_AGENDAR}

sou direcionado para a página de login
    Browser.Get Element               ${HEADER_DRC}

sou direcionado para a página de agendamento
    Browser.Get Element               ${HEADER_AGENDAMENTO}