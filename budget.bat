@echo off
setlocal

REM Doelmap instellen
set "TARGET=C:\wamp64\www\budgetproject"

REM Map aanmaken als ze nog niet bestaat
if not exist "%TARGET%" (
    mkdir "%TARGET%"
)

REM Lege bestanden aanmaken
type nul > "%TARGET%\index.html"
type nul > "%TARGET%\save.php"
type nul > "%TARGET%\script.js"

REM data.json met standaardinhoud aanmaken
echo {"geld": 0, "trein": []} > "%TARGET%\data.json"

echo Map en bestanden succesvol aangemaakt in:
echo %TARGET%

explorer "%TARGET%"