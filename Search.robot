*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${APP_URL}         https://www.saucedemo.com/
${BROWSER}         Chrome
${USERNAME}        kirthisivam2504@gmail.com
${PASSWORD}        KirthiAj@123

*** Test Cases ***
Verify User Can Login And Logout
    Launch Browser And Open Application
    Sign In With Valid Credentials
    Confirm Successful Login
    Perform Logout
    Close Browser

*** Keywords ***
Launch Browser And Open Application
    Open Browser    ${APP_URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    id=user-name    10s

Sign In With Valid Credentials
    Input Text        id=user-name    ${USERNAME}
    Input Password    id=password     ${PASSWORD}
    Click Button      id=login-button

Confirm Successful Login
    Wait Until Element Is Visible    xpath=//span[text()='Products']
    Page Should Contain Element       xpath=//span[text()='Products']

Perform Logout
    Click Element    id=react-burger-menu-btn
    Wait Until Element Is Visible    id=logout_sidebar_link
    Click Element    id=logout_sidebar_link
    Wait Until Element Is Visible    id=user-name

Close Browser
    Close All Browsers