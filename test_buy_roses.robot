*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
Поиск "купить розы" в Google
    Open Browser    https://www.google.com    chrome
    Maximize Browser Window
    Wait Until Page Contains Element    name=q    timeout=10
    Input Text      name=q    купить розы
    Press Keys      name=q    ENTER
    Wait Until Page Contains    розы    timeout=10
    Capture Page Screenshot
    Close Browser