language: pt-BR
*** Settings ***
Documentation    Análise de Eventos - Validar a implementação dos eventos da plataforma Insider no site Dr. Consulta.
Resource    ../src/utils/packpage.robot
Test Teardown    Finalizar sessão


*** Test Cases ***
CN001: Capturar e Validar Tag User
    [Tags]    eventos_insider    tag_user
    Dado Esteja na area logado do site como insider          
    Quando a tag user é disparada na página home   
    Então a tag user deve conter as informações de identificação do usuário      
  
CN002: Capturar e Validar Tag Page - Home
    [Tags]    eventos_insider    tag_page    tag_page_home  
    Dado Esteja na area logado do site como insider 
    Quando a tag page é disparada na página home    
    Então a tag page deve ser enviada como tipo Home Page    

CN003: Capturar e Validar Tag Page - Category
    [Tags]    eventos_insider    tag_page    tag_page_category
    Dado Esteja na area logado do site como insider          
    FOR    ${categoria}    IN    exames    consultas    cirurgias    centros_medicos
        Log To Console    Validando categoria: ${categoria}
        Quando a tag page é disparada na página ${categoria}        
        Então a tag page tipo Category é enviada em todas as páginas de categoria
    END

CN004: Capturar e Validar Tag Page - Product
    [Tags]    eventos_insider    tag_page    tag_page_product
    Dado Esteja na area logado do site como insider     
    Quando realizo o agendamento de um exame    
    Então a tag page é enviada como tipo Product 
    
CN005: Capturar e Validar Tag Page - Basket
    [Tags]    eventos_insider    tag_page    tag_page_basket
    Dado Esteja na area logado do site como insider 
    Quando acessar a página de carrinho de compras
    Então a tag page tipo Basket é enviada na página de carrinho  
       
CN006: Capturar e Validar Tag Page - Other
    [Tags]    eventos_insider    tag_page    tag_page_other
    Dado Esteja na area logado do site como insider 
    Quando a tag page é disparada na página usuario
    Então a tag page deve ser enviada como tipo Other 

CN007: Capturar e Validar Tag Listing 
    [Tags]    eventos_insider    tag_listing    
    Dado Esteja na area logado do site como insider  
    FOR    ${categoria}    IN    exames    consultas    cirurgias    centrosmedicos  
        Log To Console    Validando categoria: ${categoria}
        Quando a tag listing é disparada na página ${categoria}      
        Então a tag listing deve ser enviada com campos obrigatórios preenchidos
    END   

CN008: Capturar e Validar Tag Basket
   [Tags]    eventos_insider    tag_basket  
   Dado Esteja na area logado do site como insider
   Quando acessar a página de carrinho de compras   
   Então a tag basket deve ser enviada com as informações dos produtos  

CN009: Capturar e Validar Tag Product
    [Tags]    eventos_insider    tag_product
    Dado Esteja na area logado do site como insider    
    Quando realizo o agendamento de um exame    
    Então a tag product deve ser enviada com as informações dos produtos 

CN010: Capturar e Validar Tag Transaction
    [Tags]    eventos_insider    tag_transaction
    Dado Esteja na area logado do site como insider    
    Quando realizar fluxo de agendamento de check-up        
    Então a tag transaction deve ser enviada com as informações da transação realizada


      
     
 