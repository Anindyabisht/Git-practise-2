
*** Settings ***
Library           SeleniumLibrary
Library    XML

*** Variables ***
${browser}          FF
${username}         //input[@id="user-name"]
${password}         //input[@id="password"]
${submit_button}    //input[@id="login-button"]    
${URL}              https://www.saucedemo.com/
${PASSWORD_INPUT}   secret_sauce

${dashboard}        carry.allTheThings() with the sleek, streamlined Sly Pack that melds uncompromising style with unequaled laptop and tablet protection.
#${product}          //div[text()="${dashboard}"]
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
@{button_pairs}          
...    ${product_1}  ${product_2}
...    ${product_3}  ${product_4}
@{users}            ${LOGINID}     ${LOGINID2}   ${LOGINID3}   ${LOGINID4}   ${LOGINID5}
@{passwordlist}     ${PASSWORD_INPUT}

*** Test Cases ***
Loop Login Test With Multiple Users
    Open Browser    ${URL}    ${browser}
    Maximize Browser Window
    FOR    ${user}    IN    @{users} 
        # Log     outer loop- outer:${user}
        # FOR   ${i}   IN    range   2
        #     Log To Console   login ${i} for ${user}
        
            Log    Logging in with user: ${user}    #loging in with user we choose like standard user ,problem etc
            Log To Console    "nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn"
            
            Input Text    ${username}    ${user}
            Log To Console    "==================================================================="

            Input Text    ${password}    ${PASSWORD_INPUT}
            Log To Console    "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"
            
            Click Button  ${submit_button}
            Log To Console    "......................................................................."
        
            Sleep         2s
        
        
            Run Keyword         Run Post Login Check
            Log To Console    "------------------------------------------"

        
            
            #Go To    ${URL}

            Click Element    //button[@id='react-burger-menu-btn']   # open menu
            Sleep           1s
            Click Element    //a[@id='logout_sidebar_link']           # click logout
            Sleep           2s

            Log to console    looping completed 
        
    END
    Close Browser

***Keywords***
Run Post Login Check
    ${is_present}=    Run Keyword And Return Status    Element Should be Visible     ${product_1}             #${is_present} holds a boolean (True/False), not a keyword string
    Log To Console    "????????????????????????????????????????????????????????"
    Run Keyword If    ${is_present}      select element combo 1                #condition : if this is true, execute the next keyword  ,keyword : the keyword to run (can include arguments)
    Log To Console    ">>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
    
    
    Click Element    ${element1}     # cart icon
    Sleep    2s                      # wait to see it

    #Run Keyword Unless    ${is_present}    Log To Console    Login failed for this user

select element combo 1
    ${length}=          Get Length    ${button_pairs}
    FOR    ${i}    IN RANGE    0    ${length}    2
        ${btn1}=    Set Variable    ${button_pairs[${i}]}
        ${btn2}=    Set Variable    ${button_pairs[${i + 1}]}

        Wait Until Element Is Visible    ${btn1}    10s
        Wait Until Element Is Visible    ${btn2}    10s

        Run Keywords
        ...    Click Button    ${btn1}
        ...    AND    Click Button    ${btn2}
        Log To Console    === Added: ${btn1} and ${btn2}
    END

select element combo 2
    Run Keywords   
            Click Button    ${product_3}
            AND    Click Button    ${product_4}

    Click Element   ${element1}
            ...   
*** Comments ***
Run Post Login Check
    ${is_present}=    Run Keyword And Return Status    Page Should Contain Element    ${product} #${is_present} holds a boolean (True/False), not a keyword string
    Run Keyword If    ${is_present}    Add Products To Cart#condition : if this is true, execute the next keyword  ,keyword : the keyword to run (can include arguments)
    Run Keyword Unless    ${is_present}    Log To Console    Login failed for this user

Add Products To Cart
     
     Click Button    ${product1}
     Click Button    ${product2}
     Click Button    ${product3}
     Click Button    ${product4}
     Click Element   ${element1}
     Sleep           2s    
select element combo 1
     Run Keywords    Click Button    ${product1}    ${product2}
     Click Element   ${element1}
     ...   
select element combo 2
     Run Keywords    Click Button    ${product3}    ${product4}
     Click Element   ${element1}
     ...   