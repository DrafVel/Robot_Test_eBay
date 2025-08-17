***Settings***
Library     SeleniumLibrary


***Variables***
${eBay_Website}     https://www.ebay.com/


***Keywords***
Open Browser ebay
        Open Browser        ${eBay_Website}     chrome        
        Maximize Browser Window 

Search iphone in search box
        Input Text          id=gh-ac            iphone
        Sleep       1s
        Click Element       id=gh-search-btn
        Sleep       1s

Select time newly listed
        Click Element       xpath=//button[@aria-label='Sort selector. Best Match selected.']
        Sleep       1s
        Click Element       xpath=//span[text()='Time: newly listed']
        Sleep       1s
        Execute Javascript    window.scrollBy(0, 1200)
        Sleep       1s

***Test Cases***
Test001 : Search iphone in eBay
        Open Browser ebay
        Search iphone in search box
Test002 : Select Time: newly listed
        Select time newly listed


