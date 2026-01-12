*** Settings ***
Documentation                Keywords referentes aos cenários de Eventos Insider    
Resource    ../utils/packpage.robot    

*** Variables ***
${EXAME}    Coagulograma Completo   
${LOCALIZACAO}    São Paulo - SP    
${ESPECIALIDADE}    CLINICA GERAL    
${UNIDADE}    jabaquara    
${CEP}    08152
${CHECKUP}    CHECK-UP DE ROTINA 
${FORMA_PGTO}    "1x de R$200,00"

## TIPOS DE TAGS
${TIPO_TAG_USER}    user
${TIPO_TAG_PAGE}    page
${TIPO_TAG_BASKET}    basket
${TIPO_TAG_LISTING}    listing
${TIPO_TAG_PRODUCT}    product
${TIPO_TAG_TRANSACTION}    transaction

*** Keywords ***
    # Helpers específicos podem ser adicionados aqui

Obter URL Pagina ${URL_PAGINA}
    IF    "${URL_PAGINA}" == "Home"               
         RETURN   ${URL.replace('/login', '')}       
    END  
    IF    "${URL_PAGINA}" == "Exames"               
         RETURN   ${URL.replace('/login', '')}/servicos/exames        
    END  
    IF    "${URL_PAGINA}" == "Consultas"               
         RETURN   ${URL.replace('/login', '')}/servicos/consultas        
    END  
    IF    "${URL_PAGINA}" == "Cirurgias"               
         RETURN   ${URL.replace('/login', '')}/servicos/cirurgias        
    END  
    IF    "${URL_PAGINA}" == "Checkups"               
         RETURN   ${URL.replace('/login', '')}/servicos/checkups        
    END  
    IF    "${URL_PAGINA}" == "Centros Medicos"               
         RETURN   ${URL.replace('/login', '')}/centrosmedicos        
    END  
    IF    "${URL_PAGINA}" == "Tomografia"               
         RETURN   ${URL.replace('/login', '')}/servicos/exames/tomografia/buscas        
    END  
    IF    "${URL_PAGINA}" == "Odontologia"               
         RETURN   ${URL.replace('/login', '')}/servicos/consultas/odontologia         
    END  
    IF    "${URL_PAGINA}" == "Cartao DrConsulta"               
         RETURN   ${URL.replace('/login', '')}/parceiros/cartao-drconsulta         
    END  
    IF    "${URL_PAGINA}" == "Dados Usuario"               
         RETURN   ${URL.replace('/login', '')}/user/portal        
    END          

