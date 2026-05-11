*** Settings ***
Library    SeleniumLibrary
Suite Setup    openWeb

*** Variables ***


*** Keywords ***
openWeb
    #Open Web https://codenboxautomationlab.com/practice/
    Open Browser    url=https://codenboxautomationlab.com/practice/    browser=chrome
    Maximize Browser Window
    Set Selenium Speed    1s
    

*** Test Cases ***
TC001
    [Tags]    tc001
    [Documentation]    Homework Automatetest Script
    #Select Radio 2 In Radio Button Example
    Click Element    locator=//*[@value="radio2"]

    #Input Thai And System Auto Complete Word Thailand In Dynamic Dropdown Example
    Click Element    locator=//*[@id="autocomplete"]
    Input Text    locator=//*[@id="autocomplete"]    text=Thai
    Wait Until Element Is Visible    locator=//*[@class="ui-menu-item-wrapper" and text()="Thailand"]
    Click Element    locator=//*[@class="ui-menu-item-wrapper" and text()="Thailand"]

    #Select API In Drop Down List Header Static Dropdown Example
    Click Element    locator=//*[@id="dropdown-class-example"]
    Click Element    locator=//*[@id="dropdown-class-example"]/option[4]

    #Check Option1 And Option 3 In Checkbox Example
    Click Element    locator=//*[@name="checkBoxOption1"]
    Click Element    locator=//*[@name="checkBoxOption3"]

    #Mouse Hover In Header Mouse HoverExample
    Scroll Element Into View    locator=//*[text()="Calendar Example"]
    Mouse Over    locator=//*[@id="mousehover"]
    Sleep    5s
    Log To Console    \n---Thankyou---
