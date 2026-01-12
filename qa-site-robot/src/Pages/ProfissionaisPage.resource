*** Settings ***
Documentation       Keywords referentes aos cenários de profissionais /meu-doutor

Resource            ../utils/packpage.robot

*** Variables ***
${NOME_MEDICO}                          medico de teste automatizado
${CRM_MEDICO}                           189060
${RQE_MEDICO}                           12345
${INFO_MEDICO}                          xpath=//div[@class="cardPerfilDoutor_infoMedico__P93SK"]
${INFO_ADICIONAL_MEDICO}                xpath=//div[@class="cardPerfilDoutor_infoAdicional__gbsDw"]
${ESPECIALIDADE_1}                      13
${ESPECIALIDADE_2}                      4686
${BOTAO_PESQUISA_NOME}                  //*[@data-testid="botao-nomeProfissional"]
${BOTAO_PESQUISA_ATENDIMENTO}           //*[@data-testid="botao-tipoAtendimento"]
${CAMPO_BUSCA_NOME}                     xpath=//input[contains(@placeholder,'Insira o nome do profissional')]
${CAMPO_BUSCA_ATENDIMENTO}              //select[@id='tipoAtendimento']
${BOTAO_BUSCAR}                         xpath=//p[contains(.,'Buscar')]
${MEDICO_AUTOMACAO}                     xpath=//h3[contains(.,'medico de teste automatizado')]
${MEDICO_ADELIA}                        xpath=//h3[contains(.,'Adelia Bentes Gomes Murca')]
${URL_PROFISSIONAIS}                    meu-doutor
${URL_DETALHES_MEDICO}                  meu-doutor/medico-de-teste-automatizado-crm-sp-189060
${URL_DETALHES_ADELIA}                  meu-doutor/adelia-bentes-gomes-murca-crm-sp-181325
${MENSAGEM_PESQUISA_SEM_RESULTADOS}     Não foi encontrado nenhum resultado para a busca
${MENSAGEM_PESQUISA_ERRO}               Ops! Algo deu errado.


*** Keywords ***
acesso a página de profissionais
    ${URL_BASE}=    Set Variable If    '${AMBIENTE}' == 'desenvolvimento'    ${URL_BASE_DEV}    ${URL_BASE_HML}
    Browser.Go To    ${URL_BASE}/${URL_PROFISSIONAIS}
    Validar texto na tela    Escolha como prefere buscar o profissional

realizar a pesquisa do médico por nome ${METODO_PESQUISA}
    Clique Genérico    ${BOTAO_PESQUISA_NOME}
    IF    "${METODO_PESQUISA}" == "com resultados"
        Type text    ${CAMPO_BUSCA_NOME}    ${NOME_MEDICO}

    ELSE IF    "${METODO_PESQUISA}" == "sem resultados"
        Type text    ${CAMPO_BUSCA_NOME}    Inexistente

    ELSE IF    "${METODO_PESQUISA}" == "com caracteres especiais"
        Type text    ${CAMPO_BUSCA_NOME}    @#$%&*

    END
    Clique Genérico    ${BOTAO_BUSCAR}

realizar a pesquisa do médico por tipo de atendimento ${METODO_PESQUISA}
    Clique Genérico    ${BOTAO_PESQUISA_ATENDIMENTO}
    Aguardar network ficar ocioso    ${TIMEOUT}
    Clique Genérico    ${CAMPO_BUSCA_ATENDIMENTO}

    IF    "${METODO_PESQUISA}" == "com resultados"
        Select Options By    ${CAMPO_BUSCA_ATENDIMENTO}    value    ${ESPECIALIDADE_1}

    ELSE IF    "${METODO_PESQUISA}" == "sem resultados"
        Select Options By    ${CAMPO_BUSCA_ATENDIMENTO}    value    ${ESPECIALIDADE_2}

    END
    Clique Genérico    ${BOTAO_BUSCAR}

consigo visualizar suas informações
    Validar texto na tela    ${NOME_MEDICO}
    Validar texto na tela    ${CRM_MEDICO}
    Validar texto na tela    ${RQE_MEDICO}

consigo acessar a página com detalhes do profissional ${PROFISSIONAL}
    ${URL_BASE}=    Set Variable If    '${AMBIENTE}' == 'desenvolvimento'    ${URL_BASE_DEV}    ${URL_BASE_HML}
    IF    "${PROFISSIONAL}" == "medico de teste automatizado"
        Clique Genérico    ${MEDICO_AUTOMACAO}
        Wait For Elements State   ${INFO_MEDICO}    visible
        Wait For Elements State   ${INFO_ADICIONAL_MEDICO}    visible
        ${URL_ATUAL}=    Get Url
        Should Be Equal    ${URL_ATUAL}    ${URL_BASE}/${URL_DETALHES_MEDICO}

    ELSE IF    "${PROFISSIONAL}" == "adelia bentes"
        Clique Genérico    ${MEDICO_ADELIA}
        Wait For Elements State   ${INFO_MEDICO}    visible
        Wait For Elements State   ${INFO_ADICIONAL_MEDICO}    visible
        ${URL_ATUAL}=    Get Url
        Should Be Equal    ${URL_ATUAL}    ${URL_BASE}/${URL_DETALHES_ADELIA}
    END

vejo uma mensagem de ${RETORNO_PESQUISA}
    IF    "${RETORNO_PESQUISA}" == "busca sem resultados"
        Validar texto na tela    ${MENSAGEM_PESQUISA_SEM_RESULTADOS}

    ELSE IF    "${RETORNO_PESQUISA}" == "busca com erro"
        Validar texto na tela    ${MENSAGEM_PESQUISA_ERRO}

    END