Quando a tag ${TIPO_TAG} é disparada na página ${URL_PAGINA}
    [Arguments]    ${tag}=${EMPTY}  
    Aguardar network ficar ocioso    ${TIMEOUT}       
          
    IF    "${TIPO_TAG}" == "user" and "${URL_PAGINA}" == "home"                    
        ${tag}=    Set Variable    ${TIPO_TAG_USER}        
    END  

    IF    "${TIPO_TAG}" == "page" and "${URL_PAGINA}" == "home"  
        ${URL_PAGINA_HOME}=    Obter URL Pagina Home                          
        Go To    ${URL_PAGINA_HOME}    
        ${tag}=    Set Variable    ${TIPO_TAG_PAGE}             
    END 

    IF    "${TIPO_TAG}" == "page" and "${URL_PAGINA}" == "exames"   
        ${URL_PAGINA_EXAMES}=    Obter URL Pagina Exames    
        Go To    ${URL_PAGINA_EXAMES}    wait_until=domcontentloaded    
        ${tag}=    Set Variable    ${TIPO_TAG_PAGE}        
    END 
    
    IF    "${TIPO_TAG}" == "page" and "${URL_PAGINA}" == "consultas"  
        ${URL_PAGINA_CONSULTAS}=    Obter URL Pagina Consultas       
        Go To    ${URL_PAGINA_CONSULTAS}    
        ${tag}=    Set Variable    ${TIPO_TAG_PAGE}        
    END 
    
    IF    "${TIPO_TAG}" == "page" and "${URL_PAGINA}" == "cirurgias"  
        ${URL_PAGINA_CIRURGIAS}=    Obter URL Pagina Cirurgias      
        Go To    ${URL_PAGINA_CIRURGIAS}
        ${tag}=    Set Variable    ${TIPO_TAG_PAGE}        
    END

    IF    "${TIPO_TAG}" == "page" and "${URL_PAGINA}" == "centros_medicos" 
        ${URL_PAGINA_CENTROS_MEDICOS}=    Obter URL Pagina Centros Medicos      
        Go To    ${URL_PAGINA_CENTROS_MEDICOS}
        ${tag}=    Set Variable    ${TIPO_TAG_PAGE}        
    END    

    IF    "${TIPO_TAG}" == "page" and "${URL_PAGINA}" == "tomografia" 
        ${URL_PAGINA_TOMOGRAFIA}=    Obter URL Pagina Tomografia         
        Go To    ${URL_PAGINA_TOMOGRAFIA}
        ${tag}=    Set Variable    ${TIPO_TAG_PAGE}        
    END   

    IF    "${TIPO_TAG}" == "page" and "${URL_PAGINA}" == "odontologia"  
        ${URL_PAGINA_ODONTOLOGIA}=    Obter URL Pagina Odontologia     
        Go To    ${URL_PAGINA_ODONTOLOGIA}
        ${tag}=    Set Variable    ${TIPO_TAG_PAGE}        
    END   

    IF    "${TIPO_TAG}" == "page" and "${URL_PAGINA}" == "cartao-drconsulta"   
        ${URL_PAGINA_CARTAO_DRCONSULTA}=    Obter URL Pagina Cartao DrConsulta   
        Go To    ${URL_PAGINA_CARTAO_DRCONSULTA}
        ${tag}=    Set Variable    ${TIPO_TAG_PAGE}        
    END       
    IF    "${TIPO_TAG}" == "page" and "${URL_PAGINA}" == "usuario" 
        ${URL_PAGINA_DADOS_USUARIO}=    Obter URL Pagina Dados Usuario  
        Go To    ${URL_PAGINA_DADOS_USUARIO}
        ${tag}=    Set Variable    ${TIPO_TAG_PAGE}        
    END   
    IF    "${TIPO_TAG}" == "basket" and "${URL_PAGINA}" == "carrinho"          
        ${tag}=    Set Variable    ${TIPO_TAG_BASKET}        
    END 
    
    IF    "${TIPO_TAG}" == "listing" and "${URL_PAGINA}" == "exames" 
        ${URL_PAGINA_EXAMES}=    Obter URL Pagina Exames   
        Go To    ${URL_PAGINA_EXAMES}
        ${tag}=    Set Variable    ${TIPO_TAG_LISTING}        
    END 
    IF    "${TIPO_TAG}" == "listing" and "${URL_PAGINA}" == "consultas"  
        ${URL_PAGINA_CONSULTAS}=    Obter URL Pagina Consultas    
        Go To    ${URL_PAGINA_CONSULTAS}
        ${tag}=    Set Variable    ${TIPO_TAG_LISTING}        
    END    
    IF    "${TIPO_TAG}" == "listing" and "${URL_PAGINA}" == "cirurgias"  
        ${URL_PAGINA_CIRURGIAS}=    Obter URL Pagina Cirurgias   
        Go To    ${URL_PAGINA_CIRURGIAS}
        ${tag}=    Set Variable    ${TIPO_TAG_LISTING}        
    END 
    IF    "${TIPO_TAG}" == "listing" and "${URL_PAGINA}" == "centrosmedicos"   
        ${URL_PAGINA_CENTROS_MEDICOS}=    Obter URL Pagina Centros Medicos   
        Go To    ${URL_PAGINA_CENTROS_MEDICOS}
        ${tag}=    Set Variable    ${TIPO_TAG_LISTING}        
    END   

    Capturar a tag ${tag} do insider object       
  

Capturar a tag ${TIPO_TAG} do insider object 
    Wait For Function
    ...    pageFunction=() => window.insider_object && window.insider_object.${TIPO_TAG}
    ...    timeout=10s
    ${json_string}=    Evaluate JavaScript
    ...    ${None}
    ...    () => JSON.stringify(window.insider_object)  
         
    ${insider_dicionario}=    Evaluate    json.loads($json_string)    modules=json
    Log To Console    ${insider_dicionario}  
    Set Test Variable    ${insider_dicionario}    

