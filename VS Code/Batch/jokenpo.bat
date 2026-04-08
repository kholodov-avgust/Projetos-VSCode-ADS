@echo off
chcp 65001
title Jo-Ken-Po
color 0E

:entrar
cls
echo.
echo   ########################################################
echo   #                                                      #
echo   #      ____  ___  _  _______ _   _ _____   ____        #
echo   #     ^|__  ^|/ _ \^| ^|/ / ____^| \ ^| ^|  __ \ / __ \       #
echo   #        ^| ^| ^| ^| ^| ' / ^|__  ^|  \^| ^| ^|__^) ^| ^|  ^| ^|      #
echo   #        ^| ^| ^| ^| ^|  ^< ^| __^| ^| . ` ^|  ___/^| ^|  ^| ^|      #
echo   #      __/ ^| ^|_^| ^| . \ ^|____^| ^|\  ^| ^|    ^| ^|__^| ^|      #
echo   #     ^|___/ \___/^|_^|\_\_____^|_^| \_^|_^|     \____/       #
echo   #                                                      #
echo   #                                                      #
echo   ########################################################
echo.
set "player="
set /p player="DIGITE O SEU NOME: "

:menu
cls
echo.
echo   ########################################################
echo   #                                                      #
echo   #      ____  ___  _  _______ _   _ _____   ____        #
echo   #     ^|__  ^|/ _ \^| ^|/ / ____^| \ ^| ^|  __ \ / __ \       #
echo   #        ^| ^| ^| ^| ^| ' / ^|__  ^|  \^| ^| ^|__^) ^| ^|  ^| ^|      #
echo   #        ^| ^| ^| ^| ^|  ^< ^| __^| ^| . ` ^|  ___/^| ^|  ^| ^|      #
echo   #      __/ ^| ^|_^| ^| . \ ^|____^| ^|\  ^| ^|    ^| ^|__^| ^|      #
echo   #     ^|___/ \___/^|_^|\_\_____^|_^| \_^|_^|     \____/       #
echo   #                                                      #
echo   #                                                      #
echo   ########################################################
echo.
echo ==========================================================
echo     BEM-VINDO, %player%! PREPARE-SE PARA O DUELO!
echo ==========================================================
echo.
echo        [1] PEDRA
echo        [2] PAPEL
echo        [3] TESOURA
echo        [4] LAGARTO
echo        [5] SPOCK
echo.
echo.
echo        [R] REGRAS                  [S] SAIR
echo.
echo ===========================================================
set "opcao="
set /p opcao="ESCOLHA UMA OPCAO: "

if /i "%opcao%"=="1" goto jogo
if /i "%opcao%"=="2" goto jogo
if /i "%opcao%"=="3" goto jogo
if /i "%opcao%"=="4" goto jogo
if /i "%opcao%"=="5" goto jogo
if /i "%opcao%"=="R" goto regras
if /i "%opcao%"=="S" goto sair
goto menu

:regras
cls
echo  =================================================================================
echo                                        REGRAS
echo  =================================================================================
echo.
echo.
echo    PEDRA: Empata com Pedra; Ganha de Tesoura e Lagarto; Perde de Papel e Spock;
echo.
echo.  
echo.
echo    PAPEL: Empata com Papel; Ganha de Pedra e Spock; Perde de Tesoura e Lagarto;
echo.
echo.  
echo.
echo    TESOURA: Empata com Tesoura; Ganha de Lagarto e Papel; Perde de Pedra e Spock;
echo.
echo.  
echo.
echo    LAGARTO: Empata com Lagarto; Ganha de Papel e Spock; Perde de Pedra e Tesoura;
echo.
echo.  
echo.
echo    SPOCK: Empata com Spock; Ganha de Pedra e Tesoura; Perde de Lagarto e Papel;
echo.
echo.  
echo.
echo  =================================================================================
echo.
pause
goto menu

