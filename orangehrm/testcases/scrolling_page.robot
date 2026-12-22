*** Settings ***
Library       SeleniumLibrary

*** Variables ***
${url}     https://www.countries-ofthe-world.com/flags-of-the-world.html
${browser}       FireFox
${element1}      //img[@alt="Flag of Niger"]

*** Test Cases ***
To test scrolling page element
    [Documentation]   To Test Scroll page
    Open browser    ${url}    ${browser}
    Maximize browser window
    #execute javascript     window.scroll(0,2000)  #to scoll to desired pixel
    #scroll element into view       //img[@alt="Flag of Niger"]
    execute javascript       window.scroll(0,document.body.scrollHeight)      #to end of page
    sleep   5
    execute javascript       window.scroll(0,-document.body.scrollHeight)      #to startingpoint of page