Então a tag user deve conter as informações de identificação do usuário 
    Validar se a tag user foi disparada corretamente
    Validar se o campo email esta com valor true ou false
    Validar se campo birthday esta no formato AAAA-MM-DD
    Validar se o campo language está com valor pt_BR
    Validar se nenhum campo vazio esta sendo enviado   

Então a tag page deve ser enviada como tipo Home Page  
    Validar se a tag page home foi disparada corretamente     

Quando o usuário acessa as páginas de categoria:
    [Arguments]    @{paginas}
    FOR    ${pagina}    IN    @{paginas}
        Log To Console    Verificando página: ${pagina}
        Quando a tag page é disparada na página ${pagina}
        Então a tag page tipo Category é enviada em todas as páginas de categoria 
    END

Então a tag page tipo Category é enviada em todas as páginas de categoria 
    Should Not Be Empty    ${insider_dicionario}    
    Should Contain    ${insider_dicionario}    page    
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${insider_dicionario}[page][type]  Category  

Quando realizo o agendamento de um exame 
    Aguardar network ficar ocioso    ${TIMEOUT}  
    ${URL_PAGINA_EXAMES}=    Obter URL Pagina Exames   
    Go To    ${URL_PAGINA_EXAMES}  
    Wait For Elements State     //input[@placeholder="Busca por exames"]   visible 
    Fill Text    //input[@placeholder="Busca por exames"]    tomografia cranio     
    Wait For Elements State    //button[contains(., "Buscar")]   visible
    Click    //button[contains(., "Buscar")]     
    Wait For Elements State    //button[contains(., "Agendar")] >> nth=0    visible
    Click    //button[contains(., "Agendar")] >> nth=0      
   

Então a tag page é enviada como tipo Product 
    Capturar a tag ${TIPO_TAG_PAGE} do insider object   
    Should Not Be Empty    ${insider_dicionario}   
    Should Contain    ${insider_dicionario}    page    
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${insider_dicionario}[page][type]  Product      

Quando acessar a página de carrinho de compras    
    [Arguments]    ${exame}=${EXAME}    ${localizacao}=${LOCALIZACAO}    ${especialidade}=${ESPECIALIDADE}    ${unidade}=${UNIDADE}    ${cep}=${CEP}
    Aguardar network ficar ocioso    ${TIMEOUT}    
    Log To Console    Buscar exame: ${exame}, Localização: ${localizacao}, Especialidade: ${especialidade}, Unidade: ${unidade}, CEP: ${cep}
    Buscar Exame
    Informar localidade
    Agendar Consulta      

Então a tag page tipo Basket é enviada na página de carrinho      
    Capturar a tag ${TIPO_TAG_PAGE} do insider object    
    Should Not Be Empty    ${insider_dicionario}    
    Run Keyword And Continue On Failure    Should Contain    ${insider_dicionario}    page   
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${insider_dicionario}[page][type]  Basket 

Então a tag page deve ser enviada como tipo Other 
    Should Not Be Empty    ${insider_dicionario}    
    Run Keyword And Continue On Failure    Should Contain    ${insider_dicionario}    page  
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${insider_dicionario}[page][type]  Other  

Então a tag page deve ser enviada como tipo Confirmation 
    Capturar a tag ${TIPO_TAG_PAGE} do insider object   
    Should Not Be Empty    ${insider_dicionario}    
    Run Keyword And Continue On Failure    Should Contain    ${insider_dicionario}    page  
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${insider_dicionario}[page][type]  Confirmation    

