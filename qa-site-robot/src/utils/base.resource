*** Settings ***
Library     Browser
Library     FakerLibrary    locale=pt_BR
Library     String

Resource    packpage.robot


*** Variables ***
${BROWSER}=         chromium
${HEADLESS}         ${EMPTY}
${AMBIENTE}         desenvolvimento  # opções: desenvolvimento / homologacao
${URL_BASE_DEV}=    https://revampsitedev.drconsulta.com
${URL_BASE_HML}=    https://revampsitehomolog.drconsulta.com
${TIMEOUT}=         90 seconds
${DELAY}=           45 ms
${USER_AGENT}=     Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36


*** Keywords ***
Abrir navegador
    New Browser    browser=${BROWSER}
    ...    headless=${HEADLESS}
    ...    timeout=${TIMEOUT}
    ...    args=["--user-agent=${USER_AGENT}"]  
    ...    channel=chrome  

Acessar o site
    [Arguments]    ${ENDPOINT_PAGINA}

    ${URL_BASE}=    Set Variable If    '${AMBIENTE}' == 'desenvolvimento'    ${URL_BASE_DEV}    ${URL_BASE_HML}
    ${URL}=    Set Variable If    '${ENDPOINT_PAGINA}' == 'home'    ${URL_BASE}    ${URL_BASE}/${ENDPOINT_PAGINA}
    Set Global Variable    ${URL}
    Set Browser Timeout    ${TIMEOUT}
    New Page    ${url}
    Set Viewport Size    width=1366    height=768

Finalizar sessão
    Run Keyword If Test Failed        Take Screenshot
    Browser.Close Browser

Validar texto na tela
    [Arguments]    ${MENSAGEM_TEXTO}

    Wait For Elements State    xpath=//*[contains(text(),"${MENSAGEM_TEXTO}")]    visible     timeout=${TIMEOUT}
    Browser.Get Text    xpath=//*[contains(text(),"${MENSAGEM_TEXTO}")]    contains    ${MENSAGEM_TEXTO}    
    Take Screenshot

Clicar no elemento por ${NOME_BOTAO}
    [Arguments]    ${ID_TEXTO_PLACEHOLDER}    ${TEX_INSERIR_PLACEHOLDER}=None

    Run Keyword If    '${NOME_BOTAO}' == 'id'          Clique Genérico    id=${ID_TEXTO_PLACEHOLDER}
    ...    ELSE IF    '${NOME_BOTAO}' == 'texto'         Clique Genérico    xpath=//*[text()="${ID_TEXTO_PLACEHOLDER}"]    90 seconds
    ...    ELSE IF    '${NOME_BOTAO}' == 'xpath'         Clique Genérico    ${ID_TEXTO_PLACEHOLDER}
    ...    ELSE IF    '${NOME_BOTAO}' == 'data value'    Clique Genérico    xpath=//*[@data-value="${ID_TEXTO_PLACEHOLDER}"]
    ...    ELSE IF    '${NOME_BOTAO}' == 'aria label'    Clique Genérico    xpath=//*[@aria-label="${ID_TEXTO_PLACEHOLDER}"]
    ...    ELSE IF    '${NOME_BOTAO}' == 'propriedade alt'    Clique Genérico    xpath=//*[@alt="${ID_TEXTO_PLACEHOLDER}"]
    
     IF    "${NOME_BOTAO}" == "placeholder"
        Clique Genérico    xpath=//*[@placeholder="${ID_TEXTO_PLACEHOLDER}"]  

        IF     "${TEX_INSERIR_PLACEHOLDER}" != "None"
            Type Text          xpath=//*[@placeholder="${ID_TEXTO_PLACEHOLDER}"]        ${TEX_INSERIR_PLACEHOLDER}        delay=${DELAY}
            Keyboard Key    press    ArrowDown
            Keyboard Key    press    Enter
        END
    END