:jogo
cls
echo.
echo   ########################################################
echo   #                                                      #
echo   #      ____  ___  _  _______ _   _ _____   ____        #
echo   #     ^|__  ^|/ _ \^| ^|/ / ____^| \ ^| ^|  __ \ / __ \       #
echo   #        ^| ^| ^| ^| ^| ' / ^|__  ^|  \^| ^| ^|__^) ^| ^|  ^| ^|      #
echo   #        ^| ^| ^| ^| ^|  ^< ^| __^| ^| . ` ^|  ___/^| ^|  ^| ^|      #
echo   #      __/ ^| ^|_^| ^| . \ ^|____^| ^|\  ^| ^|    ^| ^|__^| ^|      #
echo   #     ^|___/ \___/^|_^|\_\_____^|_^| \_^|_^|     \____/       #
echo   #                                                      #
echo   #                                                      #
echo   ########################################################
echo.
set /a computador=(%random% %% 5) + 1
set jogada=%opcao%

if "%jogada%"=="1" set "nome_jogada=Pedra"
if "%jogada%"=="2" set "nome_jogada=Papel"
if "%jogada%"=="3" set "nome_jogada=Tesoura"
if "%jogada%"=="4" set "nome_jogada=Lagarto"
if "%jogada%"=="5" set "nome_jogada=Spock"

if "%computador%"=="1" set "nome_computador=Pedra"
if "%computador%"=="2" set "nome_computador=Papel"
if "%computador%"=="3" set "nome_computador=Tesoura"
if "%computador%"=="4" set "nome_computador=Lagarto"
if "%computador%"=="5" set "nome_computador=Spock"

echo    %player%   : %nome_jogada%
echo    Computador : %nome_computador%
echo.
echo ==========================================================
echo.

if "%jogada%"=="%computador%" (
    echo            EMPATE
    goto novo_jogo
)

if "%jogada%"=="1" (
    if "%computador%"=="3" echo             VOCE VENCEU! & goto novo_jogo
    if "%computador%"=="4" echo             VOCE VENCEU! & goto novo_jogo
    if "%computador%"=="2" echo             VOCE PERDEU! & goto novo_jogo
    if "%computador%"=="5" echo             VOCE PERDEU! & goto novo_jogo
)

if "%jogada%"=="2" (
    if "%computador%"=="1" echo             VOCE VENCEU! & goto novo_jogo
    if "%computador%"=="5" echo             VOCE VENCEU! & goto novo_jogo
    if "%computador%"=="3" echo             VOCE PERDEU! & goto novo_jogo
    if "%computador%"=="4" echo             VOCE PERDEU! & goto novo_jogo
)

if "%jogada%"=="3" (
    if "%computador%"=="2" echo             VOCE VENCEU! & goto novo_jogo
    if "%computador%"=="4" echo             VOCE VENCEU! & goto novo_jogo
    if "%computador%"=="1" echo             VOCE PERDEU! & goto novo_jogo
    if "%computador%"=="5" echo             VOCE PERDEU! & goto novo_jogo
)

if "%jogada%"=="4" (
    if "%computador%"=="2" echo             VOCE VENCEU! & goto novo_jogo
    if "%computador%"=="5" echo             VOCE VENCEU! & goto novo_jogo
    if "%computador%"=="1" echo             VOCE PERDEU! & goto novo_jogo
    if "%computador%"=="3" echo             VOCE PERDEU! & goto novo_jogo
)

if "%jogada%"=="5" (
    if "%computador%"=="1" echo             VOCE VENCEU! & goto novo_jogo
    if "%computador%"=="3" echo             VOCE VENCEU! & goto novo_jogo
    if "%computador%"=="2" echo             VOCE PERDEU! & goto novo_jogo
    if "%computador%"=="4" echo             VOCE PERDEU! & goto novo_jogo
)

:novo_jogo
echo.
echo ==========================================================
echo.
set "denovo="
set /p denovo=" DESEJA JOGAR NOVAMENTE? [S/N]: "
if /i "%denovo%"=="S" goto menu
if /i "%denovo%"=="N" goto sair
goto novo_jogo

:sair
echo.
echo.
echo                ATE A PROXIMA, %player%! 
echo.
echo ==========================================================
echo.
pause
exit