Então a tag basket deve ser enviada com as informações dos produtos  
    Capturar a tag ${TIPO_TAG_BASKET} do insider object                
    Should Not Be Empty    ${insider_dicionario}        
    Run Keyword And Continue On Failure    Should Contain    ${insider_dicionario}    basket    

    ${basket}=    Get From Dictionary    ${insider_dicionario}    basket  

    Dictionary Should Contain Key    ${basket}    total  
    Dictionary Should Contain Key    ${basket}    currency
    Dictionary Should Contain Key    ${basket}    line_items     
    Should Be True    ${basket["total"]} > 0    
    Should Be Equal As Strings    ${basket["currency"]}    BRL

    ${line_items}=    Get From Dictionary    ${basket}    line_items     
    Should Not Be Empty    ${line_items}

    FOR    ${item}    IN    @{line_items}   
        Dictionary Should Contain Key    ${item}    product
        Dictionary Should Contain Key    ${item}    quantity 
        Dictionary Should Contain Key    ${item}    subtotal    

        ${produto}=    Get From Dictionary    ${item}    product     
      
        Dictionary Should Contain Key    ${produto}    id
        Dictionary Should Contain Key    ${produto}    name
        Dictionary Should Contain Key    ${produto}    unit_price
        Dictionary Should Contain Key    ${produto}    unit_sale_price
        Dictionary Should Contain Key    ${produto}    url
        Dictionary Should Contain Key    ${produto}    product_image_url
      
        Should Not Be Empty    ${produto["id"]}
        Should Not Be Empty    ${produto["name"]}       
        Should Not Be Empty    ${produto["url"]}
        Should Not Be Empty    ${produto["product_image_url"]}

        Should Be True    ${produto["unit_price"]} > 0
        Should Be True    ${produto["unit_sale_price"]} > 0
        Should Be Equal As Strings    ${produto["currency"]}    BRL
    END     

Então a tag listing deve ser enviada com campos obrigatórios preenchidos
    Aguardar network ficar ocioso    ${TIMEOUT}    
    Should Not Be Empty    ${insider_dicionario}   
    Should Contain    ${insider_dicionario}    listing
  
    Run Keyword And Continue On Failure    Should Not Be Empty    ${insider_dicionario}[listing]
    ${listing}=    Get From Dictionary    ${insider_dicionario}    listing
    ${items}=      Get From Dictionary    ${listing}           items    
    Run Keyword And Continue On Failure    Should Not Be Empty    ${items}   

    FOR    ${item}    IN    @{items}         
        ${product_image_url}=    Get From Dictionary    ${item}    product_image_url
        Run Keyword And Continue On Failure    Should Not Be Empty    ${product_image_url}         
        ${url}=    Get From Dictionary    ${item}    url
        Run Keyword And Continue On Failure    Should Not Be Empty    ${url}    
    END
Então a tag product deve ser enviada com as informações dos produtos  
    Capturar a tag ${TIPO_TAG_PRODUCT} do insider object   
    Should Not Be Empty    ${insider_dicionario}   
    Should Contain    ${insider_dicionario}    product
  
    Run Keyword And Continue On Failure    Should Not Be Empty    ${insider_dicionario}[product]
    ${produto}=    Get From Dictionary    ${insider_dicionario}    product   
     
    Dictionary Should Contain Key    ${produto}    id
    Dictionary Should Contain Key    ${produto}    name
    Dictionary Should Contain Key    ${produto}    taxonomy
    Dictionary Should Contain Key    ${produto}    currency
    Dictionary Should Contain Key    ${produto}    unit_price
    Dictionary Should Contain Key    ${produto}    unit_sale_price
    Dictionary Should Contain Key    ${produto}    url
    Dictionary Should Contain Key    ${produto}    product_image_url
      
    Should Not Be Empty    ${produto["id"]}
    Should Not Be Empty    ${produto["name"]}   
    Should Not Be Empty    ${produto["taxonomy"]}    
    Should Not Be Empty    ${produto["url"]}
    Should Not Be Empty    ${produto["product_image_url"]}

    Should Be True    ${produto["unit_price"]} > 0
    Should Be True    ${produto["unit_sale_price"]} > 0
    Should Be Equal As Strings    ${produto["currency"]}    BRL
   

## TAG USER
Validar se a tag user foi disparada corretamente
    Should Not Be Empty    ${insider_dicionario}  
    Should Contain    ${insider_dicionario}    user  
Validar se o campo email esta com valor true ou false
    ${email_optin}=    Set Variable    ${insider_dicionario["user"]["email_optin"]}
    Should Be True    ${email_optin} == True or ${email_optin} == False
Validar se campo birthday esta no formato AAAA-MM-DD   
    Run Keyword And Continue On Failure     Should Match Regexp    ${insider_dicionario}[user][birthday]   ^\\d{4}-\\d{2}-\\d{2}$    msg=Birthday não está no formato AAAA-MM-DD 
