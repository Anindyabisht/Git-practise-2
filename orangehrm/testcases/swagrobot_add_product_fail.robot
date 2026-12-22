*** Settings ***
Library      SeleniumLibrary
Library      Collections
Library      RequestLibrary
Suite Teardown       Close All Browsers


*** Variables ***



${browser}          FF
${username}         //input[@id="user-name"]
${password}         //input[@id="password"]
${submit_button}    //input[@id="login-button"]    
${URL}              https://www.saucedemo.com/
${PASSWORD_INPUT}   secret_sauce


${product}    //div[@class="inventory_list"]

${product_1}          //button[contains(@id, 'sauce-labs-backpack')]
#//button[@data-test="add-to-cart-sauce-labs-backpack"]  contains(@id, 'add-to-cart-') and
${product_2}         //button[contains(@id, 'sauce-labs-fleece-jacket')]  #//button[@id="add-to-cart-sauce-labs-fleece-jacket"]
${product_3}         //button[contains(@id, 'sauce-labs-bolt-t-shirt')] 
${product_4}         //button[contains(@id, 'test.allthethings()-t-shirt-(red)')]   # //button[@id="add-to-cart-test.allthethings()-t-shirt-(red)"]
${element1}         //a[@class="shopping_cart_link"]

${LOGINID}          standard_user
${LOGINID1}         locked_out_user
${LOGINID2}         problem_user
${LOGINID3}         performance_glitch_user
${LOGINID4}         error_user
${LOGINID5}         visual_user

@{users}            ${LOGINID}     ${LOGINID2}   ${LOGINID3}   ${LOGINID4}   ${LOGINID5}
@{passwordlist}     ${PASSWORD_INPUT}


*** Test Cases ***
TO ADD ITEM INTO Cart

   Open Browser     ${URL}   ${browser}
   Maximize Browser Window
   FOR   ${users}   IN   @{users}
      Log To Console     looping with the:${users} 
      Input Text     ${username}    ${users}
      Input Text     ${password}    ${PASSWORD_INPUT}
      Click Element     ${submit_button}
      Wait Until Element Is Visible     ${product}
      

      Wait Until Element Is Visible      ${element1}

         
   
      Run Keywords     Try Both Pairs
      Go To     ${URL}
               
   END
   
*** Keywords ***
*** Test Cases ***
Try Both Pairs
    FOR    ${choice}    IN    1    2
        Log    Trying with choice: ${choice}
        Run Keyword    add product    ${choice}
    END



add product
   
   
    
    Run Keyword If    '${choice}' == '1'    
    ...    Log    Adding Product 1 and Product 2
    ...    AND    Click Button    ${product_1}
    ...    AND    Click Button    ${product_2}

    Run Keyword If    '${choice}' == '2'    
    ...    Log    Adding Product 3 and Product 4
    ...    AND    Click Button    ${product_3}
    ...    AND    Click Button    ${product_4}

   Run Keyword If    '${choice}' in ['1', '2']    
   ...    Fail    Invalid choice. Please enter 1 or 2.
    
*** Comments ***
add product
   IF  
       Call Keyword
   ELSE
       
   END
   Click Button    ${product_1}
   Click Button    ${product_2}
   Click Button    ${product_3}
   Click Button    ${product_4}
     