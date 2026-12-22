*** Settings ***
Library       SeleniumLibrary
Suite Teardown    Close All Browsers
Library          DateTime
Library          Collections

*** Variables ***
${site_url}          https://jqueryui.com/datepicker/
${calender_locator}  //input[@id="datepicker"]
${date_locator}      //table[@class="ui-datepicker-calendar"]//td/a[text()="6"]
${iframe_locator}    //iframe[@class="demo-frame"]
${months_calender}   //div[@class="ui-datepicker-title"]
${month_locator}     //span[@class="ui-datepicker-month"]
${year_locator}      //span[@class="ui-datepicker-year"]
${previous_months}   //a[@title="Prev"]
${next_months}       //a[@title="Next"]
${target_month}      May
${target_year}       2025
${weekday_locator}    //table[@class="ui-datepicker-calendar"]//th/span[@title="Tuesday"]
${target_month_1}      May
${target_year_1}       2024
*** Test Cases ***
To Test Calendar Input
    Open Browser    ${site_url}   firefox
    Select Frame    ${iframe_locator}
    Click Element   ${calender_locator}

    #Click Until Target Month    ${target_month}    ${target_year}    ${date_locator}
    #Navigate to august 2024     ${target_month_1}    ${target_year_1}    ${date_locator}
    ${calenderweekday1}=    Click Until Target Month    ${target_month}    ${target_year}    ${date_locator}
    ${calenderweekday2}=    Navigate to august 2024     ${target_month_1}    ${target_year_1}    ${date_locator}

    Log To Console    First weekday: ${calenderweekday1}
    Log To Console    Second weekday: ${calenderweekday2}

    Run Keyword If    '${calenderweekday1}'=='${calenderweekday2}'    
    ...    Log To Console     Both dates fall on the same weekday
    ...    ELSE    
    ...    Log To Console     Different weekdays
    

    # Run keyword if     '${weekday}'=='${weekday_1}'    Fail   both fall on same weekday
    #         ELSE      Log to console     both fall on different day
    

*** Keywords ***
Click Until Target Month
    [Arguments]    ${target_month}    ${target_year}    ${date_locator}
    
    #${counter}=    Set Variable    0
    ${month}=      Get Text    ${month_locator}
    ${year}=       Get Text    ${year_locator}

    WHILE    '${month}' != '${target_month}' or '${year}' != '${target_year}'
        Log To Console    Current: ${month} ${year} | Target: ${target_month} ${target_year}
        Click Element     ${previous_months}
        ${month}=         Get Text    ${month_locator}
        ${year}=          Get Text    ${year_locator}
        # ${date}=    DateTime.Get Time    year=2025    month=9    day=6    result_format=%Y-%m-%d

        # Log To Console    Date is: ${date}
        ${weekday}=       Convert Date    2025-05-06    result_format=%A
        Log To Console    Weekday is: ${weekday}
        #${day}=           Get text     ${weekday_locator}
        #${counter}=       Evaluate    ${counter} + 1
        #Run Keyword If    ${counter} > 24    Fail    Calendar navigation exceeded 24 attempts!
    END

    #Click Element    ${date_locator}
    [Return]    ${weekday}   
Navigate to august 2024
    [Arguments]    ${target_month_1}    ${target_year_1}    ${date_locator}
    
    ${counter}=    Set Variable    0
    ${month}=      Get Text    ${month_locator}
    ${year}=       Get Text    ${year_locator}

    WHILE    '${month}' != '${target_month_1}' or '${year}' != '${target_year_1}'
        Log To Console    Current: ${month} ${year} | Target: ${target_month_1} ${target_year_1}
        Click Element     ${previous_months}
        ${month}=         Get Text    ${month_locator}
        ${year}=          Get Text    ${year_locator}
        ${weekday_1}=       Convert Date    2024-05-06    result_format=%A
        Log To Console    Weekday is: ${weekday_1}
        #${day}=           Get text     ${weekday_locator}
        #${counter}=       Evaluate    ${counter} + 1
        #Run Keyword If    ${counter} > 24    Fail    Calendar navigation exceeded 24 attempts!
    END

    #Click Element    ${date_locator}
    [Return]    ${weekday_1}   
