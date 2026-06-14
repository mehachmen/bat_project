@echo off
chcp 65001 > nul

echo =====================================
echo    Генератор отчёта по проекту
echo =====================================
echo.

set /p projectPath=Введите путь к папке проекта: 

if not exist "%projectPath%" (
    echo.
    echo Ошибка! Указанная папка не найдена.
    pause
    exit
)

echo.
echo Папка найдена.
echo Создаю отчёт...

if not exist reports (
    mkdir reports
)

set reportFile=reports\report.txt

echo ===================================== > "%reportFile%"
echo ОТЧЁТ ПО ПРОЕКТУ >> "%reportFile%"
echo ===================================== >> "%reportFile%"
echo. >> "%reportFile%"

echo Дата: %date% >> "%reportFile%"
echo Время: %time% >> "%reportFile%"
echo Пользователь: %USERNAME% >> "%reportFile%"
echo Компьютер: %COMPUTERNAME% >> "%reportFile%"
echo Путь к проекту: %projectPath% >> "%reportFile%"
echo. >> "%reportFile%"

echo ===================================== >> "%reportFile%"
echo СТРУКТУРА ПРОЕКТА >> "%reportFile%"
echo ===================================== >> "%reportFile%"
dir "%projectPath%" /s >> "%reportFile%"

echo. >> "%reportFile%"
echo ===================================== >> "%reportFile%"
echo ПОДСЧЁТ ФАЙЛОВ И ПАПОК >> "%reportFile%"
echo ===================================== >> "%reportFile%"

set fileCount=0
set folderCount=0

for /r "%projectPath%" %%F in (*) do (
    set /a fileCount+=1
)

for /d /r "%projectPath%" %%D in (*) do (
    set /a folderCount+=1
)

echo Количество файлов: %fileCount% >> "%reportFile%"
echo Количество папок: %folderCount% >> "%reportFile%"

echo. >> "%reportFile%"
echo ===================================== >> "%reportFile%"
echo ФАЙЛЫ ПО РАСШИРЕНИЯМ >> "%reportFile%"
echo ===================================== >> "%reportFile%"

set pyCount=0
set htmlCount=0
set cssCount=0
set jsCount=0
set txtCount=0

for /r "%projectPath%" %%F in (*.py) do (
    set /a pyCount+=1
    echo %%F >> "%reportFile%"
)

echo. >> "%reportFile%"
echo Python-файлов: %pyCount% >> "%reportFile%"
echo. >> "%reportFile%"

for /r "%projectPath%" %%F in (*.html) do (
    set /a htmlCount+=1
    echo %%F >> "%reportFile%"
)

echo HTML-файлов: %htmlCount% >> "%reportFile%"
echo. >> "%reportFile%"

for /r "%projectPath%" %%F in (*.css) do (
    set /a cssCount+=1
    echo %%F >> "%reportFile%"
)

echo CSS-файлов: %cssCount% >> "%reportFile%"
echo. >> "%reportFile%"

for /r "%projectPath%" %%F in (*.js) do (
    set /a jsCount+=1
    echo %%F >> "%reportFile%"
)

echo JS-файлов: %jsCount% >> "%reportFile%"
echo. >> "%reportFile%"

for /r "%projectPath%" %%F in (*.txt) do (
    set /a txtCount+=1
    echo %%F >> "%reportFile%"
)

echo TXT-файлов: %txtCount% >> "%reportFile%"
echo. >> "%reportFile%"

echo ===================================== >> "%reportFile%"
echo ПРОВЕРКИ >> "%reportFile%"
echo ===================================== >> "%reportFile%"

if exist "%projectPath%\README.md" (
    echo README.md найден >> "%reportFile%"
) else (
    echo README.md не найден >> "%reportFile%"
)

if exist "%projectPath%\src" (
    echo Папка src найдена >> "%reportFile%"
) else (
    echo Папка src не найдена >> "%reportFile%"
)

if exist "%projectPath%\docs" (
    echo Папка docs найдена >> "%reportFile%"
) else (
    echo Папка docs не найдена >> "%reportFile%"
)

if exist "%projectPath%\tests" (
    echo Папка tests найдена >> "%reportFile%"
) else (
    echo Папка tests не найдена >> "%reportFile%"
)

echo.
echo Отчёт успешно создан:
echo %reportFile%

pause