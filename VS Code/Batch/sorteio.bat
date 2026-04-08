@echo off
chcp 65001 >nul
Title Sorteio Otimizado
Color 0E

:entrar
cls
echo.
set "player="
set /p player="DIGITE O SEU NOME: "
if "%player%"=="" set "player=Jogador"

:novo_jogo
set /a numero=(%random% %% 50) + 1
set /a tentativas=5
set "msg="

:jogo
cls
echo.
echo            Seja Bem-Vindo, %player% !
echo.
echo ===============================================
echo        Adivinhar número entre 01 e 50
echo ===============================================
echo.
echo            Tentativas restantes: %tentativas%
echo.
echo -----------------------------------------------
echo    [S] Sair do Jogo
echo ===============================================
echo.

if defined msg (
    echo %msg%
    echo.
    goto fim_jogo
)

set "palpite="
set /p palpite="Digite seu palpite: "

if "%palpite%"=="" goto jogo

if /i "%palpite%"=="S" goto sair

set /a tentativas-=1

if %palpite% equ %numero% (
    set "msg=      PARABÉNS! Você acertou o número %numero%!"
    goto jogo
)

if %tentativas% equ 0 (
    set "msg=      QUE PENA! Você perdeu. O número era %numero%."
    goto jogo
)

if %palpite% lss %numero% (
    echo.
    echo            Digite um NÚMERO MAIOR !
    pause >nul
    goto jogo
)

if %palpite% gtr %numero% (
    echo.
    echo            Digite um NÚMERO MENOR !
    pause >nul
    goto jogo
)

:fim_jogo
set "resp="
set /p resp="Deseja jogar novamente? [S/N] "
if /i "%resp%"=="S" goto novo_jogo
if /i "%resp%"=="N" goto sair
goto fim_jogo

:sair
echo.
echo -----------------------------------------------
echo.
echo.
echo            Até a próxima, %player% ! 
echo.
echo ===============================================
pause
exit