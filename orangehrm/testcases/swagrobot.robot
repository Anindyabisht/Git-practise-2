*** Settings ***
Library    RequestsLibrary
Library    SeleniumLibrary
Library    Collections

*** Variables ***
${browser}          FF
${username}         //input[@id="user-name"]
${password}         //input[ @id="password" ]
${submit_button}    //input[@id="login-button"]    
${URL}                   https://www.saucedemo.com/
${PASSWORD_INPUT}            secret_sauce
${LOGINID}             standard_user
${dashboard}           carry.allTheThings() with the sleek, streamlined Sly Pack that melds uncompromising style with unequaled laptop and tablet protection.
${product}             //div[text()="${dashboard}"]
${product1}            //button[@id="add-to-cart-sauce-labs-backpack"]
${product2}            //button[@id="add-to-cart-sauce-labs-fleece-jacket"]
${product3}             //button[@id="add-to-cart-sauce-labs-bolt-t-shirt"]
${product4}             //button[@id="add-to-cart-test.allthethings()-t-shirt-(red)"]
${element1}             //a[@class="shopping_cart_link"]
${LOGINID1}             locked_out_user
${LOGINID2}             problem_user
${LOGINID3}             performance_glitch_user
${LOGINID4}             error_user
${LOGINID5}             visual_user
@{users}                ${LOGINID}   ${LOGINID1}   ${LOGINID2}    ${LOGINID3}   ${LOGINID4}    ${LOGINID5}
@{passwordlist}         ${PASSWORD_INPUT}
*** Keywords ***
INPUTING DATA
    [Arguments]    ${username}    ${password}
    Input Text    username_field    ${username}
    Input Text    password_field    ${password}
    Click Button    login_button

*** Test Cases ***
TO TEST ADVANCED LOOOPING 
   [Tags]  tc_01
    Open Browser     ${URL}     ${browser}
    Maximize Browser Window 
    Wait Until Element Is Visible    ${username} 
    Log to console       "---------------------------------------"   
    FOR    ${u}  ${p}   IN ZIP   @{users}   @{passwordlist}     
        Run Keyword If    '${u}' =='${username}'  '${p}' == '${password}    INPUTING DATA     ${LOGINID}    ${PASSWORD_INPUT}
            ELSE IF    '${u}' =='${username}'  '${p}' == '${password}        INPUTTING DATA      ${LOGINID1}    ${PASSWORD_INPUT}
            ELSE IF    '${u}' =='${username}'  '${p}' == '${password}     INPUTTING DATA     ${LOGINID2}    ${PASSWORD_INPUT}
            ELSE IF    '${u}' =='${username}'  '${p}' == '${password}     INPUTTING DATA      ${LOGINID3}    ${PASSWORD_INPUT} 
            ELSE IF     '${u}' =='${username}'  '${p}' == '${password}     INPUTTING DATA      ${LOGINID4}    ${PASSWORD_INPUT}
            ELSE     '${u}' =='${username}'  '${p}' == '${password}      INPUTTING DATA      ${LOGINID5}    ${PASSWORD_INPUT}

        Log To Console    ${PASSWORD}
        Click Element     ${submit_button}
        Wait Until Element Is Visible    ${product}    timeout=10s
        
        Element Should Be Visible      ${product}
        
        
        Go To      ${URL}

    END
*** Comments ***
to tets looping
    
    Open Browser     ${URL}     ${browser}
    Maximize Browser Window 
    Wait Until Element Is Visible    ${username}    
    FOR  ${user}   IN   range  1   3 
        Input Text    ${username}    ${LOGINID}
        Input Text    ${password}    ${PASSWORD_INPUT}
        Log To Console    ${PASSWORD}
        Click Element     ${submit_button}
        Wait Until Element Is Visible    ${product}    timeout=10s
        
        Element Should Be Visible      ${product}
        Go To      ${URL}

    END
      