*** Settings ***
Library    Collections
Library     SeleniumLibrary


*** Variables ***

${browser}          FF
${username}         //input[@id="user-name"]
${password}         //input[@id="password"]
${submit_button}    //input[@id="login-button"]    
${URL}              https://www.saucedemo.com/
${PASSWORD_INPUT}   secret_sauce


${product}    //div[@class="inventory_list"]

${product_1}         //button[@data-test="add-to-cart-sauce-labs-backpack"]
${product_2}         //button[@id="add-to-cart-sauce-labs-fleece-jacket"]
${product_3}         //button[@id="add-to-cart-sauce-labs-bolt-t-shirt"]
${product_4}         //button[@id="add-to-cart-test.allthethings()-t-shirt-(red)"]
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
to test looping
      Open Browser     ${URL}    ${browser}
      Maximize Browser Window 
      FOR  ${users}   IN   @{users}
             Log To Console    looging with the user:${users} 
             Input text         ${username}   ${users}
             Input text         ${password}   ${PASSWORD_INPUT}
             Click Element      ${submit_button}
             Wait Until Element is Visible      ${product}

             Go To     ${URL}

      END
      Close Browser