Clique Genérico
    [Arguments]    ${ELEMENTO}    ${WAIT}=${TIMEOUT}
    
    IF    "${WAIT}" != "${TIMEOUT}"
        Wait For Elements State    ${ELEMENTO}    visible    timeout=${WAIT}
        Wait Until Keyword Succeeds    24x    2.5s    Click    ${ELEMENTO}
    ELSE
        Wait For Elements State    ${ELEMENTO}    visible
        Wait Until Keyword Succeeds    24x    2.5s    Click    ${ELEMENTO}
    END

Clicar no card
    [Arguments]    ${CONSULTA_EXAME_TELEMED}

    ${CAMPO} =    Set Variable If
    ...    "${CONSULTA_EXAME_TELEMED}" == "Consultas"                  ${CARD_CONSULTAS}
    ...    "${CONSULTA_EXAME_TELEMED}" == "Exames"                     ${CARD_EXAMES}
    ...    "${CONSULTA_EXAME_TELEMED}" == "Odontologia"                ${CARD_DENTISTA}
    ...    "${CONSULTA_EXAME_TELEMED}" == "Cirurgias"                  ${CARD_CIRURGIAS}
    ...    "${CONSULTA_EXAME_TELEMED}" == "Check-up"                   ${CARD_CHECKUP}
    ...    "${CONSULTA_EXAME_TELEMED}" == "Fale com Clínico Geral"     ${CARD_TELEMED_2}
    ...    ${EMPTY}

    IF    '${CAMPO}' != '${EMPTY}'
        Clique Genérico    ${CAMPO}
    ELSE
        Fail    Opção de consulta/exame inválida: ${CONSULTA_EXAME_TELEMED}
    END

Aguardar network ficar ocioso
    [Arguments]    ${TEMPO_ESPERA}
    Wait For Load State    networkidle    timeout=${TEMPO_ESPERA}

Esteja na tela de login
    Abrir navegador
    Acessar o site    login
    Validar texto na tela    Faça seu login
    # Clicar no elemento por texto    Aceitar

Esteja na area logado do site ${PARTICULAR_CONVENIO}
    IF   "${PARTICULAR_CONVENIO}" == "particular"
        Esteja na tela de login
        Inserir credenciais validas

    ELSE IF   "${PARTICULAR_CONVENIO}" == "como cuidarme"
        Esteja na tela de login
        Inserir credenciais validas cuidarme

    ELSE IF   "${PARTICULAR_CONVENIO}" == "como yalo"
        Esteja na tela de login
        Inserir credenciais validas yalo

    ELSE IF   "${PARTICULAR_CONVENIO}" == "como yalo odonto"
        Esteja na tela de login
        Inserir credenciais validas yalo odonto

    ELSE IF   "${PARTICULAR_CONVENIO}" == "como sulamerica"
        Esteja na tela de login
        Inserir credenciais validas sulamerica

    ELSE IF   "${PARTICULAR_CONVENIO}" == "como sulamerica"
        Esteja na tela de login
        Inserir credenciais validas sulamerica

    ELSE IF   "${PARTICULAR_CONVENIO}" == "como insider"
        Esteja na tela de login
        Inserir credenciais validas insider
        
    END

Devo validar mensagem na tela: ${MENSAGEM}
    Validar texto na tela    ${MENSAGEM}


