*** Settings ***
Documentation       Keywords referentes aos cenários da nova Home

Library             FakerLibrary    locale=pt_BR
Library             DateTime
Library             XML
Library             Browser
Resource            ../utils/packpage.robot


*** Variables ***
## URL REDIRECTS
${URL_QUEM_SOMOS}                       quem-somos
${URL_PDS_CONSULTA}                     servicos/consultas
${URL_PDS_EXAME}                        servicos/exames
${URL_CONSULTAS}                        agendar-consulta
${URL_LOGIN}                            login
${URL_AREA_PACIENTE}                    user/portal
${URL_PERFIL}                           user/portal/perfil
${URL_CHECKUPS}                         agendamento/checkups
${URL_PDP_CARDIOLOGIA}                  servicos/consultas/cardiologia
${URL_PDP_ORTOPEDIA}                    servicos/consultas/ortopedia
${URL_LP_CARTAO}                        parceiros/cartao-drconsulta

## HEADER FIXO
${MENU}                                 //*[@data-testid="cabecalhoMenuListaContainer"]
${MENU_OPCAO_CONSULTA_PRESENCIAL}       //*[@data-testid="cabecalhoMenuListaItemConsultaPresencial"]
${MENU_OPCAO_EXAMES}                    //*[@data-testid="cabecalhoMenuListaItemExames"]
${MENU_OPCAO_CIRURGIAS}                 //*[@data-testid="cabecalhoMenuListaItemCirurgia"]
${MENU_OPCAO_CHECKUPS}                  //*[@data-testid="cabecalhoMenuListaItemCheckUp"]
${MENU_OPCAO_ODONTOLOGIA}               //*[@data-testid="cabecalhoMenuListaItemOdontologia"]

${NOSSO_PROPOSITO}                      //*[@data-testid="cabecalhoNossoPropositoListaContainer"]
${NOSSO_PROPOSITO_CONHECA_DRC}          //*[@data-testid="cabecalhoNossoPropositoListaItemNossoPropósito"]
${CAMPO_AREA_PACIENTE}                  //*[@data-testid="cabecalhoBotaoAreaDoPacienteDesktop"]
${BOTAO_ENTRAR}                         //*[@data-testid="cabecalhoBotaoEntrar"]
${ICONE_LOGADO}                         id=containerAcaoUsuario
${ICONE_PERFIL}                         //div[@class="card_contentContainer__0vEcN"]

## HEADER MÓVEL
${HEADER_MOVEL}                         //*[@data-testid="cabecalhoMovelContainer"]
${ICONE_PESQUISA}                       //*[@data-testid="cabecalhoMovelIconePesquisa"]
${ICONE_CONSULTAS}                      //*[@data-testid="cabecalhoMovelCardConsulta"]
${ICONE_EXAME}                          //*[@data-testid="cabecalhoMovelCardExames"]
${ICONE_DENTISTA}                       //*[@data-testid="cabecalhoMovelCardDentista"]
${ICONE_CIRURGIA}                       //*[@data-testid="cabecalhoMovelCardCirurgia"]
${ICONE_CHECKUP}                        //*[@data-testid="cabecalhoMovelCardCheckUp"]
${ICONE_ENTRAR}                         //*[@data-testid="cabecalhoMovelBotaoLogin"]

## HERO
${BANNER_HERO}                          //*[@data-testid="heroPlanoDeFundo""]
${HERO_AREA_PACIENTE}                   id=hero-portal

## PESQUISA
# ${SECAO_PESQUISA}                       //*[@data-testid="pesquisaContainer"]
${SECAO_PESQUISA}                       //h1[@class="hero_titulo__wH8Ru"]
${CAMPO_PESQUISA}                       //*[@data-testid="pesquisaCampoDePesquisa"]
${RESULTADO_PESQUISA}                   //*[@data-testid="buscaRecenteItemCardiologia"]
${AREA_MAIS_PROCURADOS}                 //*[@data-testid="pesquisaMaisProcuradosContainer"]
${ITEM_MAIS_PROCURADOS_ORTOPEDIA}       //*[@data-testid="pesquisaMaisProcuradosItemOrtopedia"]
${AREA_BUSCA_RECENTE}                   //*[@data-testid="buscaRecenteContainer"]
${ITEM_BUSCA_RECENTE}                   //*[@data-testid="buscaRecenteItemCardiologia"]
${QUICK_FILTER_1}                       //*[@data-testid="pesquisaRapidaItem0"]
${QUICK_FILTER_2}                       //*[@data-testid="pesquisaRapidaItem1"]
${QUICK_FILTER_3}                       //*[@data-testid="pesquisaRapidaItem2"]
${QUICK_FILTER_4}                       //*[@data-testid="pesquisaRapidaItem3"]