Validar se o campo language está com valor pt_BR
    Run Keyword And Continue On Failure     Should Be Equal As Strings    ${insider_dicionario}[user][language]  pt_BR 
Validar se nenhum campo vazio esta sendo enviado
     Run Keyword And Continue On Failure    Should Not Be Empty    ${insider_dicionario}[user][name] 
     Run Keyword And Continue On Failure    Should Not Be Empty    ${insider_dicionario}[user][surname] 
     Run Keyword And Continue On Failure    Should Not Be Empty    ${insider_dicionario}[user][email] 
     Run Keyword And Continue On Failure    Should Not Be Empty    ${insider_dicionario}[user][birthday] 

## TAG PAGE
Validar se a tag page home foi disparada corretamente
    Should Not Be Empty    ${insider_dicionario}    
    Should Contain    ${insider_dicionario}    page       
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${insider_dicionario}[page][type]  Home 


## TAG BASKET
Buscar Exame
    Wait For Elements State    id=cta-exames    visible       
    Click    id=cta-exames  

    Wait For Elements State    //input[@data-testid="radioInput"] >> nth=0    visible    
    Click    //input[@data-testid="radioInput"] >> nth=0 

    Wait For Elements State    //button[contains(., "Confirmar paciente")]   visible
    Click    //button[contains(., "Confirmar paciente")]

    Wait For Elements State    //input[@name="searchInput"]    visible   
    Fill Text    //input[@name="searchInput"]    ${exame}    
   
    Wait For Elements State    xpath=//button[contains(., "Adicionar")] >> nth=1  visible
    Click    xpath=//button[contains(., "Adicionar")] >> nth=1 

    Wait For Elements State    //button[contains(., "Confirmar seleção de exames")]   visible
    Click    //button[contains(., "Confirmar seleção de exames")]

    Wait For Elements State    //button[contains(., "Confirmar exames")]   visible
    Click    //button[contains(., "Confirmar exames")]
  

Informar localidade
    Wait For Elements State    //input[@name="searchInput"]    visible   
    Fill Text    //input[@name="searchInput"]    08152

    Wait For Elements State    //h3[contains(., '08152')]    visible
    Click    //h3[contains(., '08152')]   
    Sleep    3s

    Wait For Elements State    //button[contains(., "Confirmar endereço")]   visible
    Click    //button[contains(., "Confirmar endereço")] 

    Wait For Elements State    //input[@data-testid="checkboxInput"]    visible
    Click    //input[@data-testid="checkboxInput"]   

    Wait For Elements State    //button[contains(., "Estou ciente das instruções de preparo")]   visible
    Click    //button[contains(., "Estou ciente das instruções de preparo")] 

    Wait For Elements State    //span[@data-testid="acordeaoHeaderTexto"]    visible
    Click    //span[@data-testid="acordeaoHeaderTexto"]  
 
    Wait For Elements State    xpath=//div[@data-testid='containerInput']    visible
    Wait For Elements State    xpath=//div[@data-testid='containerInput']    enabled
    Click                      xpath=//div[@data-testid='containerInput']
    Sleep    2s
    Wait For Elements State    xpath=//div[contains(@class,'_opcaoDropdownUnicaEscolha')]//span[normalize-space()='Jabaquara']    visible
    Click                      xpath=//div[contains(@class,'_opcaoDropdownUnicaEscolha')]//span[normalize-space()='Jabaquara']        
    Wait For Elements State    //button[contains(., "Confirmar seleção")]   visible
    Click    //button[contains(., "Confirmar seleção")]  

    Log To Console    Seguir para confirmação   

    Wait For Elements State    //button[contains(., "Seguir para confirmação")]   visible
    Click    //button[contains(., "Seguir para confirmação")]  

Agendar Consulta
   Log To Console    Confirmar agendamento
   Wait For Elements State    //button[contains(., "Seguir para pagamento")]   visible
   Click    //button[contains(., "Seguir para pagamento")]  
   
 
Quando realizar fluxo de agendamento de check-up 
    [Arguments]    ${checkup}=${CHECKUP}    ${forma_pgto}=${FORMA_PGTO} 
    Aguardar network ficar ocioso    ${TIMEOUT} 
    Buscar Exame de Checkup   
    Confirmar Pagamento com Cartão   