deve ser exibida a seção ${SECAO}
    IF    "${SECAO}" == "header fixo deslogado"
        Variable Should Exist    ${MENU}
        Variable Should Exist    ${NOSSO_PROPOSITO}
        Variable Should Exist    ${CAMPO_AREA_PACIENTE}
        Variable Should Exist    ${BOTAO_ENTRAR}

    ELSE IF    "${SECAO}" == "header fixo logado"
        Variable Should Exist    ${MENU}
        Variable Should Exist    ${NOSSO_PROPOSITO}
        Variable Should Exist    ${CAMPO_AREA_PACIENTE}
        Variable Should Exist    ${ICONE_LOGADO}

    ELSE IF    "${SECAO}" == "header móvel deslogado"
        Scroll By    ${None}    1500    0    smooth
        Variable Should Exist    ${HEADER_MOVEL}
        Variable Should Exist    ${ICONE_PESQUISA}
        Variable Should Exist    ${ICONE_CONSULTAS}
        Variable Should Exist    ${ICONE_EXAME}
        Variable Should Exist    ${ICONE_DENTISTA}
        Variable Should Exist    ${ICONE_CIRURGIA}
        Variable Should Exist    ${ICONE_CHECKUP}
        Variable Should Exist    ${ICONE_ENTRAR}

    ELSE IF    "${SECAO}" == "header móvel logado"
        Scroll By    ${None}    1500    0    smooth
        Variable Should Exist    ${HEADER_MOVEL}
        Variable Should Exist    ${ICONE_PESQUISA}
        Variable Should Exist    ${ICONE_CONSULTAS}
        Variable Should Exist    ${ICONE_EXAME}
        Variable Should Exist    ${ICONE_DENTISTA}
        Variable Should Exist    ${ICONE_CIRURGIA}
        Variable Should Exist    ${ICONE_CHECKUP}

    ELSE IF    "${SECAO}" == "hero"
        Variable Should Exist    ${BANNER_HERO}

    ELSE IF    "${SECAO}" == "pesquisa"
        Variable Should Exist    ${SECAO_PESQUISA}

    ELSE IF    "${SECAO}" == "quickfilters"
        Variable Should Exist    ${QUICK_FILTER_1}
        Variable Should Exist    ${QUICK_FILTER_2}
        Variable Should Exist    ${QUICK_FILTER_3}
        Variable Should Exist    ${QUICK_FILTER_4}

    ELSE IF    "${SECAO}" == "cards de agendamento"
        Variable Should Exist    ${SECAO_CARDS_AGENDAMENTO}

    ELSE IF    "${SECAO}" == "banner carrossel"
        Variable Should Exist    ${SECAO_BANNER_CARROSSEL}

    ELSE IF    "${SECAO}" == "banner cartão dr.consulta"
        Variable Should Exist    ${SECAO_BANNER_DRC_OOP_DESLOGADO}
        Variable Should Exist    ${CARDS_BENEFICIOS}

    ELSE IF    "${SECAO}" == "banner cartão dr.consulta yalo"
        Variable Should Exist    ${SECAO_BANNER_DRC_YALO}
        Variable Should Exist    ${DETALHES_PLANO_YALO}
        Variable Should Exist    ${CARDS_BENEFICIOS}

    ELSE IF    "${SECAO}" == "blog"
        Variable Should Exist    ${SECAO_BLOG}
        Variable Should Exist    ${POST_BLOG_1}
        Variable Should Exist    ${POST_BLOG_2}
        Variable Should Exist    ${POST_BLOG_3}
        Variable Should Exist    ${POST_BLOG_4}
        Variable Should Exist    ${POST_BLOG_5}
        Variable Should Exist    ${POST_BLOG_6}

    ELSE IF    "${SECAO}" == "institucional"
        Variable Should Exist    ${SECAO_INSTITUCIONAL}
        Variable Should Exist    ${INSTITUCIONAL_IMAGEM}

    ELSE IF    "${SECAO}" == "histórias dos pacientes"
        Variable Should Exist    ${SECAO_HISTORIAS}
        Variable Should Exist    ${IMAGEM_HISTORIAS}
        Variable Should Exist    ${HISTORIA_1}
        Variable Should Exist    ${HISTORIA_2}
        Variable Should Exist    ${HISTORIA_3}
        Variable Should Exist    ${HISTORIAS_REDIRECT}

    ELSE IF    "${SECAO}" == "seo"
        Variable Should Exist    ${SECAO_SEO}
        Variable Should Exist    ${TEMA_SEO}
        Variable Should Exist    ${CARD_TEMA_SEO_1}
        Variable Should Exist    ${CARD_TEMA_SEO_2}
        Variable Should Exist    ${CARD_TEMA_SEO_3}
        Variable Should Exist    ${CARD_TEMA_SEO_4}

    ELSE IF    "${SECAO}" == "baixe o app"
        Variable Should Exist    ${SECAO_BAIXE_APP}
        Variable Should Exist    ${SECAO_BAIXE_APP_CONTEUDO}
        Variable Should Exist    ${SECAO_BAIXE_APP_TITULO}
        Variable Should Exist    ${SECAO_BAIXE_APP_DESCRICAO}
        Variable Should Exist    ${SECAO_BAIXE_APP_QRCODE}
        Variable Should Exist    ${SECAO_BAIXE_APP_STORES}
        Variable Should Exist    ${SECAO_BAIXE_APP_IMAGEM}

    ELSE IF    "${SECAO}" == "footer informações gerais"
        Variable Should Exist    ${SECAO_FOOTER_GERAIS}
        Variable Should Exist    ${SUBSECAO_FALE_CONOSCO}
        Variable Should Exist    ${SUBSECAO_REDES_SOCIAIS}
        Variable Should Exist    ${SUBSECAO_ACCORDION}

    ELSE IF    "${SECAO}" == "footer informações jurídicas"
        Variable Should Exist    ${SECAO_FOOTER_JURIDICAS}
        Variable Should Exist    ${SUBSECAO_LOGO_CNPJ}
        Variable Should Exist    ${SUBSECAO_SOBRE_NOS}
        Variable Should Exist    ${SUBSECAO_ENDERECO}
        Variable Should Exist    ${SUBSECAO_INFORMACOES}

    ELSE IF    "${SECAO}" == "mais procurados"
        Clicar no elemento por xpath    ${CAMPO_PESQUISA}
        Variable Should Exist    ${AREA_MAIS_PROCURADOS}

    ELSE IF    "${SECAO}" == "dados do produto"
        Variable Should Exist        ${NOME_PRODUTO}
        Variable Should Exist        ${SINONIMIA_PRODUTO}  
        Variable Should Exist        ${RESTRICOES}  

    ELSE IF    "${SECAO}" == "funil de agendamento"
        Variable Should Exist        ${BOTÃO_FUNIL}
    
    ELSE IF    "${SECAO}" == "funil de agendamento sulamerica"
        Validar texto na tela        Coberto pelo convênio
        Variable Should Exist        ${BOTÃO_FUNIL}

    ELSE IF    "${SECAO}" == "âncora"
        Variable Should Exist        ${ANCORAS}

    ELSE IF    "${SECAO}" == "descrição e preparo"
        Variable Should Exist        ${INFORMACOES_PRODUTO}
        Variable Should Exist        ${TITULO_CARD_INFO}  
        Variable Should Exist        ${DESCRICAO_CARD_INFO}

    ELSE IF    "${SECAO}" == "outras consultas"
        Variable Should Exist        ${SECAO_OUTROS}
        Variable Should Exist        ${CARD_ESPECIALIDADE_1}
        Variable Should Exist        ${CARD_ESPECIALIDADE_2}
        Variable Should Exist        ${CARD_ESPECIALIDADE_3}

    ELSE IF    "${SECAO}" == "pagamento"
        Variable Should Exist        ${SECAO_PAGAMENTO}

    ELSE IF    "${SECAO}" == "link texto breadcrumb"
        Variable Should Exist        ${LINK_TOPO}
        Variable Should Exist        ${TEXTO_INFORMATIVO}
        Variable Should Exist        ${BREADCRUMB}

    ELSE IF    "${SECAO}" == "bloco de mídia"
        Variable Should Exist        ${BLOCO_MIDIA}

    END