## CARDS DE AGENDAMENTO
${SECAO_CARDS_AGENDAMENTO}              //*[@data-testid="secaoCTAsAgendamentoContainer"]
${CARD_CONSULTAS}                       //*[@data-testid="cardCTAAgendamentoConsulta"]
${CARD_EXAMES}                          //*[@data-testid="cardCTAAgendamentoExames"]
${CARD_DENTISTA}                        //*[@data-testid="cardCTAAgendamentoOdontológica"]
${CARD_CIRURGIAS}                       //*[@data-testid="cardCTAAgendamentoCirurgia"]
${CARD_CHECKUP}                         //*[@data-testid="cardCTAAgendamentoCheckUp"]
${CARD_TELEMED_2}                       //*[@data-testid="cardCTAAgendamentoFaleComClínicoGeral"]

## SEÇÃO BANNER CARROSSEL
${SECAO_BANNER_CARROSSEL}               //*[@data-testid="secaoBanner"]

## SEÇÃO BANNER CARTÃO DRC
${SECAO_BANNER_DRC_OOP_DESLOGADO}       //*[@data-testid="secaoCartaoDrc"]
${BOTAO_ASSINATURA}                     //*[@data-testid="usuarioSemCartaoBotaoCTA"]

${CARDS_BENEFICIOS}                     //*[@data-testid="secaoCartaoDrcBeneficiosCardsContainer"]

${SECAO_BANNER_DRC_YALO}                //*[@data-testid="secaoCartaoDrcUsuarioComCartao"]
${DETALHES_PLANO_YALO}                  //*[@data-testid="usuarioComCartaoInformacaoPaciente"]
${CARD_ADD_DEPENDENTE}                  //*[@data-testid="usuarioComCartaoTitularCardAdicionarDependente"]
${CARD_GERENCIAR_ASSINATURA}            //*[@data-testid="usuarioComCartaoTitularCardGerenciarAssinatura"]

## SEÇÃO BLOG
${SECAO_BLOG}                           //*[@data-testid="secaoBlogContainer"]
${POST_BLOG_1}                          //*[@data-testid="cardBlogPost0"]
${POST_BLOG_2}                          //*[@data-testid="cardBlogPost1"]
${POST_BLOG_3}                          //*[@data-testid="cardBlogPost2"]
${POST_BLOG_4}                          //*[@data-testid="cardBlogPost3"]
${POST_BLOG_5}                          //*[@data-testid="cardBlogPost4"]
${POST_BLOG_6}                          //*[@data-testid="cardBlogPost5"]

## SEÇÃO INSTITUCIONAL
${SECAO_INSTITUCIONAL}                  //*[@data-testid="secaoInstitucionalContainer"]
${INSTITUCIONAL_IMAGEM}                 //*[@data-testid="secaoInstitucionalCardItemundefined"]

## SEÇÃO HISTÓRIAS DOS PACIENTES
${SECAO_HISTORIAS}                      //*[@data-testid="secaoHistoriasPacientes"]
${IMAGEM_HISTORIAS}                     //*[@data-testid="historiasPacientesCardContainer0"]
${HISTORIA_1}                           //*[@data-testid="historiasPacientesCardContainer1"]
${HISTORIA_2}                           //*[@data-testid="historiasPacientesCardContainer2"]
${HISTORIA_3}                           //*[@data-testid="historiasPacientesCardContainer3"]
${HISTORIAS_REDIRECT}                   //*[@data-testid="historiasPacientesCardContainer4"]

## SEÇÃO SEO
${SECAO_SEO}                            //*[@data-testid="secaoSEOContainer"]
${TEMA_SEO}                             //*[@data-testid="secaoSEOCardsContainer"]
${CARD_TEMA_SEO_1}                      //*[@data-testid="secaoSEOCardItem0"]
${CARD_TEMA_SEO_2}                      //*[@data-testid="secaoSEOCardItem1"]
${CARD_TEMA_SEO_3}                      //*[@data-testid="secaoSEOCardItem2"]
${CARD_TEMA_SEO_4}                      //*[@data-testid="secaoSEOCardItem3"]