Buscar Exame de Checkup  
    Wait For Elements State    id=cta-checkups   visible
    Click    id=cta-checkups 
    Wait For Elements State    id=checkup-autocomplete >> nth=0   visible
    Click    id=checkup-autocomplete >> nth=0 
    Click    xpath=//li[contains(.,"${checkup}")] >> nth=0  
    Wait For Elements State    //button[contains(., "Continuar com o preço sem desconto")]   visible
    Click    //button[contains(., "Continuar com o preço sem desconto")] 
    Wait For Elements State    id=patient-radio-for-who-radio-for-me   visible
    Click    id=patient-radio-for-who-radio-for-me
    Wait For Elements State    id=modal-next    visible    timeout=${TIMEOUT}   
    Click    id=modal-next

Confirmar Pagamento com Cartão  
    Wait For Elements State    id=component-radio-1   visible
    Click    id=component-radio-1
    Wait For Elements State    //button[contains(., "Confirmar pagamento")]   visible
    Click    //button[contains(., "Confirmar pagamento")]
    Wait For Elements State    id=numero-cartao   visible
    Fill Text    id=numero-cartao    ${DADOS_CARTAO}[NUMERO_CARTAO] 
    Wait For Elements State    id=validade-cartao   visible
    Fill Text    id=validade-cartao    ${DADOS_CARTAO}[VALIDADE_CARTAO]
    Wait For Elements State    id=card-security-code   visible
    Fill Text    id=card-security-code    ${DADOS_CARTAO}[CVV_CARTAO]
    Wait For Elements State    id=nome-cartao   visible
    Fill Text    id=nome-cartao    ${DADOS_CARTAO}[NOME_CARTAO]
    Click    xpath=//div[@role="combobox"]
    Click    xpath=//li[contains(., ${forma_pgto})]
    Wait For Elements State    //button[contains(., "Confirmar pagamento")]   visible
    Click    //button[contains(., "Confirmar pagamento")]
   

 Então a tag transaction deve ser enviada com as informações da transação realizada
    Capturar a tag ${TIPO_TAG_TRANSACTION} do insider object   
    Should Not Be Empty    ${insider_dicionario}        
    Run Keyword And Continue On Failure    Should Contain    ${insider_dicionario}    transaction    

    ${transaction}=    Get From Dictionary    ${insider_dicionario}    transaction  

    Dictionary Should Contain Key    ${transaction}    total  
    Dictionary Should Contain Key    ${transaction}    currency
    Dictionary Should Contain Key    ${transaction}    line_items  
           
    Should Be True    ${transaction["total"]} > 0   

    Run Keyword And Continue On Failure     Dictionary Should Not Contain Key    ${transaction}    bank_name  
    Run Keyword And Continue On Failure     Dictionary Should Not Contain Key    ${transaction}    payment_type    

    ${line_items}=    Get From Dictionary    ${transaction}    line_items     
    Should Not Be Empty    ${line_items}

    FOR    ${item}    IN    @{line_items}   
        Dictionary Should Contain Key    ${item}    product
        Dictionary Should Contain Key    ${item}    quantity 
        Dictionary Should Contain Key    ${item}    subtotal 
        Should Be True    ${item["subtotal"]} > 0       

        ${produto}=    Get From Dictionary    ${item}    product     
      
        Dictionary Should Contain Key    ${produto}    id
        Dictionary Should Contain Key    ${produto}    name
        Dictionary Should Contain Key    ${produto}    taxonomy
        Dictionary Should Contain Key    ${produto}    unit_price
        Dictionary Should Contain Key    ${produto}    unit_sale_price          
      
        Should Not Be Empty    ${produto["id"]}
        Should Not Be Empty    ${produto["name"]}       
        Run Keyword And Continue On Failure  Should Not Be Empty    ${produto["taxonomy"]}     

        Should Be True    ${produto["unit_price"]} > 0
        Should Be True    ${produto["unit_sale_price"]} > 0

        Run Keyword And Continue On Failure     Dictionary Should Not Contain Key    ${produto}    stock           
    END  

 
        




    