deve ser possível ${AÇÃO}
    ${URL_BASE}=    Set Variable If    '${AMBIENTE}' == 'desenvolvimento'    ${URL_BASE_DEV}    ${URL_BASE_HML}

        IF    "${AÇÃO}" == "acessar um link do menu"
            Clicar no elemento por xpath    ${MENU}
            Clicar no elemento por xpath    ${MENU_OPCAO_CONSULTA_PRESENCIAL}
            Validar texto na tela    Tipo de consulta
            ${URL_ATUAL} =    Get Url
            Should Start With    ${URL_ATUAL}   ${URL_BASE}/${URL_PDS_CONSULTA}
            Browser.Go Back

        ELSE IF    "${AÇÃO}" == "acessar um link do nosso propósito"
            Clicar no elemento por xpath    ${NOSSO_PROPOSITO}
            Clicar no elemento por xpath    ${NOSSO_PROPOSITO_CONHECA_DRC}
            Validar texto na tela    Missão
            ${URL_ATUAL} =    Get Url
            Should Start With    ${URL_ATUAL}    ${URL_BASE}/${URL_QUEM_SOMOS}
            Browser.Go Back

        ELSE IF    "${AÇÃO}" == "acessar a página de login clicando na área do paciente"
            Clicar no elemento por xpath    ${CAMPO_AREA_PACIENTE}
            Validar texto na tela    Faça seu login
            ${URL_ATUAL} =    Get Url
            Should Be Equal    ${URL_ATUAL}    ${URL_BASE}/${URL_LOGIN}
            Browser.Go Back

        ELSE IF    "${AÇÃO}" == "acessar a página de login clicando no botão entrar"
            Clicar no elemento por xpath    ${BOTAO_ENTRAR}
            Validar texto na tela    Faça seu login
            ${URL_ATUAL} =    Get Url
            Should Be Equal    ${URL_ATUAL}    ${URL_BASE}/${URL_LOGIN}
            Browser.Go Back

        ELSE IF    "${AÇÃO}" == "acessar a área do paciente"
            Clicar no elemento por xpath    ${CAMPO_AREA_PACIENTE}
            Validar texto na tela    O que você gostaria de agendar?
            ${URL_ATUAL} =    Get Url
            Should Be Equal    ${URL_ATUAL}    ${URL_BASE}/${URL_AREA_PACIENTE}
            Browser.Go Back

        ELSE IF    "${AÇÃO}" == "acessar o perfil"
            Clicar no elemento por xpath    ${ICONE_LOGADO}
            Clicar no elemento por xpath    ${ICONE_PERFIL}
            Validar texto na tela    Dados Pessoais
            ${URL_ATUAL} =    Get Url
            Should Be Equal    ${URL_ATUAL}    ${URL_BASE}/${URL_PERFIL}

        ELSE IF    "${AÇÃO}" == "acessar um link do header móvel"
            Clicar no elemento por xpath    ${ICONE_CHECKUP}
            Validar texto na tela    Qual check-up você precisa?
            ${URL_ATUAL} =    Get Url
            Should Be Equal    ${URL_ATUAL}    ${URL_BASE}/${URL_CHECKUPS}

        ELSE IF    "${AÇÃO}" == "clicar nos mais procurados"
            Clicar no elemento por xpath    ${ITEM_MAIS_PROCURADOS_ORTOPEDIA}
            Aguardar network ficar ocioso    ${TIMEOUT}
            ${URL_ATUAL} =    Get Url
            Should Be Equal    ${URL_ATUAL}    ${URL_BASE}/${URL_PDP_ORTOPEDIA}
            Browser.Go Back

        ELSE IF    "${AÇÃO}" == "realizar uma pesquisa"
            Clicar no elemento por xpath    ${SECAO_PESQUISA}
            Clicar no elemento por xpath    ${CAMPO_PESQUISA}
            Type Text    ${CAMPO_PESQUISA}    coração
            Clicar no elemento por xpath    ${RESULTADO_PESQUISA}
            Aguardar network ficar ocioso    ${TIMEOUT}
            ${URL_ATUAL} =    Get Url
            Should Be Equal    ${URL_ATUAL}    ${URL_BASE}/${URL_PDP_CARDIOLOGIA}
            Browser.Go Back

        ELSE IF    "${AÇÃO}" == "ver o registro de busca recente"
            Clicar no elemento por xpath    ${SECAO_PESQUISA}
            Variable Should Exist    ${AREA_BUSCA_RECENTE}
            Variable Should Exist    ${ITEM_BUSCA_RECENTE}
        END

