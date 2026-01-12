*** Settings ***
Documentation       Keywords referentes aos cenários da nova Página de Produtos

Library             FakerLibrary    locale=pt_BR
Library             DateTime
Library             XML
Library             Browser
Resource            ../utils/packpage.robot


*** Variables ***
## CAMINHO PDP VIA PDS

${PDS_CONSULTA}                 servicos/consultas
${PDS_EXAME}                    servicos/exames
${PDS_CIRURGIA}                 servicos/cirurgias
${PDS_CHECKUP}                  servicos/checkups
${PDS_ODONTO}                   servicos/consultas/odontologia

${CAMPO_PESQUISA_CONSULTA}      xpath=//input[contains(@placeholder,'Busca por consulta')]
${CAMPO_PESQUISA_EXAME}         xpath=//input[contains(@placeholder,'Busca por exames')]
${CAMPO_PESQUISA_CIRURGIA}      xpath=//input[contains(@placeholder,'Busca por cirurgias')]
${CAMPO_PESQUISA_ODONTO}        xpath=//input[contains(@placeholder,'Busca por consulta')]

${PRODUTO_CHECKUP}              //*[@id="171"]/button
${PRODUTO_WIN}                  //div[@id='prodDescription']//p[@href='/servicos/consultas/cardiologia' and text()='saiba mais']
${PRODUTO_CIRURGIA}             servicos/cirurgias/cirurgia-de-catarata-olho-direito

## URL REDIRECTS
${STEP_FUNIL_CONSULTA}          agendar-consulta/dermatologia
${STEP_FUNIL_TELEMED}           agendar-consulta/clinica-geral-online
${STEP_FUNIL_EXAME}             agendamento/exames/sao-paulo-sp/ultrassom-abdomen-total
${UNIDADES}                     centrosmedicos
${STEP_FUNIL_CHECKUP}           agendamento/checkups?checkupSelecionado=171
${STEP_FUNIL_ODONTO}            agendar-odontologia/odontologia-avaliacao-odontologica
${STEP_FUNIL_WIN}               agendar-consulta/cardiologia

## DADOS DO PRODUTO
${NOME_PRODUTO}                 //*[@data-testid="nomeProduto"]
${SINONIMIA_PRODUTO}            //*[@data-testid="listaSinonimias"]
${RESTRICOES}                   //*[@data-testid="containerRestricoes"]

## FUNIL DE AGENDAMENTO
${BOTÃO_FUNIL}                  //*[@data-testid="ancoraRedirectFunil"]
${CAMPO_VALOR_OOP}              //*[@data-testid="agendarValorSemCartaoDrcContainer"]
${CAMPO_VALOR_YALO}             //*[@data-testid="agendarValorCartaoDrcContainer"]
${INFO_NAO_AGENDAVEL}           //*[@data-testid="informacaoProdutoNaoAgendavel"]

## ANCORA
${ANCORAS}                      //*[@data-testid="containerAncoras"]

## DESCRIÇÃO E PREPARO
${INFORMACOES_PRODUTO}          //*[@data-testid="containerBlocosInformacoes"]
${TITULO_CARD_INFO}             //*[@data-testid="blocoInformacaoContainerHeader"]
${DESCRICAO_CARD_INFO}          //*[@data-testid="blocoInformacaoContainerInformacao"]

## OUTRAS ESPECIALIDADES
${SECAO_OUTROS}                 //*[@data-testid="containerOutrasEspecialidades"]
${CARD_ESPECIALIDADE_1}         //*[@data-testid="cardOutrasEspecialidadesContainer0"]
${CARD_ESPECIALIDADE_2}         //*[@data-testid="cardOutrasEspecialidadesContainer1"]
${CARD_ESPECIALIDADE_3}         //*[@data-testid="cardOutrasEspecialidadesContainer2"]

## PAGAMENTO
${SECAO_PAGAMENTO}              //*[@data-testid="containerPagamento"]