## SEÇÃO BAIXE O APP
${SECAO_BAIXE_APP}                      //*[@data-testid="baixeAppContainer"]
${SECAO_BAIXE_APP_CONTEUDO}             //*[@data-idtest="baixeAppConteudo"]
${SECAO_BAIXE_APP_TITULO}               //*[@data-idtest="baixeAppTitulo"]
${SECAO_BAIXE_APP_DESCRICAO}            //*[@data-idtest="baixeAppDescricao"]
${SECAO_BAIXE_APP_QRCODE}               //*[@data-idtest="baixeAppQrCode"]
${SECAO_BAIXE_APP_STORES}               //*[@data-idtest="baixeAppLojasDonwload"]
${SECAO_BAIXE_APP_IMAGEM}               //*[@data-idtest="baixeAppImagemContainer"]

## FOOTER INFORMAÇÕES GERAIS
${SECAO_FOOTER_GERAIS}                  //*[@data-testid="rodapeContainer"]
${SUBSECAO_FALE_CONOSCO}                //*[@data-testid="rodapeFaleConoscoContainer"]
${SUBSECAO_REDES_SOCIAIS}               //*[@data-testid="rodapeFaleConoscoRedesSociaisContainer"]
${SUBSECAO_ACCORDION}                   //*[@data-testid="rodapeAcordeosContainer"]
${DROPDOWN_SERVICOS}                    //*[@data-testid="rodapeAcordeaoItemEspacoParaCliqueServiços"]
${OPCAO_DROPDOWN_SERVICOS_EXAME}        //*[@data-testid="rodapeAcordeaoItemExames"]

## FOOTER INFORMAÇÕES JURÍDICAS
${SECAO_FOOTER_JURIDICAS}               //*[@data-testid="rodapeInstitucionalContainer"]
${SUBSECAO_LOGO_CNPJ}                   //*[@data-testid="rodapeInstitucionalSecao"]
${SUBSECAO_SOBRE_NOS}                   //*[@data-testid="rodapeInstitucionalSecaoSobreNós"]
${SUBSECAO_ENDERECO}                    //*[@data-testid="rodapeInstitucionalSecaoEndereço"]
${SUBSECAO_INFORMACOES}                 //*[@data-testid="rodapeInstitucionalSecaoInformações"]

&{AVISOS}
...                                     BAIXE_APP=Instale o app do dr.consulta

*** Keywords ***

acesse a home do site ${PACIENTE}
    IF    "${PACIENTE}" == "deslogado"
        Abrir navegador
        Acessar o site    home
    ELSE IF    "${PACIENTE}" == "particular"
        Esteja na area logado do site particular
        Wait For Elements State    ${HERO_AREA_PACIENTE}    visible    timeout=120 seconds
        Clicar no elemento por propriedade alt    ${HEADER_DRC_ALT}
    ELSE IF    "${PACIENTE}" == "yalo"
        Esteja na area logado do site como yalo
        Wait For Elements State    ${HERO_AREA_PACIENTE}    visible    timeout=120 seconds
        Clicar no elemento por propriedade alt    ${HEADER_DRC_ALT}
    ELSE IF    "${PACIENTE}" == "sulamerica"
        Esteja na area logado do site como sulamerica
        Wait For Elements State    ${HERO_AREA_PACIENTE}    visible    timeout=120 seconds
        Clicar no elemento por propriedade alt    ${HEADER_DRC_ALT}
    END

a home deslogada é carregada
    # Clicar no elemento por texto    Aceitar
    Validar texto na tela    Área do paciente

a home logada é carregada
    Validar texto na tela    Área do paciente

deve ser exibido um aviso ao selecionar ${OPCAO}
    IF    "${OPCAO}" == "adicionar dependente"
        Clicar no elemento por xpath    ${CARD_ADD_DEPENDENTE}
        Validar texto na tela    ${AVISOS}[BAIXE_APP]
        Clicar no elemento por texto    Agora não

    ELSE IF    "${OPCAO}" == "gerenciar assinatura"
        Clicar no elemento por xpath    ${CARD_GERENCIAR_ASSINATURA}
        Validar texto na tela    ${AVISOS}[BAIXE_APP]
        Clicar no elemento por texto    Agora não

    ELSE IF    "${OPCAO}" == "card telemed 2.0"
        Clicar no elemento por xpath    ${CARD_TELEMED_2}
        Validar texto na tela    ${AVISOS}[BAIXE_APP]
        Clicar no elemento por texto    Agora não
    END