deve ser redirecionado ${REDIRECT}
    ${URL_BASE}=    Set Variable If    '${AMBIENTE}' == 'desenvolvimento'    ${URL_BASE_DEV}    ${URL_BASE_HML}
        
        IF    "${REDIRECT}" == "ao funil de agendamento"
            Clicar no card    Consultas
            ${URL_ATUAL} =    Get Url
            Should Be Equal    ${URL_ATUAL}   ${URL_BASE}/${URL_CONSULTAS}

        ELSE IF    "${REDIRECT}" == "a landing page do cartão"
            Clicar no elemento por xpath    ${BOTAO_ASSINATURA}
            ${URL_ATUAL} =    Get Url
            Should Be Equal    ${URL_ATUAL}    ${URL_BASE}/${URL_LP_CARTAO}

        ELSE IF    "${REDIRECT}" == "ao clicar numa opcao"
            Clicar no elemento por xpath    ${DROPDOWN_SERVICOS}
            Clicar no elemento por xpath    ${OPCAO_DROPDOWN_SERVICOS_EXAME}
            ${URL_ATUAL} =    Get Url
            Should Start With    ${URL_ATUAL}    ${URL_BASE}/${URL_PDS_EXAME}
        
        ELSE IF    "${REDIRECT}" == "ao funil de consulta"
            ${URL_ATUAL} =    Get Url
            Should Be Equal    ${URL_ATUAL}    ${URL_BASE}/${STEP_FUNIL_CONSULTA}
            Validar texto na tela    Agende sua consulta
        
        ELSE IF    "${REDIRECT}" == "ao funil de consulta win"
            ${URL_ATUAL} =    Get Url
            Should Be Equal    ${URL_ATUAL}    ${URL_BASE}/${STEP_FUNIL_WIN}
            Validar texto na tela    Agende sua consulta

        ELSE IF    "${REDIRECT}" == "ao funil de consulta online"
            ${URL_ATUAL} =    Get Url
            Should Be Equal    ${URL_ATUAL}    ${URL_BASE}/${STEP_FUNIL_TELEMED}
            Validar texto na tela    Agende sua consulta
    
        ELSE IF    "${REDIRECT}" == "ao funil de exame agendável"
            ${URL_ATUAL} =    Get Url
            Should Be Equal    ${URL_ATUAL}    ${URL_BASE}/${STEP_FUNIL_EXAME}
            Validar texto na tela    Selecione o dia e local

        ELSE IF    "${REDIRECT}" == "à pagina de unidades"
            ${URL_ATUAL} =    Get Url
            Should Be Equal    ${URL_ATUAL}    ${URL_BASE}/${UNIDADES}
            Validar texto na tela    Qual especialidade você procura?

        ELSE IF    "${REDIRECT}" == "ao funil de check-up"
            ${URL_ATUAL} =    Get Url
            Should Be Equal    ${URL_ATUAL}    ${URL_BASE}/${STEP_FUNIL_CHECKUP}
            Validar texto na tela    Qual check-up você precisa?

        ELSE IF    "${REDIRECT}" == "ao funil de odontologia"
            ${URL_ATUAL} =    Get Url
            Should Be Equal    ${URL_ATUAL}    ${URL_BASE}/${STEP_FUNIL_ODONTO}
            Validar texto na tela    Agende sua avaliação
    
    END