## LINK TEXTO BREADCRUMB
${LINK_TOPO}                    //div[@class="botaoVoltarAoTopo_container__Z2UGh"]
${TEXTO_INFORMATIVO}            //div[@class="textoInformativo_container___d_ME"]
${BREADCRUMB}                   //div[@class="breadcrumb_container__YMQd3"]

## BLOCO DE MIDIA
${BLOCO_MIDIA}                  //*[@data-testid="containerQualidadeMedica"]


*** Keywords ***
acessa a PDP de ${SERVIÇO}
    ${URL_BASE}=    Set Variable If    '${AMBIENTE}' == 'desenvolvimento'    ${URL_BASE_DEV}    ${URL_BASE_HML}

    IF    "${SERVIÇO}" == "Consulta Presencial"
        Clicar no elemento por xpath    ${MENU}
        Clicar no elemento por xpath    ${MENU_OPCAO_CONSULTA_PRESENCIAL}
        Aguardar network ficar ocioso    ${TIMEOUT}
        Type Text    ${CAMPO_PESQUISA_CONSULTA}    dermatologia
        Clicar no elemento por texto    Presencial
        Clicar no elemento por texto    saiba mais

    ELSE IF    "${SERVIÇO}" == "Consulta Online"
        Clicar no elemento por xpath    ${MENU}
        Clicar no elemento por xpath    ${MENU_OPCAO_CONSULTA_PRESENCIAL}
        Aguardar network ficar ocioso    ${TIMEOUT}
        Type Text    ${CAMPO_PESQUISA_CONSULTA}    clinica geral
        Clicar no elemento por texto    Online
        Clicar no elemento por texto    saiba mais

    ELSE IF    "${SERVIÇO}" == "Exame Agendável"
        Clicar no elemento por xpath    ${MENU}
        Clicar no elemento por xpath    ${MENU_OPCAO_EXAMES}
        Aguardar network ficar ocioso    ${TIMEOUT}
        Type Text    ${CAMPO_PESQUISA_EXAME}    ultrassom abdomen total
        Clicar no elemento por texto    saiba mais

    ELSE IF    "${SERVIÇO}" == "Exame não Agendável"
        Clicar no elemento por xpath    ${MENU}
        Clicar no elemento por xpath    ${MENU_OPCAO_EXAMES}
        Aguardar network ficar ocioso    ${TIMEOUT}
        Type Text    ${CAMPO_PESQUISA_EXAME}    hemograma
        Clicar no elemento por texto    Saiba mais

    ELSE IF    "${SERVIÇO}" == "Check-up"
        Clicar no elemento por xpath    ${MENU}
        Clicar no elemento por xpath    ${MENU_OPCAO_CHECKUPS}
        Aguardar network ficar ocioso   ${TIMEOUT}
        Clicar no elemento por xpath    ${PRODUTO_CHECKUP}

    ELSE IF    "${SERVIÇO}" == "Cirurgia"
        Browser.Go To    ${URL_BASE}/${PRODUTO_CIRURGIA}

    ELSE IF    "${SERVIÇO}" == "Odontologia"
        Clicar no elemento por xpath    ${MENU}
        Clicar no elemento por xpath    ${MENU_OPCAO_ODONTOLOGIA}
        Aguardar network ficar ocioso    ${TIMEOUT}
        Clicar no elemento por id    agendarAgoraBtn-0

    ELSE IF    "${SERVIÇO}" == "Produto Win"
        Clicar no elemento por xpath    ${MENU}
        Clicar no elemento por xpath    ${MENU_OPCAO_CONSULTA_PRESENCIAL}
        Aguardar network ficar ocioso    ${TIMEOUT}
        Type Text    ${CAMPO_PESQUISA_CONSULTA}    cardiologia
        Clicar no elemento por texto    Presencial
        Clicar no elemento por xpath    ${PRODUTO_WIN}
    END

clica no botão de ${BOTÃO}
    IF    "${BOTÃO}" == "agendamento"
        Clicar no elemento por xpath    ${BOTÃO_FUNIL}
    END
